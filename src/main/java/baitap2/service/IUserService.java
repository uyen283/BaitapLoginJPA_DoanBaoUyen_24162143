package baitap2.service;

import baitap2.entity.User;

public interface IUserService {
    User login(String username, String password);
    boolean register(String username, String password, String email, String fullname, String phone);
    User findByUsername(String username);
}