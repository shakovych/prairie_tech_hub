
gpu = Category.find_by!(name: "Graphics Cards")
100.times do |i|
  Product.create!(
    category: gpu,
    name: "RTX Product #{i}",
    description: "Powerful gaming graphics card with high performance rendering capabilities for modern games.",
    price: rand(200..2000),
    stock_quantity: rand(5..50),
    active: true,
    featured: i < 10
  )
end

gaming_pcs = Category.find_by!(name: "Gaming PCs")
10.times do |i|
  Product.create!(
    category: gaming_pcs,
    name: "Gaming PC #{i}",
    description: "Gaming desktop system built for smooth high-FPS gaming and everyday multitasking.",
    price: rand(900..3500),
    stock_quantity: rand(3..25),
    active: true,
    featured: i < 3
  )
end

processors = Category.find_by!(name: "Processors")
10.times do |i|
  Product.create!(
    category: processors,
    name: "Processor #{i}",
    description: "AMD and Intel desktop CPU with reliable multi-core speed for gaming and work.",
    price: rand(150..900),
    stock_quantity: rand(10..60),
    active: true,
    featured: i < 3
  )
end

monitors = Category.find_by!(name: "Monitors")
10.times do |i|
  Product.create!(
    category: monitors,
    name: "Monitor #{i}",
    description: "Gaming and office monitor with crisp visuals and responsive refresh rates.",
    price: rand(180..1200),
    stock_quantity: rand(5..40),
    active: true,
    featured: i < 3
  )
end

storage = Category.find_by!(name: "Storage")
10.times do |i|
  Product.create!(
    category: storage,
    name: "Storage Drive #{i}",
    description: "SSD and HDD storage drive for fast boot times, game libraries, and backups.",
    price: rand(60..600),
    stock_quantity: rand(10..80),
    active: true,
    featured: i < 3
  )
end

motherboards = Category.find_by!(name: "Motherboards")
10.times do |i|
  Product.create!(
    category: motherboards,
    name: "Motherboard #{i}",
    description: "ATX, Micro-ATX, and Mini-ITX motherboard with solid power delivery and connectivity.",
    price: rand(120..700),
    stock_quantity: rand(5..40),
    active: true,
    featured: i < 2
  )
end

memory_ram = Category.find_by!(name: "Memory (RAM)")
10.times do |i|
  Product.create!(
    category: memory_ram,
    name: "Memory Kit #{i}",
    description: "DDR4 and DDR5 desktop memory kit for fast system responsiveness and multitasking.",
    price: rand(50..450),
    stock_quantity: rand(10..70),
    active: true,
    featured: i < 2
  )
end

power_supplies = Category.find_by!(name: "Power Supplies")
10.times do |i|
  Product.create!(
    category: power_supplies,
    name: "Power Supply #{i}",
    description: "Modular and non-modular ATX power supply with dependable efficiency ratings.",
    price: rand(70..350),
    stock_quantity: rand(8..50),
    active: true,
    featured: i < 2
  )
end

pc_cases = Category.find_by!(name: "PC Cases")
10.times do |i|
  Product.create!(
    category: pc_cases,
    name: "PC Case #{i}",
    description: "Mid-tower, full-tower, and compact enclosure designed for airflow and clean cable management.",
    price: rand(60..300),
    stock_quantity: rand(5..40),
    active: true,
    featured: i < 2
  )
end

cooling_fans = Category.find_by!(name: "Cooling & Fans")
10.times do |i|
  Product.create!(
    category: cooling_fans,
    name: "Cooling Solution #{i}",
    description: "AIO liquid cooler, air cooler, and case fan setup for balanced thermals and quiet operation.",
    price: rand(25..250),
    stock_quantity: rand(10..80),
    active: true,
    featured: i < 2
  )
end

keyboards = Category.find_by!(name: "Keyboards")
10.times do |i|
  Product.create!(
    category: keyboards,
    name: "Keyboard #{i}",
    description: "Mechanical, wireless, and gaming keyboard built for tactile feedback and durability.",
    price: rand(40..280),
    stock_quantity: rand(10..60),
    active: true,
    featured: i < 2
  )
end

mice_mousepads = Category.find_by!(name: "Mice & Mousepads")
10.times do |i|
  Product.create!(
    category: mice_mousepads,
    name: "Mouse & Pad Bundle #{i}",
    description: "Wired and wireless gaming mouse and desk mat gear for smooth, accurate tracking.",
    price: rand(20..180),
    stock_quantity: rand(10..80),
    active: true,
    featured: i < 2
  )
end

headsets_audio = Category.find_by!(name: "Headsets & Audio")
10.times do |i|
  Product.create!(
    category: headsets_audio,
    name: "Audio Gear #{i}",
    description: "Gaming headset, studio headphones, and microphone for clear voice and sound.",
    price: rand(35..320),
    stock_quantity: rand(8..50),
    active: true,
    featured: i < 2
  )
end

laptops = Category.find_by!(name: "Laptops")
10.times do |i|
  Product.create!(
    category: laptops,
    name: "Laptop #{i}",
    description: "Gaming, creator, and everyday notebook for portable performance.",
    price: rand(600..3000),
    stock_quantity: rand(3..30),
    active: true,
    featured: i < 3
  )
end

networking = Category.find_by!(name: "Networking")
10.times do |i|
  Product.create!(
    category: networking,
    name: "Network Device #{i}",
    description: "Wi-Fi router, mesh system, and network adapter for steady, high-speed connections.",
    price: rand(30..500),
    stock_quantity: rand(8..50),
    active: true,
    featured: i < 2
  )
end

cables_adapters = Category.find_by!(name: "Cables & Adapters")
10.times do |i|
  Product.create!(
    category: cables_adapters,
    name: "Cable & Adapter #{i}",
    description: "DisplayPort, HDMI, USB-C, and power cable for reliable everyday connections.",
    price: rand(10..80),
    stock_quantity: rand(20..100),
    active: true,
    featured: false
  )
end
