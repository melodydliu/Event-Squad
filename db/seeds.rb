puts "Seeding database..."

# Businesses
alice = User.find_or_create_by!(email_address: "alice@example.com") do |u|
  u.password = "password"
  u.first_name = "Alice"
  u.last_name = "Johnson"
  u.role = "business"
  u.bio = "Event planning company based in Austin. We produce weddings, corporate events, and social gatherings throughout Texas."
  u.city = "Austin"
  u.state = "TX"
  u.phone = "512-555-0101"
  u.email_verified_at = Time.current
end

# Freelancers
bob = User.find_or_create_by!(email_address: "bob@example.com") do |u|
  u.password = "password"
  u.first_name = "Bob"
  u.last_name = "Smith"
  u.role = "freelancer"
  u.bio = "Reliable event staff with 5 years of experience in catering, bar service, and event setup. Available weekends and evenings."
  u.city = "Austin"
  u.state = "TX"
  u.phone = "512-555-0102"
  u.email_verified_at = Time.current
  u.accepted_payments = %w[venmo zelle]
  u.years_experience = 5
end

carol = User.find_or_create_by!(email_address: "carol@example.com") do |u|
  u.password = "password"
  u.first_name = "Carol"
  u.last_name = "Davis"
  u.role = "both"
  u.bio = "Freelance floral designer and event coordinator. I take on freelance gigs and also post jobs when my studio needs extra hands."
  u.city = "Dallas"
  u.state = "TX"
  u.email_verified_at = Time.current
  u.accepted_payments = %w[cashapp paypal]
  u.years_experience = 8
end

# Jobs
job1 = Job.find_or_create_by!(title: "Wedding Catering Staff — Summer Ceremony") do |j|
  j.user = alice
  j.description = "We need 4 experienced catering staff for a 200-person wedding reception at a downtown Austin venue. Duties include tableside service, food running, clearing and resetting tables, and assisting the catering manager. Professional demeanor required. All-black attire."
  j.job_types = %w[catering_food_service]
  j.location = "The Driskill Hotel, 604 Brazos St"
  j.city = "Austin"
  j.state = "TX"
  j.zip_code = "78701"
  j.event_date = 3.weeks.from_now
  j.start_time = Time.parse("4:00 PM")
  j.end_time = Time.parse("11:00 PM")
  j.pay_rate = 25.00
  j.pay_type = "hourly"
  j.hours_estimate = 7.0
  j.workers_needed = 4
  j.dress_code = "All black — dress pants or skirt, button-down, closed-toe shoes"
  j.experience_level_required = "intermediate"
  j.status = "open"
  j.paid_at = Time.current
  j.published_at = Time.current
end

job2 = Job.find_or_create_by!(title: "Bartenders Needed — Corporate Holiday Party") do |j|
  j.user = alice
  j.description = "Looking for 2 skilled bartenders for a 400-person corporate holiday event. Full bar service including cocktails, wine, and beer. TABC certification preferred. Tips included. Load-in at 5pm, service from 7–10pm, breakdown ends at 11pm."
  j.job_types = %w[bar_beverage]
  j.location = "Austin Convention Center, Hall C"
  j.city = "Austin"
  j.state = "TX"
  j.zip_code = "78701"
  j.event_date = 5.weeks.from_now
  j.start_time = Time.parse("5:00 PM")
  j.end_time = Time.parse("11:00 PM")
  j.pay_rate = 35.00
  j.pay_type = "hourly"
  j.hours_estimate = 6.0
  j.workers_needed = 2
  j.experience_level_required = "experienced"
  j.status = "open"
  j.paid_at = Time.current
  j.published_at = Time.current
end

job3 = Job.find_or_create_by!(title: "Event Setup Crew — Outdoor Wedding") do |j|
  j.user = carol
  j.description = "Need 3 people to help set up a 150-person outdoor wedding ceremony and reception. Work includes: unloading trucks, placing chairs and tables, setting up lighting rigs, and arranging décor. Must be comfortable with light lifting (up to 40 lbs). Early morning start."
  j.job_types = %w[setup_breakdown floral_decor]
  j.location = "Barton Creek Resort & Spa"
  j.city = "Austin"
  j.state = "TX"
  j.zip_code = "78735"
  j.event_date = 2.weeks.from_now
  j.start_time = Time.parse("7:00 AM")
  j.end_time = Time.parse("1:00 PM")
  j.pay_rate = 22.00
  j.pay_type = "hourly"
  j.hours_estimate = 6.0
  j.workers_needed = 3
  j.status = "open"
  j.paid_at = Time.current
  j.published_at = Time.current
end

job4 = Job.find_or_create_by!(title: "Day-of Coordinator Assistant — Intimate Wedding") do |j|
  j.user = alice
  j.description = "Seeking an organized, calm assistant coordinator for a 50-guest wedding. You will shadow the lead coordinator, manage vendor check-ins, assist the wedding party with logistics, and handle any day-of surprises. Experience in events or hospitality preferred."
  j.job_types = %w[event_coordination hospitality_staffing]
  j.location = "Private Residence, Westlake Hills"
  j.city = "Austin"
  j.state = "TX"
  j.zip_code = "78746"
  j.event_date = 1.month.from_now
  j.start_time = Time.parse("10:00 AM")
  j.end_time = Time.parse("8:00 PM")
  j.pay_rate = 200.00
  j.pay_type = "flat_rate"
  j.workers_needed = 1
  j.dress_code = "Business casual, solid neutral colors"
  j.experience_level_required = "beginner"
  j.status = "open"
  j.paid_at = Time.current
  j.published_at = Time.current
end

job5 = Job.find_or_create_by!(title: "Post-Event Breakdown — Gala Teardown") do |j|
  j.user = carol
  j.description = "Quick teardown job after a Saturday gala. Remove centerpieces, pack linens, fold and stack chairs and tables, load rental truck. Work starts immediately after the event ends at 10pm. Should take 2–3 hours. Cash tips from client."
  j.job_types = %w[setup_breakdown]
  j.location = "Lakeway Resort & Spa"
  j.city = "Lakeway"
  j.state = "TX"
  j.zip_code = "78734"
  j.event_date = 10.days.from_now
  j.start_time = Time.parse("10:00 PM")
  j.pay_rate = 20.00
  j.pay_type = "hourly"
  j.hours_estimate = 3.0
  j.workers_needed = 3
  j.status = "open"
  j.paid_at = Time.current
  j.published_at = Time.current
end

# Applications
JobApplication.find_or_create_by!(job: job1, user: bob) do |a|
  a.message = "I have 5 years of catering experience at weddings and corporate events. Professional, fast, and know my way around fine dining service."
  a.applied_at = Time.current
end

JobApplication.find_or_create_by!(job: job1, user: carol) do |a|
  a.message = "Happy to help — I've worked dozens of catering events and can step into any role needed."
  a.applied_at = Time.current
end

JobApplication.find_or_create_by!(job: job3, user: bob) do |a|
  a.message = "Strong and reliable, happy to do the early morning shift. I've done many setups for outdoor events."
  a.applied_at = Time.current
end

puts "Seeded #{User.count} users, #{Job.count} jobs, #{JobApplication.count} applications."
