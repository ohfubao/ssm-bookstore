package com.bookstore.service.impl;

import com.bookstore.mapper.SecondTypeMapper;
import com.bookstore.pojo.SecondType;
import com.bookstore.service.SecondTypeService;
import org.springframework.stereotype.Service;
import javax.annotation.Resource;
import java.util.List;

@Service
public class SecondTypeServiceImpl implements SecondTypeService {
    @Resource
    private SecondTypeMapper secondTypeMapper;

    @Override
    public List<SecondType> getAllType() {
        return secondTypeMapper.selectAllType();
    }
}
