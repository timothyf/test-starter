5.times do
  User.seed(:email) do |user|
    user.email = Faker::Internet.unique.email(domain: "example.com")
    user.password = "Password123!"
    user.password_confirmation = "Password123!"
  end
end
