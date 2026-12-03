package com.textile.factory.controller;

import com.textile.factory.dto.LoomView;
import com.textile.factory.entity.Design;
import com.textile.factory.entity.Loom;
import com.textile.factory.entity.User;
import com.textile.factory.enums.UserType;
import com.textile.factory.repository.DesignRepository;
import com.textile.factory.repository.LoomRepository;
import com.textile.factory.repository.UserRepository;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

/** JSP pages for looms (the JSON API stays in LoomController under /api/looms). */
@Controller
@RequestMapping("/looms")
public class LoomPageController {

    private final LoomRepository loomRepository;
    private final UserRepository userRepository;
    private final DesignRepository designRepository;

    public LoomPageController(LoomRepository loomRepository, UserRepository userRepository,
                              DesignRepository designRepository) {
        this.loomRepository = loomRepository;
        this.userRepository = userRepository;
        this.designRepository = designRepository;
    }

    /** GET /looms: lists all looms with the user and design names instead of their ids. */
    @GetMapping
    public String list(Model model) {
        Map<Integer, String> userNames = userRepository.findAll().stream()
                .collect(Collectors.toMap(User::getUserId, User::getUserName));
        Map<Integer, String> designNames = designRepository.findAll().stream()
                .collect(Collectors.toMap(Design::getDesignId, Design::getDesignName));

        List<LoomView> looms = loomRepository.findAll(Sort.by("loomId")).stream()
                .map(loom -> new LoomView(
                        loom.getLoomId(),
                        userNames.getOrDefault(loom.getUserId(), "Unknown user"),
                        designNames.getOrDefault(loom.getDesignId(), "Unknown design"),
                        loom.getPerSareeRate()))
                .toList();

        model.addAttribute("looms", looms);
        model.addAttribute("weaverCount", looms.stream().map(LoomView::getUserName).distinct().count());
        model.addAttribute("designCount", looms.stream().map(LoomView::getDesignName).distinct().count());
        return "loom/looms";
    }

    /** GET /looms/add: shows the form with loom users and designs in the dropdowns. */
    @GetMapping("/add")
    public String addForm(Model model) {
        List<User> users = userRepository.findByUserType(UserType.LOOM).stream()
                .sorted(Comparator.comparing(User::getUserName, String.CASE_INSENSITIVE_ORDER))
                .toList();
        model.addAttribute("users", users);
        model.addAttribute("designs", designRepository.findAll(Sort.by("designName")));
        return "loom/addLoom";
    }

    /** POST /looms/add: loomId is the loom's tag number; the dropdowns send userId and designId. */
    @PostMapping("/add")
    public String add(@RequestParam Integer loomId,
                      @RequestParam Integer userId,
                      @RequestParam Integer designId,
                      @RequestParam Integer perSareeRate,
                      RedirectAttributes redirect) {
        String error = null;
        if (loomId <= 0) {
            error = "Loom number must be greater than 0.";
        } else if (loomRepository.existsById(loomId)) {
            // without this check, save() would overwrite the existing loom
            error = "Loom " + loomId + " already exists.";
        } else if (!userRepository.existsById(userId) || !designRepository.existsById(designId)) {
            error = "Selected user or design no longer exists.";
        } else if (perSareeRate <= 0) {
            error = "Per saree rate must be greater than 0.";
        }
        if (error != null) {
            redirect.addFlashAttribute("error", error);
            // send the entered values back so the form keeps them
            redirect.addFlashAttribute("loomId", loomId);
            redirect.addFlashAttribute("userId", userId);
            redirect.addFlashAttribute("designId", designId);
            redirect.addFlashAttribute("perSareeRate", perSareeRate);
            return "redirect:/looms/add";
        }
        loomRepository.save(new Loom(loomId, userId, designId, perSareeRate));
        redirect.addFlashAttribute("success", "Loom " + loomId + " added.");
        // redirect after saving so refreshing the page does not submit the form again
        return "redirect:/looms";
    }
}
