package com.tap.model;

public class Restaurant {

    private int id;
    private String name;
    private String location;
    private double rating;
    private String image;
    private String description;

    public Restaurant() {}
    

	public Restaurant(int id, String name, String location, double rating, String image, String description) {
		super();
		this.id = id;
		this.name = name;
		this.location = location;
		this.rating = rating;
		this.image = image;
		this.description = description;
	}


	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getLocation() {
		return location;
	}

	public void setLocation(String location) {
		this.location = location;
	}

	public double getRating() {
		return rating;
	}

	public void setRating(double rating) {
		this.rating = rating;
	}

	public String getImage() {
		return image;
	}

	public void setImage(String image) {
		this.image = image;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}


	@Override
	public String toString() {
		return "Restaurant [id=" + id + ", name=" + name + ", location=" + location + ", rating=" + rating + ", image="
				+ image + ", description=" + description + "]";
	}

   
}
