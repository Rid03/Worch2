package com.worch.mapper;


import com.worch.model.dto.response.ChannelResponseDto;
import com.worch.model.entity.Channel;
import org.mapstruct.Mapper;
import org.mapstruct.ReportingPolicy;

import java.util.List;

@Mapper(componentModel = "spring", unmappedTargetPolicy = ReportingPolicy.IGNORE, uses = DateMapper.class)
public interface ChannelMapper {
    ChannelResponseDto toDto(Channel channel);

    default List<ChannelResponseDto> toDtoList(List<Channel> channels) {
        return channels.stream()
                .map(this::toDto)
                .collect(java.util.stream.Collectors.toList());
    }
}
