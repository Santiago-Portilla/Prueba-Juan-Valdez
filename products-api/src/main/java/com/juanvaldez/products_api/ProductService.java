package com.juanvaldez.products_api;

import java.util.List;

import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

@Service
public class ProductService {
    private final ProductRepository repo;

    public ProductService(ProductRepository repo) { this.repo = repo;}

    public List<Product> findAll() {return repo.findAll();}

    public Product findById(Long id) {
    return repo.findById(id)
      .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "Product not found"));
  }

  public Product create(Product p) { return repo.save(p); }

  public Product update(Long id, Product p) {
    Product cur = findById(id);
    cur.setName(p.getName());
    cur.setDescription(p.getDescription());
    cur.setPrice(p.getPrice());
    cur.setOffer(p.isOffer());
    return repo.save(cur);
  }

  public void delete(Long id) { repo.deleteById(id); }
    
}
