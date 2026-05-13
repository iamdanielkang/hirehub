admin = User.find_or_initialize_by(email: "admin@hirehub.com")
admin.assign_attributes(
  password: "password123",
  password_confirmation: "password123",
  first_name: "Demo",
  last_name: "Admin",
  role: :super_admin
)
admin.save!

store_owner_accounts = {
  "morning-brew-cafe" => { email: "morning@hirehub.com", first_name: "Olivia", last_name: "Brew" },
  "urban-threads" => { email: "urban@hirehub.com", first_name: "Uma", last_name: "Threads" },
  "flip-burger" => { email: "flip@hirehub.com", first_name: "Finn", last_name: "Burger" },
  "harbour-homewares" => { email: "harbour@hirehub.com", first_name: "Harper", last_name: "Homewares" },
  "green-lane-grocer" => { email: "greenlane@hirehub.com", first_name: "Grace", last_name: "Grocer" },
  "night-owl-ramen" => { email: "nightowl@hirehub.com", first_name: "Noah", last_name: "Ramen" }
}

store_owners = store_owner_accounts.values.map do |attributes|
  user = User.find_or_initialize_by(email: attributes[:email])
  user.assign_attributes(
    password: "password123",
    password_confirmation: "password123",
    first_name: attributes[:first_name],
    last_name: attributes[:last_name],
    role: :store_owner
  )
  user.save!
  user
end.index_by(&:email)

stores = [
  {
    slug: "morning-brew-cafe",
    name: "Morning Brew Café",
    category: :hospitality,
    description: "Busy inner-city café looking for baristas and front-of-house team members.",
    address: "42 George St",
    suburb: "Sydney",
    state: "NSW",
    postcode: "2000",
    subscription_status: :active,
    owner_email: "morning@hirehub.com"
  },
  {
    slug: "urban-threads",
    name: "Urban Threads",
    category: :retail,
    description: "Fashion boutique in Newtown seeking friendly retail assistants for weekend trade.",
    address: "88 King St",
    suburb: "Newtown",
    state: "NSW",
    postcode: "2042",
    subscription_status: :active,
    owner_email: "urban@hirehub.com"
  },
  {
    slug: "flip-burger",
    name: "Flip Burger",
    category: :hospitality,
    description: "Fast-casual burger joint hiring cooks and counter staff for lunch and late shifts.",
    address: "15 Oxford St",
    suburb: "Surry Hills",
    state: "NSW",
    postcode: "2010",
    subscription_status: :active,
    owner_email: "flip@hirehub.com"
  },
  {
    slug: "harbour-homewares",
    name: "Harbour Homewares",
    category: :retail,
    description: "Premium homewares store seeking consultative sales assistants with strong product presentation skills.",
    address: "6 Bay St",
    suburb: "Double Bay",
    state: "NSW",
    postcode: "2028",
    subscription_status: :trial,
    owner_email: "harbour@hirehub.com"
  },
  {
    slug: "green-lane-grocer",
    name: "Green Lane Grocer",
    category: :retail,
    description: "Neighbourhood grocer looking for reliable team members for stock, register and customer service shifts.",
    address: "120 Illawarra Rd",
    suburb: "Marrickville",
    state: "NSW",
    postcode: "2204",
    subscription_status: :active,
    owner_email: "greenlane@hirehub.com"
  },
  {
    slug: "night-owl-ramen",
    name: "Night Owl Ramen",
    category: :hospitality,
    description: "Late-night ramen bar seeking floor staff and kitchen hands comfortable with fast-paced service.",
    address: "31 Dixon St",
    suburb: "Haymarket",
    state: "NSW",
    postcode: "2000",
    subscription_status: :active,
    owner_email: "nightowl@hirehub.com"
  }
].index_by { |store| store[:slug] }

stores.each_value do |attributes|
  owner_email = attributes.delete(:owner_email)
  assigned_owner = store_owners.fetch(owner_email)
  store = Store.find_or_initialize_by(slug: attributes[:slug])
  store.assign_attributes(attributes.merge(user: assigned_owner))
  store.save!
end

applicants = [
  {
    email: "taylor.morgan@example.com",
    first_name: "Taylor",
    last_name: "Morgan",
    phone: "0410 555 014",
    availability: :flexible,
    experience_summary: "Loom-ready demo applicant: 18 months in busy café service, confident greeting customers, taking orders, clearing tables, and helping the barista team during rushes. Available mornings and weekends."
  },
  {
    email: "alex@example.com",
    first_name: "Alex",
    last_name: "Johnson",
    phone: "0412 345 678",
    availability: :casual,
    experience_summary: "2 years barista experience at a high-volume café. Comfortable with espresso machines, dialling in, and latte art."
  },
  {
    email: "mia.chen@example.com",
    first_name: "Mia",
    last_name: "Chen",
    phone: "0421 778 903",
    availability: :part_time,
    experience_summary: "Retail assistant with strong visual merchandising instincts. Looking for 2-3 shifts around university."
  },
  {
    email: "samira.khan@example.com",
    first_name: "Samira",
    last_name: "Khan",
    phone: "0433 112 440",
    availability: :flexible,
    experience_summary: "Hospitality all-rounder: till, table service, prep and close. Available weekdays and some late nights."
  },
  {
    email: "jordan.lee@example.com",
    first_name: "Jordan",
    last_name: "Lee",
    phone: "0408 902 615",
    availability: :full_time,
    experience_summary: "Former assistant store manager with rostering, cash-up and customer escalation experience. Ready for full-time retail work."
  },
  {
    email: "priya.patel@example.com",
    first_name: "Priya",
    last_name: "Patel",
    phone: "0455 667 128",
    availability: :casual,
    experience_summary: "First retail role but brings strong communication skills from volunteering at community events. Great weekend availability."
  },
  {
    email: "tom.nguyen@example.com",
    first_name: "Tom",
    last_name: "Nguyen",
    phone: "0419 333 482",
    availability: :part_time,
    experience_summary: "Kitchen hand and line cook experience across burgers and quick-service food. Prefers evenings and weekends."
  },
  {
    email: "elena.martin@example.com",
    first_name: "Elena",
    last_name: "Martin",
    phone: "0447 210 009",
    availability: :flexible,
    experience_summary: "Experienced server with wine bar and casual dining background. Confident greeting customers and handling busy sections."
  },
  {
    email: "noah.wilson@example.com",
    first_name: "Noah",
    last_name: "Wilson",
    phone: "0466 801 734",
    availability: :casual,
    experience_summary: "Reliable local candidate interested in grocery and stock work. Has forklift exposure but no licence yet."
  }
].index_by { |applicant| applicant[:email] }

applicants.each_value do |attributes|
  applicant = Applicant.find_or_initialize_by(email: attributes[:email])
  applicant.assign_attributes(attributes)
  applicant.save!
end

applications = [
  {
    applicant_email: "taylor.morgan@example.com",
    store_slug: "morning-brew-cafe",
    status: :received,
    notes: "Strong Loom demo candidate. Mention video intro during recording, then shortlist live to show the owner workflow.",
    created_at: 5.minutes.ago
  },
  {
    applicant_email: "alex@example.com",
    store_slug: "morning-brew-cafe",
    status: :shortlisted,
    reviewed_at: 1.day.ago,
    notes: "Strong café match. Mentioned latte art and high-volume rush experience. Ask about weekend availability."
  },
  {
    applicant_email: "alex@example.com",
    store_slug: "flip-burger",
    status: :received,
    notes: "Open to counter shifts, but café role is the stronger fit."
  },
  {
    applicant_email: "mia.chen@example.com",
    store_slug: "urban-threads",
    status: :reviewed,
    reviewed_at: 2.days.ago,
    notes: "Good fashion retail energy. Can cover Thursday nights and Sundays."
  },
  {
    applicant_email: "mia.chen@example.com",
    store_slug: "harbour-homewares",
    status: :received,
    notes: "Potential fit for consultative selling once trained on product range."
  },
  {
    applicant_email: "samira.khan@example.com",
    store_slug: "night-owl-ramen",
    status: :shortlisted,
    reviewed_at: 3.hours.ago,
    notes: "Late-night availability is excellent. Prior table service and closing experience."
  },
  {
    applicant_email: "samira.khan@example.com",
    store_slug: "morning-brew-cafe",
    status: :received,
    notes: "Could suit front-of-house if café needs floor coverage."
  },
  {
    applicant_email: "jordan.lee@example.com",
    store_slug: "harbour-homewares",
    status: :shortlisted,
    reviewed_at: 5.hours.ago,
    notes: "Most senior applicant in the demo set. Strong candidate for key-holder responsibilities."
  },
  {
    applicant_email: "jordan.lee@example.com",
    store_slug: "urban-threads",
    status: :reviewed,
    reviewed_at: 1.day.ago,
    notes: "Great retail background, but may be looking for more hours than this store can offer."
  },
  {
    applicant_email: "priya.patel@example.com",
    store_slug: "urban-threads",
    status: :received,
    notes: "Entry-level candidate with strong weekend availability. Worth a quick screen."
  },
  {
    applicant_email: "tom.nguyen@example.com",
    store_slug: "flip-burger",
    status: :shortlisted,
    reviewed_at: 4.hours.ago,
    notes: "Direct kitchen match. Comfortable with fast-service food and evening shifts."
  },
  {
    applicant_email: "tom.nguyen@example.com",
    store_slug: "night-owl-ramen",
    status: :reviewed,
    reviewed_at: 6.hours.ago,
    notes: "Relevant kitchen experience, but ramen service will need training."
  },
  {
    applicant_email: "elena.martin@example.com",
    store_slug: "night-owl-ramen",
    status: :received,
    notes: "Strong floor experience. Check comfort with very late finishes."
  },
  {
    applicant_email: "elena.martin@example.com",
    store_slug: "morning-brew-cafe",
    status: :rejected,
    reviewed_at: 2.days.ago,
    notes: "Good service background, but limited daytime availability for the café roster."
  },
  {
    applicant_email: "noah.wilson@example.com",
    store_slug: "green-lane-grocer",
    status: :reviewed,
    reviewed_at: 1.day.ago,
    notes: "Reliable local candidate. Good match for stock shifts and weekend register support."
  },
  {
    applicant_email: "priya.patel@example.com",
    store_slug: "green-lane-grocer",
    status: :received,
    notes: "Could be trained across register and customer service."
  }
]

applications.each do |attributes|
  applicant = Applicant.find_by!(email: attributes[:applicant_email])
  store = Store.find_by!(slug: attributes[:store_slug])

  application = JobApplication.find_or_initialize_by(applicant: applicant, store: store)
  application.assign_attributes(
    status: attributes[:status],
    source_slug: store.slug,
    reviewed_at: attributes[:reviewed_at],
    notes: attributes[:notes]
  )
  application.created_at = attributes[:created_at] if attributes[:created_at].present?
  application.save!
end

loom_application = JobApplication.joins(:applicant, :store).find_by!(applicants: { email: "taylor.morgan@example.com" }, stores: { slug: "morning-brew-cafe" })
loom_application.update_columns(created_at: Time.current, updated_at: Time.current)

puts "Seeded: #{User.count} users, #{Store.count} stores, #{Applicant.count} applicants, #{JobApplication.count} applications"
puts "Demo store owner logins:"
Store.includes(:user).order(:name).each do |store|
  puts "- #{store.name}: #{store.user.email} / password123"
end
puts "Demo super admin login: admin@hirehub.com / password123"
