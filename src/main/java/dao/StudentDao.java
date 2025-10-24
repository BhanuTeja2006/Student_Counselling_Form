package dao;

import java.util.*;

import beans.Student;

public interface StudentDao {
	boolean addStudent(Student student);
	List<Student> getAllStudents();
}
