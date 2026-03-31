package com.example.etudiantsapi;

import org.springframework.web.bind.annotation.*;
import java.util.List;
@CrossOrigin(origins = "http://localhost:52831")  // ou utilisez "*" pour tous (déconseillé en prod)
@RestController
@RequestMapping("/api/etudiants")
@CrossOrigin(origins = "*")  // important pour l'app mobile
public class EtudiantController {

    private final EtudiantRepository repository;

    public EtudiantController(EtudiantRepository repository) {
        this.repository = repository;
    }

    @GetMapping
    public List<Etudiant> getAllEtudiants() {
        return repository.findAll();
    }
}