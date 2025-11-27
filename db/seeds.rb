# Create Roles
admin_role = Role.find_or_create_by!(name: "Admin") do |role|
  role.permissions = { all: true }
end

operator_role = Role.find_or_create_by!(name: "Operator") do |role|
  role.permissions = { reservations: true, products: true }
end

# Create Admin User
admin_user = User.find_or_create_by!(email: "admin@campground.com") do |user|
  user.role = admin_role
  user.password = "password123"
  user.first_name = "Admin"
  user.last_name = "User"
end

# Create Operator User
operator_user = User.find_or_create_by!(email: "operator@campground.com") do |user|
  user.role = operator_role
  user.password = "password123"
  user.first_name = "Operator"
  user.last_name = "User"
end

# Create Categories
tent_category = Category.find_or_create_by!(name: "Tent Sites") do |cat|
  cat.description = "Tent camping sites"
  cat.is_active = true
end

rv_category = Category.find_or_create_by!(name: "RV Sites") do |cat|
  cat.description = "RV and trailer sites"
  cat.is_active = true
end

cabin_category = Category.find_or_create_by!(name: "Cabins") do |cat|
  cat.description = "Cabin rentals"
  cat.is_active = true
end

glamping_category = Category.find_or_create_by!(name: "Glamping") do |cat|
  cat.description = "Glamping accommodations"
  cat.is_active = true
end

# Create Sample Products (Campsites)
products_data = [
  { name: "Site 101 - tent", sku: "SITE-101", price_per_night: 35, max_guests: 4, category: tent_category },
  { name: "Site 201 - rv", sku: "SITE-201", price_per_night: 65, max_guests: 6, category: rv_category },
  { name: "Site 401 - glamping", sku: "SITE-401", price_per_night: 95, max_guests: 4, category: glamping_category },
  { name: "Site 202 - rv", sku: "SITE-202", price_per_night: 50, max_guests: 6, category: rv_category },
  { name: "Site A-101 - rv", sku: "SITE-A101", price_per_night: 65, max_guests: 6, category: rv_category },
  { name: "Site B-201 - tent", sku: "SITE-B201", price_per_night: 35, max_guests: 4, category: tent_category },
  { name: "Site C-301 - cabin", sku: "SITE-C301", price_per_night: 120, max_guests: 6, category: cabin_category },
  { name: "Site A-103 - rv", sku: "SITE-A103", price_per_night: 62, max_guests: 6, category: rv_category },
  { name: "Site A-105 - rv", sku: "SITE-A105", price_per_night: 60, max_guests: 6, category: rv_category },
  { name: "Site B-202 - tent", sku: "SITE-B202", price_per_night: 35, max_guests: 4, category: tent_category },
  { name: "Site B-204 - tent", sku: "SITE-B204", price_per_night: 40, max_guests: 4, category: tent_category },
  { name: "Site C-302 - cabin", sku: "SITE-C302", price_per_night: 140, max_guests: 8, category: cabin_category },
  { name: "Site D-402 - glamping", sku: "SITE-D402", price_per_night: 200, max_guests: 4, category: glamping_category },
  { name: "Site E-501 - group", sku: "SITE-E501", price_per_night: 250, max_guests: 20, category: tent_category },
  { name: "Site B-205 - tent", sku: "SITE-B205", price_per_night: 42, max_guests: 4, category: tent_category },
  { name: "Site A-107 - rv", sku: "SITE-A107", price_per_night: 63, max_guests: 6, category: rv_category },
  { name: "Site C-304 - cabin", sku: "SITE-C304", price_per_night: 130, max_guests: 6, category: cabin_category },
]

products_data.each do |product_data|
  Product.find_or_create_by!(sku: product_data[:sku]) do |product|
    product.name = product_data[:name]
    product.category = product_data[:category]
    product.price_per_night = product_data[:price_per_night]
    product.max_guests = product_data[:max_guests]
    product.tax_rate = 10.0
    product.is_active = true
  end
end

puts "Seeded #{Role.count} roles, #{User.count} users, #{Category.count} categories, and #{Product.count} products"
