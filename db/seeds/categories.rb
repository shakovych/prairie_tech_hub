Category.destroy_all

Category.create!(
[
  {
    name: "Gaming PCs",
    description: "Gaming desktop systems."
  },

  {
    name: "Graphics Cards",
    description: "NVIDIA and AMD GPUs."
  },

  {
    name: "Processors",
    description: "AMD and Intel CPUs."
  },

  {
    name: "Monitors",
    description: "Gaming and office monitors."
  },

  {
    name: "Storage",
    description: "SSDs and HDDs."
  },

  {
        name: "Motherboards",
        description: "ATX, Micro-ATX, and Mini-ITX boards."
      },
      {
        name: "Memory (RAM)",
        description: "DDR4 and DDR5 desktop memory kits."
      },
      {
        name: "Power Supplies",
        description: "Modular and non-modular ATX power supplies."
      },
      {
        name: "PC Cases",
        description: "Mid-tower, full-tower, and compact enclosures."
      },
      {
        name: "Cooling & Fans",
        description: "AIO liquid coolers, air coolers, and case fans."
      },
      {
        name: "Keyboards",
        description: "Mechanical, wireless, and gaming keyboards."
      },
      {
        name: "Mice & Mousepads",
        description: "Wired and wireless gaming mice and desk mats."
      },
      {
        name: "Headsets & Audio",
        description: "Gaming headsets, studio headphones, and microphones."
      },
      {
        name: "Laptops",
        description: "Gaming, creator, and everyday notebooks."
      },
      {
        name: "Networking",
        description: "Wi-Fi routers, mesh systems, and network adapters."
      },
      {
        name: "Cables & Adapters",
        description: "DisplayPort, HDMI, USB-C, and power cables."
      }
]
)