package in.fmi.Main;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import in.fmi.Services.studentservice;
import in.fmi.entities.Student;
import jakarta.servlet.http.HttpSession;



@Controller
public class StudentController {


    @Autowired
    private studentservice service;
    
    @GetMapping({"/", "/home"})
    public String homePage() {
        System.out.println("Home page called");
        return "home";
    }

    @GetMapping("/register")
    public String showForm() {
        return "registration";
    }

    // ✅ 2. Register Student
    @PostMapping("/registrationpage")
    public String register(Student student) {

        service.saveStudent(student);

        return "login";
    }

    // ✅ 3. Show Login Page
    @GetMapping("/login")
    public String showLogin() {
        return "login";   // show login page
    }
    @PostMapping("/login")
    public String processLogin(@RequestParam String email,
                               @RequestParam String password,
                               HttpSession session,
                               Model model) {

        Student student = service.login(email, password);

        if (student != null) {

            session.setAttribute("user", student);

            // ✅ Role check
            if ("ADMIN".equalsIgnoreCase(student.getRole())) {

                List<Student> list = service.getAllStudents();
                model.addAttribute("students", list);

                return "admin_dashboard"; // Admin page

            } else {

                return "student_dashboard"; // Student page
            }

        } else {
            model.addAttribute("error", "Invalid Email or Password");
            return "login";
        }
    }

    // ✅ 5. Open Edit Page (FIXED)
    @GetMapping("/Edit/{rollno}")
    public String showUpdateForm(@PathVariable String rollno, Model model) {

        // ⚠️ Since you don't have getStudentById(),
        // we fetch from list manually
        List<Student> list = service.getAllStudents();

        Student foundStudent = null;

        for (Student s : list) {
            if (s.getRollno().equals(rollno)) {
                foundStudent = s;
                break;
            }
        }

        model.addAttribute("student", foundStudent);

        return "Edit";
    }

    // ✅ 6. Update Student
    @PostMapping("/updateStudent")
    public String updateStudent(@ModelAttribute Student student) {

        service.updateStudent(student);

        return "redirect:/login"; // or /students if you create it
    }

    @GetMapping("/delete/{rollno}")
    public String showdeleteStudent(@PathVariable String rollno) {

        service.deleteStudent(rollno);

        return "redirect:/admin"; // ✅ correct
    }
    @GetMapping("/admin")
    public String adminDashboard(Model model, HttpSession session) {

        Student user = (Student) session.getAttribute("user");

        // 🔒 session protection
        if (user == null) {
            return "redirect:/login";
        }

        List<Student> list = service.getAllStudents();
        model.addAttribute("students", list);

        return "admin_dashboard";
    }
    
    @GetMapping("/logout")
    public String logout(HttpSession session) {

        session.invalidate();   // ✅ destroy session

        return "redirect:/login";   // go back to login page
    }
    
 // Show forgot page
    @GetMapping("/forgot")
    public String forgotPage() {
        return "forgot";
    }

    // Handle email check
    @PostMapping("/forgot-password")
    public String checkEmail(@RequestParam String email, Model model) {

        Student user = service.getByEmail(email);

        if (user != null) {
            model.addAttribute("email", email);
            return "reset"; // go to reset page
        } else {
            model.addAttribute("error", "Email not found!");
            return "forgot";
        }
    }

    // Update password
    @PostMapping("/reset-password")
    public String resetPassword(@RequestParam String email,
                                @RequestParam String password,
                                Model model) {

        service.updatePassword(email, password);

        model.addAttribute("msg", "Password updated successfully!");
        return "login";
    }
}

