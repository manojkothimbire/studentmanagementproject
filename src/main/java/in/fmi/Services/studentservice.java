package in.fmi.Services;

import java.util.List;

import in.fmi.entities.Student;

public interface studentservice {
	
	public boolean addstudent(Student student);

    public List<Student> getAllStudents();   // ✅ no parameter

	 public Student getStudentById(String rollno);  // ✅ clear

	 public void updateStudent(Student student);    // ✅ best practice

	 public void deleteStudent(String rollno);

	 public Student login(String email, String password);    
	 public void updatePassword(String email, String password);

	 public Student getByEmail(String email);
	 public void saveStudent(Student student);
}
