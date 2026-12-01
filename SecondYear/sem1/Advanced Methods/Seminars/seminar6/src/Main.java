import domain.Grade;
import domain.Homework;
import domain.Student;

import javax.naming.InsufficientResourcesException;
import java.time.LocalDate;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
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


    public static void requirment4(List<Grade> grades, Integer group) {
        List<Grade> filteredGrades = grades.stream()
                .filter(grade -> String.valueOf(grade.getStudent().getGroup()).startsWith(group.toString()))
                .toList();

        Map<Integer, Double> groupAverages = filteredGrades.stream()
                .collect(Collectors.groupingBy(
                        grade -> grade.getStudent().getGroup(),
                        Collectors.averagingDouble(Grade::getValue)
                ));

        List<Integer> sortedGroups = groupAverages.entrySet().stream()
                .sorted(Map.Entry.<Integer, Double>comparingByValue().reversed())
                .map(Map.Entry::getKey)
                .toList();

        sortedGroups.forEach(System.out::println);
    }


    public static void requirment5(List<Grade> grades) {

        Map<Integer, List<Grade>> gradesByGroup = grades.stream()
                .collect(Collectors.groupingBy(grade -> grade.getStudent().getGroup()));


        Map<Integer, Double> scoreByGroup = gradesByGroup.entrySet().stream()
                .collect(Collectors.toMap(
                        Map.Entry::getKey,
                        entry -> {
                            List<Grade> groupGrades = entry.getValue();


                            double average = groupGrades.stream()
                                    .mapToDouble(Grade::getValue)
                                    .average()
                                    .orElse(0.0);


                            long studentCount = groupGrades.stream()
                                    .map(Grade::getStudent)
                                    .distinct()
                                    .count();

                            return studentCount > 0 ? (average / studentCount) : 0.0;
                        }
                ));

        List<Integer> sortedGroups = scoreByGroup.entrySet().stream()
                .sorted(Map.Entry.<Integer, Double>comparingByValue().reversed())
                .map(Map.Entry::getKey)
                .toList();

        // Afișare
        sortedGroups.forEach(g -> System.out.println("Grupa " + g + " -> Scor: " + scoreByGroup.get(g)));
    }


    public static void requirment6(List<Grade> grades) {

        Map<Integer, List<Grade>> gradesByGroup = grades.stream()
                .collect(Collectors.groupingBy( grade -> grade.getStudent().getGroup()));

    }

    public static void main(String[] args) {
        List<Grade> grades = getGrades(getStudents(), getHomeworks());
        grades.forEach(System.out::println);
        requirment4(grades, 214);

    }
}