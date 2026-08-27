package baitap2.service.impl;

import baitap2.dao.IUserDao;
import baitap2.dao.impl.UserDaoImpl;
import baitap2.entity.User;
import baitap2.service.IUserService;

public class UserServiceImpl implements IUserService {
    IUserDao userDao = new UserDaoImpl();

    @Override
    public User login(String username, String password) {
        User user = this.findByUsername(username);
        if (user != null && password.equals(user.getPassword())) {
            return user;
        }
        return null;
    }

    @Override
    public boolean register(String username, String password, String email, String fullname, String phone) {
        if (userDao.checkExistUsername(username)) return false;
        long millis = System.currentTimeMillis();
        java.sql.Date date = new java.sql.Date(millis);
        
        User user = new User();
        user.setUsername(username);
        user.setPassword(password);
        user.setEmail(email);
        user.setFullName(fullname);
        user.setPhone(phone);
        user.setRoleid(3); // Mặc định User thường
        user.setCreatedDate(date);
        
        userDao.insert(user);
        return true;
    }

    @Override
    public User findByUsername(String username) {
        return userDao.findByUsername(username);
    }
}