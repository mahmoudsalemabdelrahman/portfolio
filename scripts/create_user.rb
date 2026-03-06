# Use this script to create the admin user
# Run with: bin/rails runner scripts/create_user.rb

email = "admin@example.com"
password = "password123"

user = User.find_or_initialize_by(email_address: email)
user.password = password

if user.save
  puts "User created successfully!"
  puts "Email: #{email}"
  puts "Password: #{password}"
  puts "Please change your password after logging in."
else
  puts "Failed to create user: #{user.errors.full_messages.join(', ')}"
end
