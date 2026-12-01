package domain;

import java.util.function.Predicate;

public class CriteriaUser {
    private CriteriaUser(){}

    public static Predicate<User> hasAtLeastOneFriendship(){
        return u -> u.getFriends().size() >= 1;
    }

    public static Predicate<User> firstNameStartsWith(String prefix) {
        return user -> user != null && user.getFirstName() != null && user.getFirstName().startsWith(prefix);
    }

    public static Predicate<User> hasName(String name) {
        return u -> u != null && (name.equals(u.getFirstName()) || name.equals(u.getLastName()));
    }

    public static Predicate<User> withoutFriends() {
        return hasAtLeastOneFriendship().negate();
    }
}
