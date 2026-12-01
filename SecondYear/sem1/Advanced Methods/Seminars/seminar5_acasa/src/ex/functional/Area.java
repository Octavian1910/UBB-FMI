package ex.functional;

import java.util.List;

@FunctionalInterface
public interface Area<E> {

    public abstract double compute(E figure);



}
