package org.onlineshopping.config;

import org.springframework.web.WebApplicationInitializer;
import org.springframework.web.context.support.AnnotationConfigWebApplicationContext;
import org.springframework.web.servlet.DispatcherServlet;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRegistration;

public class WebAppInitializer implements WebApplicationInitializer{
	@Override
	public void onStartup(ServletContext servletContext) throws ServletException 
	{
		AnnotationConfigWebApplicationContext ctx = new AnnotationConfigWebApplicationContext();
		ctx.register(WebAppConfig.class);
		DispatcherServlet ds = new DispatcherServlet(ctx);
		ServletRegistration.Dynamic servlet = servletContext.addServlet("dispatcher", ds);
		servlet.addMapping("/");
		servlet.setLoadOnStartup(1);
		
		AnnotationConfigWebApplicationContext ctx1 = new AnnotationConfigWebApplicationContext();
		ctx1.register(DBConfig.class);
	}
	
}
