package com.juanvaldez.products_api;

import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
public class DataSeeder implements CommandLineRunner {

    private final ProductRepository repo;
    public DataSeeder(ProductRepository repo) { this.repo = repo; }


    @Override
    public void run(String... args) throws Exception {
        if (repo.count() == 0) {
            repo.save(new Product("Camiseta", "Camiseta 100% algodón", 49900, true));
            repo.save(new Product("Pantalón", "Pantalón slim fit", 99900, false));
            repo.save(new Product("Zapatos", "Zapatos de cuero", 199900, true));
        }
    }
    
}
