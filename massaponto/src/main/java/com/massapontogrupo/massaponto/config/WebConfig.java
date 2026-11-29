package com.massapontogrupo.massaponto.config;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.multipart.support.StandardServletMultipartResolver;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurer;

import java.nio.file.Path;
import java.nio.file.Paths;

@Configuration
public class WebConfig implements WebMvcConfigurer {

    private final Path pastaUploads;

    public WebConfig(@Value("${app.uploads.dir:uploads/produtos}") String uploadsDir) {
        this.pastaUploads = Paths.get(uploadsDir).toAbsolutePath().normalize();
    }

    @Bean
    public StandardServletMultipartResolver multipartResolver() {
        return new StandardServletMultipartResolver();
    }

    @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        String local = this.pastaUploads.toUri().toString();   // pasta uploads/produtos
        if (!local.endsWith("/")) {
            local += "/";
        }
        registry.addResourceHandler("/uploads/produtos/**")
                .addResourceLocations(local);
    }
}