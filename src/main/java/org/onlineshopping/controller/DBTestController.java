package org.onlineshopping.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class DBTestController {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @GetMapping("/dbtest")
    public String checkDB(Model model) {
        try {
            // Simple query to check connection
            jdbcTemplate.queryForObject("SELECT 1", Integer.class);
            model.addAttribute("msg", "Database is connected ✅");
        } catch (Exception e) {
            model.addAttribute("msg", "Database connection failed ❌: " + e.getMessage());
        }
        return "dbtest";  // JSP page name
    }
}