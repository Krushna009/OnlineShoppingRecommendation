package org.onlineshopping.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.datasource.DriverManagerDataSource;

@Configuration
@ComponentScan(basePackages = {"org.onlineshopping"})
public class DBConfig 
{
	@Bean
	public DriverManagerDataSource getDataSource()
	{
		DriverManagerDataSource dataSources = new DriverManagerDataSource();
		dataSources.setDriverClassName("com.mysql.cj.jdbc.Driver");
		dataSources.setUsername("root");
		dataSources.setPassword("@Dethe2580");
		dataSources.setUrl("jdbc:mysql://localhost:3306/onlineshopping");
		return dataSources;
	}
	@Bean(name="jdbcTemplate")
	public JdbcTemplate getTemplate()
	{
		return new JdbcTemplate(this.getDataSource());
	}
}
