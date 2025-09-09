package com.worch.controllers;

import com.worch.model.entity.Choice;
import com.worch.service.ChoiceService;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.UUID;


@RestController
@RequestMapping("api/choices")
@RequiredArgsConstructor
public class ChoiceController {
    private final ChoiceService choiceService;

    @GetMapping()
    @PreAuthorize("isAuthenticated()")
    public Page<Choice> getAllChoices(
            @RequestParam(required = false)UUID creator_id, Pageable pageable
    ) {
        return  choiceService.getAllChoices(creator_id, pageable);
    }
}
