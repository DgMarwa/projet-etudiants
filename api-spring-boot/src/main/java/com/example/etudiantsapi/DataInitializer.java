package com.example.etudiantsapi;

import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;
import java.time.LocalDate;

@Component
public class DataInitializer implements CommandLineRunner {

    private final EtudiantRepository repository;

    public DataInitializer(EtudiantRepository repository) {
        this.repository = repository;
    }

    @Override
    public void run(String... args) {
        if (repository.count() == 0) {
            repository.save(new Etudiant(null, "12345678", "Ahmed Ben Ali", LocalDate.of(2002, 5, 15)));
            repository.save(new Etudiant(null, "87654321", "Fatma Trabelsi", LocalDate.of(2001, 8, 22)));
            repository.save(new Etudiant(null, "11223344", "Mohamed Krimi", LocalDate.of(2003, 1, 10)));
            repository.save(new Etudiant(null, "55667788", "Aicha Mansour", LocalDate.of(2000, 11, 5)));
            repository.save(new Etudiant(null, "99887766", "Youssef Jlassi", LocalDate.of(2002, 3, 30)));
            System.out.println("✅ 5 étudiants initiaux ajoutés !");
        }
    }
}