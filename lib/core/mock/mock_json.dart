const mockEventsJson = [
  {
    "id": "e_1",
    "title": "Sunrise Yoga Flow",
    "category": "Yoga",
    "dateTimeIso": "2026-04-03T07:30:00Z",
    "location": "Zen Park Studio",
    "trainerId": "t_1",
    "imageUrl": "https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=1200&auto=format&fit=crop",
    "description": "Start your day grounded with breath-led vinyasa and gentle mobility.",
    "durationMinutes": 60
  },
  {
    "id": "e_2",
    "title": "Sound Bath & Meditation",
    "category": "Meditation",
    "dateTimeIso": "2026-04-04T18:00:00Z",
    "location": "Lavender Room",
    "trainerId": "t_2",
    "imageUrl": "https://images.unsplash.com/photo-1506126613408-eca07ce68773?w=1200&auto=format&fit=crop",
    "description": "A calming sound journey with guided meditation and restorative rest.",
    "durationMinutes": 75
  },
  {
    "id": "e_3",
    "title": "Strength + Mobility Lab",
    "category": "Fitness",
    "dateTimeIso": "2026-04-06T16:00:00Z",
    "location": "Studio 2",
    "trainerId": "t_3",
    "imageUrl": "https://images.unsplash.com/photo-1517836357463-d25dfeac3438?w=1200&auto=format&fit=crop",
    "description": "Build strength safely while improving range of motion and posture.",
    "durationMinutes": 50
  }
];

const mockTrainersJson = [
  {
    "id": "t_1",
    "name": "Mina Park",
    "bio": "Yoga teacher focused on mindful flow and stress relief.",
    "rating": 4.8,
    "avatarUrl": "https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=800&auto=format&fit=crop",
    "specialties": ["Vinyasa", "Mobility", "Breathwork"]
  },
  {
    "id": "t_2",
    "name": "Noah Reed",
    "bio": "Meditation guide and sound healer. Calm nervous system, one session at a time.",
    "rating": 4.7,
    "avatarUrl": "https://images.unsplash.com/photo-1524504388940-b1c1722653e1?w=800&auto=format&fit=crop",
    "specialties": ["Meditation", "Sound Bath", "Restorative"]
  },
  {
    "id": "t_3",
    "name": "Aisha Khan",
    "bio": "Strength coach blending mobility, stability, and sustainable training.",
    "rating": 4.9,
    "avatarUrl": "https://images.unsplash.com/photo-1550525811-e5869dd03032?w=800&auto=format&fit=crop",
    "specialties": ["Strength", "Mobility", "Core"]
  }
];

const mockChallengesJson = [
  {
    "id": "c_1",
    "title": "7-Day Hydration Reset",
    "description": "Build a simple water habit with daily check-ins.",
    "days": 7,
    "joined": false,
    "progress": 0.0
  },
  {
    "id": "c_2",
    "title": "14-Day Morning Walk",
    "description": "Walk 15 minutes each morning to energize your day.",
    "days": 14,
    "joined": true,
    "progress": 0.35
  }
];

