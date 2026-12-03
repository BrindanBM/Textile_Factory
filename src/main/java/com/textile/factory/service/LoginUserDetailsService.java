package com.textile.factory.service;

import com.textile.factory.entity.User;
import com.textile.factory.repository.UserRepository;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

import java.util.List;

/** Tells Spring Security how to find a login user: by userName, among users that have a password. */
@Service
public class LoginUserDetailsService implements UserDetailsService {

    private final UserRepository userRepository;

    public LoginUserDetailsService(UserRepository userRepository) {
        this.userRepository = userRepository;
    }

    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        List<User> matches = userRepository.findByUserNameIgnoreCaseAndPasswordIsNotNull(username.trim());
        // names are only unique per user type, so two login users with the same name would be ambiguous
        if (matches.size() != 1) {
            throw new UsernameNotFoundException("No single login user named " + username);
        }
        User user = matches.get(0);
        return org.springframework.security.core.userdetails.User
                .withUsername(user.getUserName())
                .password(user.getPassword())
                .roles(user.getUserType().name()) // e.g. ROLE_ADMIN, for restricting pages later
                .build();
    }
}
