require "csv"

# Clear existing data
Product.destroy_all
Category.destroy_all

csv_path = Rails.root.join("db", "products.csv")

CSV.foreach(csv_path, headers: true) do |row|
  # Match instructor CSV headers exactly
  category = Category.find_or_create_by!(name: row["category"])

  Product.create!(
    title: row["name"],                # CSV uses "name"
    description: row["description"],
    price: row["price"],
    stock_quantity: row["stock quantity"],  # CSV uses space
    category: category
  )
end

puts "Created #{Category.count} categories."
puts "Created #{Product.count} products."