-- Sample data for development and testing

-- Insert sample users
INSERT INTO users (firebase_uid, email, name, role, department, phone) VALUES
('admin123', 'admin@college.edu', 'Admin User', 'ADMIN', 'Administration', '+1234567890'),
('organizer123', 'organizer@college.edu', 'Event Organizer', 'EVENT_ORGANIZER', 'Computer Science', '+1234567891'),
('student123', 'student1@college.edu', 'John Doe', 'STUDENT', 'Computer Science', '+1234567892'),
('student456', 'student2@college.edu', 'Jane Smith', 'STUDENT', 'Electrical Engineering', '+1234567893'),
('student789', 'student3@college.edu', 'Mike Johnson', 'STUDENT', 'Mechanical Engineering', '+1234567894');

-- Insert sample events
INSERT INTO events (
    title, 
    slug, 
    description, 
    short_description, 
    category, 
    tags, 
    images,
    venue, 
    timing, 
    registration, 
    organizer, 
    status,
    created_by
) VALUES 
(
    'Tech Conference 2024',
    'tech-conference-2024',
    '<h1>Annual Tech Conference</h1><p>Join us for the biggest tech event of the year featuring industry leaders, workshops, and networking opportunities.</p><h2>Highlights:</h2><ul><li>Keynote speeches from tech giants</li><li>Hands-on workshops</li><li>Networking sessions</li><li>Career fair</li></ul>',
    'Annual tech conference with industry leaders, workshops, and networking opportunities.',
    'Technical',
    ARRAY['technology', 'conference', 'networking', 'career'],
    '{"thumbnail": "https://example.com/tech-conf-thumb.jpg", "banner": "https://example.com/tech-conf-banner.jpg", "gallery": ["https://example.com/gallery1.jpg", "https://example.com/gallery2.jpg"]}',
    '{"name": "Main Auditorium", "address": "College Campus, Building A", "mapLink": "https://maps.google.com", "capacity": 500}',
    '{"startDate": "2024-12-15T09:00:00Z", "endDate": "2024-12-15T17:00:00Z", "timezone": "America/New_York", "isRecurring": false}',
    '{"required": true, "maxAttendees": 500, "currentCount": 45, "waitlistEnabled": true, "deadline": "2024-12-10T23:59:59Z", "fee": 0}',
    '{"name": "Tech Department", "email": "tech@college.edu", "phone": "+1234567890", "department": "Computer Science"}',
    'published',
    (SELECT id FROM users WHERE email = 'organizer@college.edu')
),
(
    'Cultural Fest 2024',
    'cultural-fest-2024',
    '<h1>Annual Cultural Festival</h1><p>Celebrate diversity and creativity at our annual cultural fest featuring music, dance, drama, and art exhibitions.</p><h2>Events Include:</h2><ul><li>Live music performances</li><li>Dance competitions</li><li>Drama performances</li><li>Art exhibitions</li><li>Food stalls</li></ul>',
    'Annual cultural festival celebrating diversity with music, dance, drama, and art.',
    'Cultural',
    ARRAY['culture', 'music', 'dance', 'art', 'festival'],
    '{"thumbnail": "https://example.com/cultural-thumb.jpg", "banner": "https://example.com/cultural-banner.jpg", "gallery": []}',
    '{"name": "College Grounds", "address": "Main Campus Ground", "mapLink": "https://maps.google.com", "capacity": 1000}',
    '{"startDate": "2024-11-20T10:00:00Z", "endDate": "2024-11-22T22:00:00Z", "timezone": "America/New_York", "isRecurring": false}',
    '{"required": false, "maxAttendees": 1000, "currentCount": 234, "waitlistEnabled": false, "fee": 10}',
    '{"name": "Cultural Committee", "email": "culture@college.edu", "phone": "+1234567891"}',
    'published',
    (SELECT id FROM users WHERE email = 'organizer@college.edu')
),
(
    'AI Workshop Series',
    'ai-workshop-series',
    '<h1>Artificial Intelligence Workshop Series</h1><p>A comprehensive workshop series covering machine learning, deep learning, and AI applications.</p><h2>Topics Covered:</h2><ul><li>Introduction to Machine Learning</li><li>Neural Networks and Deep Learning</li><li>Natural Language Processing</li><li>Computer Vision</li><li>AI Ethics and Applications</li></ul>',
    'Comprehensive AI workshop series covering ML, DL, and AI applications.',
    'Workshop',
    ARRAY['AI', 'machine-learning', 'deep-learning', 'workshop', 'hands-on'],
    '{"thumbnail": "https://example.com/ai-thumb.jpg", "banner": "https://example.com/ai-banner.jpg", "gallery": []}',
    '{"name": "Lab Complex - Room 301", "address": "Computer Science Building", "mapLink": "https://maps.google.com", "capacity": 50}',
    '{"startDate": "2024-12-01T14:00:00Z", "endDate": "2024-12-05T17:00:00Z", "timezone": "America/New_York", "isRecurring": true, "recurringPattern": {"frequency": "daily", "interval": 1}}',
    '{"required": true, "maxAttendees": 50, "currentCount": 23, "waitlistEnabled": true, "deadline": "2024-11-25T23:59:59Z", "fee": 25, "earlyBirdDiscount": {"amount": 5, "deadline": "2024-11-20T23:59:59Z", "type": "fixed"}}',
    '{"name": "Dr. Sarah Wilson", "email": "swilson@college.edu", "phone": "+1234567892", "department": "Computer Science"}',
    'published',
    (SELECT id FROM users WHERE email = 'organizer@college.edu')
),
(
    'Sports Championship',
    'sports-championship-2024',
    '<h1>Annual Inter-College Sports Championship</h1><p>Compete in various sports and represent your college in this prestigious championship.</p><h2>Sports Events:</h2><ul><li>Basketball</li><li>Soccer</li><li>Tennis</li><li>Swimming</li><li>Track and Field</li></ul>',
    'Annual inter-college sports championship with multiple sporting events.',
    'Sports',
    ARRAY['sports', 'championship', 'competition', 'inter-college'],
    '{"thumbnail": "https://example.com/sports-thumb.jpg", "banner": "https://example.com/sports-banner.jpg", "gallery": []}',
    '{"name": "Sports Complex", "address": "College Sports Facility", "mapLink": "https://maps.google.com", "capacity": 2000}',
    '{"startDate": "2024-11-15T08:00:00Z", "endDate": "2024-11-17T18:00:00Z", "timezone": "America/New_York", "isRecurring": false}',
    '{"required": true, "maxAttendees": 200, "currentCount": 89, "waitlistEnabled": true, "deadline": "2024-11-10T23:59:59Z", "fee": 15}',
    '{"name": "Sports Department", "email": "sports@college.edu", "phone": "+1234567893"}',
    'published',
    (SELECT id FROM users WHERE email = 'organizer@college.edu')
),
(
    'Career Development Seminar',
    'career-development-seminar',
    '<h1>Career Development and Industry Insights</h1><p>Learn about career opportunities, industry trends, and professional development from industry experts.</p>',
    'Career development seminar with industry experts and networking opportunities.',
    'Seminar',
    ARRAY['career', 'professional-development', 'industry', 'networking'],
    '{"thumbnail": null, "banner": null, "gallery": []}',
    '{"name": "Conference Hall", "address": "Administration Building", "mapLink": "https://maps.google.com", "capacity": 200}',
    '{"startDate": "2024-12-08T13:00:00Z", "endDate": "2024-12-08T16:00:00Z", "timezone": "America/New_York", "isRecurring": false}',
    '{"required": true, "maxAttendees": 200, "currentCount": 12, "waitlistEnabled": false, "fee": 0}',
    '{"name": "Career Services", "email": "careers@college.edu", "phone": "+1234567894"}',
    'draft',
    (SELECT id FROM users WHERE email = 'admin@college.edu')
);

-- Insert sample registrations
INSERT INTO registrations (user_id, event_id, status, group_size, registered_at) VALUES
(
    (SELECT id FROM users WHERE email = 'student1@college.edu'),
    (SELECT id FROM events WHERE slug = 'tech-conference-2024'),
    'registered',
    1,
    NOW() - INTERVAL '5 days'
),
(
    (SELECT id FROM users WHERE email = 'student2@college.edu'),
    (SELECT id FROM events WHERE slug = 'tech-conference-2024'),
    'registered',
    1,
    NOW() - INTERVAL '3 days'
),
(
    (SELECT id FROM users WHERE email = 'student3@college.edu'),
    (SELECT id FROM events WHERE slug = 'cultural-fest-2024'),
    'registered',
    2,
    NOW() - INTERVAL '7 days'
),
(
    (SELECT id FROM users WHERE email = 'student1@college.edu'),
    (SELECT id FROM events WHERE slug = 'ai-workshop-series'),
    'waitlisted',
    1,
    NOW() - INTERVAL '2 days'
);

-- Update event registration counts based on actual registrations
UPDATE events SET 
    registration = jsonb_set(
        registration,
        '{currentCount}',
        (
            SELECT COALESCE(SUM(group_size), 0)::text::jsonb
            FROM registrations 
            WHERE event_id = events.id 
            AND status IN ('registered', 'confirmed', 'attended')
        )
    )
WHERE id IN (
    SELECT DISTINCT event_id FROM registrations
);