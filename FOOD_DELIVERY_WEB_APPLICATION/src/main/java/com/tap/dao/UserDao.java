package com.tap.dao;

import com.tap.model.User;

public interface UserDao {

    boolean register(User user);

    User login(String email, String password);
}
