package in.fmi.Dao;

import org.springframework.data.jpa.repository.JpaRepository;

import in.fmi.entities.Student;


public interface studentrepository extends JpaRepository<Student, String>{
	
    Student findByEmailAndPassword(String email, String password);

	Student findByEmail(String email);


}
