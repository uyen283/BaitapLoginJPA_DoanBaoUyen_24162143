package baitap2.config;

import jakarta.persistence.EntityManager;
import baitap2.dao.impl.UserDaoImpl;
import baitap2.entity.User;

public class Test {
    public static void main(String[] args) {
        try {
            EntityManager enma = JpaConfig.getEntityManager();
            if (enma != null && enma.isOpen()) {
                System.out.println("======> KẾT NỐI JPA THÀNH CÔNG! <======");
            }

            // Tạo tài khoản Admin mặc định cho CSDL mới
            UserDaoImpl userDao = new UserDaoImpl();
            if (userDao.findByUsername("admin") == null) {
                User admin = new User();
                admin.setUsername("admin");
                admin.setPassword("123");
                admin.setFullName("Quản trị viên JPA");
                admin.setEmail("admin@jpa.com");
                admin.setRoleid(1); // Quyền Admin
                userDao.insert(admin);
                System.out.println("======> ĐÃ TẠO TÀI KHOẢN ADMIN MẪU (admin / 123) <======");
            }
        } catch (Exception e) {
            e.printStackTrace();
            System.out.println("======> KẾT NỐI THẤT BẠI! <======");
        }
    }
}