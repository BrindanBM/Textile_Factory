package com.textile.factory.repository;

import com.textile.factory.entity.User;
import com.textile.factory.enums.UserType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface UserRepository extends JpaRepository<User, Integer> {

    List<User> findByUserType(UserType userType);

    boolean existsByUserNameIgnoreCaseAndUserType(String userName, UserType userType);

    Optional<User> findFirstByUserNameIgnoreCaseAndUserType(String userName, UserType userType);

    /** Users with this name who can log in (have a password). Used by the login. */
    List<User> findByUserNameIgnoreCaseAndPasswordIsNotNull(String userName);
}
