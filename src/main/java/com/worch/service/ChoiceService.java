package com.worch.service;

import com.worch.model.entity.Choice;
import com.worch.model.specification.ChoiceSpecifications;
import com.worch.repository.ChoiceRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.stereotype.Service;

import java.util.UUID;

@Slf4j
@Service
@RequiredArgsConstructor
public class ChoiceService {
    private final ChoiceRepository choiceRepository;

    public Page<Choice> getAllChoices(UUID creatorId, Pageable pageable) {
        Specification<Choice> spec = Specification.where(ChoiceSpecifications.byCreatorId(creatorId));
        return choiceRepository.findAll(spec, pageable);
    }

}