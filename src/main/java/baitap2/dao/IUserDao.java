package baitap2.dao;

import baitap2.entity.User;

public interface IUserDao {
    void insert(User user);
    User findByUsername(String username);
    boolean checkExistUsername(String username);
    boolean checkExistEmail(String email);
}