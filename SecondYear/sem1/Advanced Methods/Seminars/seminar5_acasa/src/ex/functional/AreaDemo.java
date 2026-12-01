package ex.functional;

import java.util.List;

public class AreaDemo {

    static<E> void printArea(List<E> figures, Area<E> area){
        for (E figure : figures){
            System.out.println(area.compute(figure));
        }
    }

    public static void main(String[] args) {

        List<Circle> circles = List.of(new Circle(2), new Circle(3), new Circle(5));


        //clasa anonima
        Area<Circle> areaAnonymous = new Area<Circle>() {
            @Override
            public double compute(Circle figure) {
                return Math.PI * figure.getRadius() * figure.getRadius();
            }
        };

        printArea(circles, areaAnonymous);


        //lambda            compilatorul stie atuomat ca e un circle deoarece variabila este Area<Circle>
        System.out.println("Lambda");
        Area<Circle> areaLambda = c -> Math.PI * c.getRadius() * c.getRadius();
        printArea(circles, areaAnonymous);

        System.out.println("Referinta la metoda statica");
        //referinta la metoda statica
        Area<Circle> areaRef = Circle::area;
        printArea(circles, areaRef);

        // 4. Lambda transmis direct inline (pentru patrate
        System.out.println("Lambda transmis direct inline");
        List<Square> squares = List.of(new Square(3), new Square(4));
        printArea(squares, s -> s.getSide() * s.getSide());
    }


}
