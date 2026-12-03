package com.textile.factory.repository;

import com.textile.factory.entity.User;
import com.textile.factory.enums.UserType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface UserRepository extends JpaRepository<User, Integer> {

    List<User> findByUserType(UserType userType);

    boolean existsByUserNameIgnoreCaseAndUserType(String userName, UserType userType);
}
