package in.fmi.Main;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.persistence.autoconfigure.EntityScan;
import org.springframework.context.ApplicationContext;
import org.springframework.data.jpa.repository.config.EnableJpaRepositories;
import org.springframework.web.servlet.view.InternalResourceViewResolver;



@SpringBootApplication(scanBasePackages = "in.fmi")
@EnableJpaRepositories(basePackages = "in.fmi.Dao")
@EntityScan(basePackages = "in.fmi.entities")

public class Application {

	public static void main(String[] args) {
	ApplicationContext context=	SpringApplication.run(Application.class, args);
		InternalResourceViewResolver resolver =
			    context.getBean(InternalResourceViewResolver.class);
		
	}

}
