package com.bookstore.service.impl;

import com.bookstore.mapper.PublishMapper;
import com.bookstore.pojo.Publish;
import com.bookstore.service.PublishService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class PublishServiceImpl implements PublishService {
    @Autowired
    private PublishMapper publishMapper;

    @Override
    public List<Publish> findAllPublish() {
        return publishMapper.selectAllPublish();
    }
}
