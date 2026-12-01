import domain.Grade;
import domain.Homework;
import domain.Student;

import java.time.LocalDate;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.stream.Collector;
import java.util.stream.Collectors;

//TIP To <b>Run</b> code, press <shortcut actionId="Run"/> or
// click the <icon src="AllIcons.Actions.Execute"/> icon in the gutter.
public class Main {
    private static List<Student> getStudents() {
        Student s1 = new Student("andrei", 221);
        s1.setId(1L);
        Student s2 = new Student("dan", 222);
        s2.setId(2L);
        Student s3 = new Student("gigi", 221);
        s3.setId(3L);
        Student s4 = new Student("costel", 222);
        s4.setId(4L);
        return Arrays.asList(s1, s2, s3, s4);
    }

    private static List<Homework> getHomeworks() {
        return Arrays.asList(
                new Homework("t1", "desc1"),
                new Homework("t2", "desc2"),
                new Homework("t3", "desc3"),
                new Homework("t4", "desc4")
        );
    }

    private static List<Grade> getGrades(List<Student> stud, List<Homework> homeworks) {
        return Arrays.asList(
                new Grade(stud.get(0), homeworks.get(0), 10d, LocalDate.of(2019, 11, 2), "profesor1"),
                new Grade(stud.get(0), homeworks.get(1), 10d, LocalDate.of(2019, 11, 2), "profesor2"),
                new Grade(stud.get(1), homeworks.get(0), 9d, LocalDate.of(2019, 11, 2).minusWeeks(1), "profesor1"),
                new Grade(stud.get(1), homeworks.get(1), 10d, LocalDate.of(2019, 10, 20), "profesor2"),
                new Grade(stud.get(1), homeworks.get(2), 10d, LocalDate.of(2019, 10, 20), "profesor2"),
                new Grade(stud.get(2), homeworks.get(1), 7d, LocalDate.of(2019, 10, 28), "profesor1"),
                new Grade(stud.get(2), homeworks.get(3), 9d, LocalDate.of(2019, 10, 27), "profesor2"),
                new Grade(stud.get(1), homeworks.get(3), 10d, LocalDate.of(2019, 10, 29), "profesor2")
        );
    }

    public static void main(String[] args) {
        List<Grade> grades = getGrades(getStudents(), getHomeworks());
        grades.forEach(System.out::println);

        String substr_student = "";

        Map<Student, Double> mediiPerStudent = grades.stream()
                .filter(grade -> grade.getStudent().getName().contains(substr_student))
                .collect(Collectors.groupingBy(
                        grade -> grade.getStudent(),
                        Collectors.averagingDouble(grade -> grade.getValue())));

        mediiPerStudent.entrySet().stream()
                .sorted((e1, e2) -> Double.compare(e2.getValue(), e1.getValue()))
                .forEach(entry -> {
                    System.out.println(entry.getKey().getName() + "are media " + entry.getValue());
                });

        String substr_teacher = "";
        Map<String, Double> profesorii_medii_note_date_descrescator = grades.stream().filter(grade -> grade.getTeacher().contains(substr_teacher))
                .collect(Collectors.groupingBy(
                        grade -> grade.getTeacher(),
                        Collectors.averagingDouble(Grade::getValue)
                ));


        profesorii_medii_note_date_descrescator.entrySet().stream()
                .sorted((t1, t2) -> Double.compare(t2.getValue(), t1.getValue()))
                .forEach(entry -> System.out.println("Teacher: " + entry.getKey() + " Medie : " + entry.getValue()));


        int gr = 221;
        Map<Homework, Long> note_de_la_o_grupa = grades.stream()
                .filter(grade -> grade.getStudent().getGroup() == gr)
                .collect(Collectors.groupingBy(
                        Grade::getHomework,
                        Collectors.counting()
                ));

        note_de_la_o_grupa.entrySet().stream()
                .sorted((n1, n2) -> Long.compare(n2.getValue(), n1.getValue()))
                .forEach(entry ->
                        System.out.println("Tema: " + entry.getKey().getId() + " - Studenti: " + entry.getValue()));

        String prefix = "";
        Map<Integer, Double> mediiPerGrupa = grades.stream().filter(grade -> String.valueOf(grade.getStudent().getGroup()).startsWith(prefix))
                .collect(Collectors.groupingBy(
                        grade -> grade.getStudent().getGroup(),
                        Collectors.averagingDouble(Grade::getValue)
                ));

        mediiPerGrupa.entrySet().stream()
                .sorted((g1, g2) -> Double.compare(g2.getValue(), g1.getValue()))
                .forEach(entry -> System.out.println("Grupa: " + entry.getKey() + " | Medie: " + entry.getValue()));


        record GroupStats(double media, long nrStudenti) {
            double scor() {
                return nrStudenti == 0 ? 0 : media / nrStudenti;
            }
        }


        record StatisticaGrupa(int grupa, double raport) {
        }

        List<StatisticaGrupa> clasamentGrupe = grades.stream()
                .collect(Collectors.groupingBy(grade -> grade.getStudent().getGroup()))
                .entrySet().stream()
                .map(entry -> {
                    int grupa = entry.getKey();
                    List<Grade> lista = entry.getValue();

                    double media = lista.stream()
                            .mapToDouble(Grade::getValue)
                            .average()
                            .orElse(0.0);

                    long nrStudenti = lista.stream()
                            .map(Grade::getStudent)
                            .distinct()
                            .count();

                    return new StatisticaGrupa(grupa, nrStudenti == 0 ? 0 : media / nrStudenti);
                })
                .sorted((s1, s2) -> Double.compare(s2.raport(), s1.raport()))
                .toList();

        clasamentGrupe.forEach(s -> System.out.println("Grupa: " + s.grupa() + " | Raport: " + s.raport()));


    }
}