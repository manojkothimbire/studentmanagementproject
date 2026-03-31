package in.fmi.Services;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import in.fmi.Dao.studentrepository;
import in.fmi.entities.Student;

@Service
public class studentimplementservices implements studentservice {
	
	
	  @Autowired
	    private studentrepository repository;
	  
	  @Autowired
	  private BCryptPasswordEncoder encoder;
	  
	  @Override
	  public void saveStudent(Student student) {

		    String rawPassword = student.getPassword();

		    // 🔐 Encrypt password
		    String encodedPassword = encoder.encode(rawPassword);

		    student.setPassword(encodedPassword);

		    repository.save(student);
		}

	  @Override
	  public Student login(String email, String password) {

		    Student user = repository.findByEmail(email);

		    if (user != null && encoder.matches(password, user.getPassword())) {
		        return user;
		    }

		    return null;
		}
	  
	  
	    @Override
	    public boolean addstudent(Student student) {
	        repository.save(student);
	        return true;
	    }

	    @Override
	    public List<Student> getAllStudents() {
	        return repository.findAll();
	    }

	    @Override
	    public Student getStudentById(String rollno) {
	        return repository.findById(rollno).orElse(null);
	    }

	    @Override
	    public void updateStudent(Student student) {
	        repository.save(student); // update
	    }

	    @Override
	    public void deleteStudent(String rollno) {
	        repository.deleteById(rollno);
	    }
	    public Student getByEmail(String email) {
	        return repository.findByEmail(email);
	    }

	    @Override
	    public void updatePassword(String email, String password) {

	        Student user = repository.findByEmail(email);

	        String encoded = encoder.encode(password); // 🔐 encrypt
	        user.setPassword(encoded);

	        repository.save(user);
	    }
	    
	}

