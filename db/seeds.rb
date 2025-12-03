# Clear existing data in correct order
OrderItem.destroy_all
Order.destroy_all
CartItem.destroy_all
Cart.destroy_all
ProductTag.destroy_all
Product.destroy_all
Category.destroy_all
Address.destroy_all
Province.destroy_all
Page.destroy_all
Tag.destroy_all
# Create provinces


provinces = [
  { name: "Alberta", abbr: "AB", gst: 5.0, pst: 0.0, hst: 0.0 },
  { name: "British Columbia", abbr: "BC", gst: 5.0, pst: 7.0, hst: 0.0 },
  { name: "Manitoba", abbr: "MB", gst: 5.0, pst: 7.0, hst: 0.0 },
  { name: "New Brunswick", abbr: "NB", gst: 0.0, pst: 0.0, hst: 15.0 },
  { name: "Newfoundland and Labrador", abbr: "NL", gst: 0.0, pst: 0.0, hst: 15.0 },
  { name: "Northwest Territories", abbr: "NT", gst: 5.0, pst: 0.0, hst: 0.0 },
  { name: "Nova Scotia", abbr: "NS", gst: 0.0, pst: 0.0, hst: 15.0 },
  { name: "Nunavut", abbr: "NU", gst: 5.0, pst: 0.0, hst: 0.0 },
  { name: "Ontario", abbr: "ON", gst: 0.0, pst: 0.0, hst: 13.0 },
  { name: "Prince Edward Island", abbr: "PE", gst: 0.0, pst: 0.0, hst: 15.0 },
  { name: "Quebec", abbr: "QC", gst: 5.0, pst: 9.975, hst: 0.0 },
  { name: "Saskatchewan", abbr: "SK", gst: 5.0, pst: 6.0, hst: 0.0 },
  { name: "Yukon", abbr: "YT", gst: 5.0, pst: 0.0, hst: 0.0 }
]

provinces.each do |prov|
  Province.create!(prov)
end

puts "Created #{Province.count} provinces"


# Create tags
Tag.destroy_all

tags = [ "Performance", "OEM", "Aftermarket", "Heavy Duty", "Economy", "Premium", "Best Seller", "New Arrival" ]

tags.each do |tag_name|
  Tag.create!(name: tag_name)
end

puts "Created #{Tag.count} tags"

# Create categories
categories = [
  { name: "Brakes", description: "Brake pads, rotors, calipers and brake accessories" },
  { name: "Filters", description: "Oil filters, air filters, fuel filters and cabin filters" },
  { name: "Lighting", description: "Headlights, tail lights, fog lights and bulbs" },
  { name: "Engine Parts", description: "Spark plugs, belts, gaskets and engine components" },
  { name: "Suspension", description: "Shocks, struts, springs and suspension components" },
  { name: "Exhaust", description: "Mufflers, exhaust pipes, catalytic converters" }
]

categories.each do |cat|
  Category.create!(cat)
end

puts "Created #{Category.count} categories"

# Create products
Category.all.each do |category|
  rand(15..20).times do
    Product.create!(
      name: Faker::Vehicle.make_and_model + " " + category.name.singularize,
      description: Faker::Lorem.paragraph(sentence_count: 3),
      price: Faker::Commerce.price(range: 20.0..500.0),
      quantity: rand(0..100),
      category: category,
      on_sale: [ true, false, false, false ].sample,
      sale_price: Faker::Commerce.price(range: 15.0..400.0)
    )
  end
end

puts "Created #{Product.count} products"

# Create pages
Page.destroy_all

Page.create!(
  title: "About Us",
  slug: "about",
  content: "Prairie Performance Auto Parts has been serving Winnipeg and Manitoba since 2016. Our team of 12 dedicated employees includes experienced sales staff, warehouse assistants, and certified automotive technicians. We pride ourselves on providing quality car parts for both everyday drivers and performance enthusiasts. Visit our store or shop online for all your automotive needs."
)

Page.create!(
  title: "Contact Us",
  slug: "contact",
  content: "Prairie Performance Auto Parts\n\n123 Main Street\nWinnipeg, Manitoba R3C 1A5\n\nPhone: (204) 555-0123\nEmail: info@prairieperformance.ca\n\nStore Hours:\nMonday - Friday: 8:00 AM - 6:00 PM\nSaturday: 9:00 AM - 5:00 PM\nSunday: Closed"
)

puts "Created #{Page.count} pages"
