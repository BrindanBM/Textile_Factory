package com.textile.factory.controller;

import com.textile.factory.dto.LoomView;
import com.textile.factory.entity.DailyData;
import com.textile.factory.entity.Design;
import com.textile.factory.entity.SareeStock;
import com.textile.factory.entity.User;
import com.textile.factory.enums.UserType;
import com.textile.factory.repository.DailyDataRepository;
import com.textile.factory.repository.DesignRepository;
import com.textile.factory.repository.LoomRepository;
import com.textile.factory.repository.SareeStockRepository;
import com.textile.factory.repository.UserRepository;
import com.textile.factory.service.DailyDataService;
import org.springframework.data.domain.Sort;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

/** The factory dashboard: the first page after login, with the form for daily production. */
@Controller
public class FactoryPageController {

    /** e.g. "Friday, 4 December 2026" (JSTL cannot format a LocalDate itself). */
    private static final DateTimeFormatter DAY_FORMAT = DateTimeFormatter.ofPattern("EEEE, d MMMM yyyy");

    private final LoomRepository loomRepository;
    private final UserRepository userRepository;
    private final DesignRepository designRepository;
    private final SareeStockRepository sareeStockRepository;
    private final DailyDataRepository dailyDataRepository;
    private final DailyDataService dailyDataService;

    public FactoryPageController(LoomRepository loomRepository, UserRepository userRepository,
                                 DesignRepository designRepository, SareeStockRepository sareeStockRepository,
                                 DailyDataRepository dailyDataRepository, DailyDataService dailyDataService) {
        this.loomRepository = loomRepository;
        this.userRepository = userRepository;
        this.designRepository = designRepository;
        this.sareeStockRepository = sareeStockRepository;
        this.dailyDataRepository = dailyDataRepository;
        this.dailyDataService = dailyDataService;
    }

    /** GET /factory: totals for the whole factory, saree stock by design, and the daily entry form. */
    @GetMapping("/factory")
    public String dashboard(Model model) {
        List<User> users = userRepository.findAll();
        List<Design> designs = designRepository.findAll();

        List<SareeStock> stock = sareeStockRepository.findAll().stream()
                .sorted(Comparator.comparing(SareeStock::getSareeCount, Comparator.reverseOrder()))
                .toList();
        int totalStock = stock.stream().mapToInt(SareeStock::getSareeCount).sum();
        int maxStock = stock.stream().mapToInt(SareeStock::getSareeCount).max().orElse(0);

        LocalDate today = LocalDate.now();

        model.addAttribute("loomCount", loomRepository.count());
        model.addAttribute("weaverCount", countOfType(users, UserType.LOOM));
        model.addAttribute("windingCount", countOfType(users, UserType.WINDING));
        model.addAttribute("workerCount", users.size());
        model.addAttribute("designCount", designs.size());
        model.addAttribute("todaySarees", dailyDataRepository.sumSareeCountOn(today));
        model.addAttribute("totalStock", totalStock);
        model.addAttribute("maxStock", maxStock);
        model.addAttribute("stock", stock);
        model.addAttribute("today", today.format(DAY_FORMAT));
        model.addAttribute("todayIso", today.toString());
        model.addAttribute("looms", loomOptions(users, designs));
        return "factory/factory";
    }

    /**
     * POST /factory/daily: saves one day's sarees for a loom. DailyDataService also adds
     * the count to saree_stock for the design on that loom, in the same transaction.
     */
    @PostMapping("/factory/daily")
    public String addDaily(@RequestParam Integer loomId,
                           @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate dataDate,
                           @RequestParam Integer sareeCount,
                           RedirectAttributes redirect) {
        String error = null;
        if (dataDate.isAfter(LocalDate.now())) {
            error = "The date cannot be in the future.";
        } else if (sareeCount < 1) {
            error = "Saree count must be at least 1.";
        }

        if (error == null) {
            try {
                DailyData entry = new DailyData();
                entry.setLoomId(loomId);
                entry.setDataDate(dataDate);
                entry.setSareeCount(sareeCount);
                dailyDataService.create(entry);
                redirect.addFlashAttribute("dailySuccess",
                        sareeCount + (sareeCount == 1 ? " saree" : " sarees") + " added for loom " + loomId
                                + " on " + dataDate.format(DAY_FORMAT) + ".");
                return "redirect:/factory#daily";
            } catch (ResponseStatusException e) {
                error = e.getReason();
            }
        }

        // keep what was typed so the form can be corrected
        redirect.addFlashAttribute("dailyError", error);
        redirect.addFlashAttribute("formLoomId", loomId);
        redirect.addFlashAttribute("formDate", dataDate.toString());
        redirect.addFlashAttribute("formCount", sareeCount);
        return "redirect:/factory#daily";
    }

    /** Looms for the form's dropdown, with the weaver and design names. */
    private List<LoomView> loomOptions(List<User> users, List<Design> designs) {
        Map<Integer, String> userNames = users.stream()
                .collect(Collectors.toMap(User::getUserId, User::getUserName));
        Map<Integer, String> designNames = designs.stream()
                .collect(Collectors.toMap(Design::getDesignId, Design::getDesignName));
        return loomRepository.findAll(Sort.by("loomId")).stream()
                .map(loom -> new LoomView(
                        loom.getLoomId(),
                        userNames.getOrDefault(loom.getUserId(), "Unknown user"),
                        designNames.getOrDefault(loom.getDesignId(), "Unknown design"),
                        loom.getPerSareeRate()))
                .toList();
    }

    private static long countOfType(List<User> users, UserType type) {
        return users.stream().filter(u -> u.getUserType() == type).count();
    }
}
