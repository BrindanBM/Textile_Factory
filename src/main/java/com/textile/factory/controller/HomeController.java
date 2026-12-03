package com.textile.factory.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

/** The site root opens the looms page. */
@Controller
public class HomeController {

    @GetMapping("/")
    public String home() {
        return "redirect:/looms";
    }
}
