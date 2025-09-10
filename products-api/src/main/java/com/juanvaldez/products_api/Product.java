package com.juanvaldez.products_api;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.PositiveOrZero;

@Entity 
@Table(name = "products")
public class Product {

    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @NotBlank
    private String name;

    @NotBlank
    private String description;

    @PositiveOrZero
    private double price;

    private boolean offer;

    public Product() {}

    public Product(String name, String description, double price, boolean offer) {
    this.name = name; this.description = description; this.price = price; this.offer = offer;}
    public Long getId() { return id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }
    public boolean isOffer() { return offer; }
    public void setOffer(boolean offer) { this.offer = offer; }
}
