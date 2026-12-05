User.find_or_create_by!(
  email: "admin@prairietechhub.ca"
) do |user|
  user.password = "Admin123!"
  user.first_name = "System"
  user.last_name = "Administrator"

  user.address = "123 Main St"

  user.city = "Winnipeg"

  user.postal_code = "R3C1A1"

  user.province = Province.find_by!(
    code: "MB"
  )

  user.admin = true
end
