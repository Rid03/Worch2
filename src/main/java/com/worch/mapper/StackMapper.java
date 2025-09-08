package com.worch.mapper;

import com.worch.model.dto.response.StackResponseDto;
import com.worch.model.entity.Stack;
import org.mapstruct.Mapper;
import org.mapstruct.ReportingPolicy;

@Mapper(componentModel = "spring", unmappedTargetPolicy = ReportingPolicy.IGNORE)
public interface StackMapper {

  StackResponseDto toDto(Stack entity);
}
