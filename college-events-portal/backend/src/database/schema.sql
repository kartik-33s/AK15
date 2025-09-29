-- Enable required extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Create user roles enum
CREATE TYPE user_role AS ENUM ('SUPER_ADMIN', 'ADMIN', 'EVENT_ORGANIZER', 'STUDENT', 'GUEST');

-- Create event category enum
CREATE TYPE event_category AS ENUM ('Technical', 'Cultural', 'Sports', 'Workshop', 'Seminar', 'Other');

-- Create event status enum
CREATE TYPE event_status AS ENUM ('draft', 'published', 'cancelled', 'completed');

-- Create registration status enum
CREATE TYPE registration_status AS ENUM ('registered', 'waitlisted', 'confirmed', 'cancelled', 'attended');

-- Users table
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    firebase_uid VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    role user_role DEFAULT 'STUDENT',
    department VARCHAR(255),
    phone VARCHAR(20),
    avatar TEXT,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Events table
CREATE TABLE events (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    title VARCHAR(255) NOT NULL,
    slug VARCHAR(255) UNIQUE NOT NULL,
    description TEXT,
    short_description VARCHAR(500),
    category event_category NOT NULL,
    tags TEXT[] DEFAULT '{}',
    images JSONB DEFAULT '{"thumbnail": null, "banner": null, "gallery": []}',
    venue JSONB NOT NULL DEFAULT '{"name": "", "address": "", "capacity": 0}',
    timing JSONB NOT NULL DEFAULT '{"startDate": "", "endDate": "", "timezone": "UTC"}',
    registration JSONB DEFAULT '{"required": true, "maxAttendees": null, "currentCount": 0, "waitlistEnabled": false, "fee": 0}',
    organizer JSONB NOT NULL DEFAULT '{"name": "", "email": ""}',
    status event_status DEFAULT 'draft',
    views INTEGER DEFAULT 0,
    shares INTEGER DEFAULT 0,
    created_by UUID REFERENCES users(id) ON DELETE SET NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Registrations table
CREATE TABLE registrations (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    event_id UUID NOT NULL REFERENCES events(id) ON DELETE CASCADE,
    status registration_status DEFAULT 'registered',
    group_size INTEGER DEFAULT 1,
    special_requests TEXT,
    payment_id VARCHAR(255),
    registered_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    checked_in_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(user_id, event_id)
);

-- Chat messages table (for AI chatbot history)
CREATE TABLE chat_messages (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    message TEXT NOT NULL,
    response TEXT NOT NULL,
    session_id VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Indexes for better performance
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_firebase_uid ON users(firebase_uid);
CREATE INDEX idx_events_status ON events(status);
CREATE INDEX idx_events_category ON events(category);
CREATE INDEX idx_events_created_at ON events(created_at DESC);
CREATE INDEX idx_events_slug ON events(slug);
CREATE INDEX idx_registrations_user_id ON registrations(user_id);
CREATE INDEX idx_registrations_event_id ON registrations(event_id);
CREATE INDEX idx_registrations_status ON registrations(status);
CREATE INDEX idx_chat_messages_user_id ON chat_messages(user_id);

-- Function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Triggers to automatically update updated_at
CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON users FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_events_updated_at BEFORE UPDATE ON events FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_registrations_updated_at BEFORE UPDATE ON registrations FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Row Level Security (RLS) policies
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE events ENABLE ROW LEVEL SECURITY;
ALTER TABLE registrations ENABLE ROW LEVEL SECURITY;
ALTER TABLE chat_messages ENABLE ROW LEVEL SECURITY;

-- Policies for users table
CREATE POLICY "Users can view all users" ON users FOR SELECT USING (true);
CREATE POLICY "Users can update own profile" ON users FOR UPDATE USING (firebase_uid = auth.uid()::text);

-- Policies for events table
CREATE POLICY "Anyone can view published events" ON events FOR SELECT USING (status = 'published' OR auth.role() = 'authenticated');
CREATE POLICY "Organizers can create events" ON events FOR INSERT WITH CHECK (auth.role() = 'authenticated');
CREATE POLICY "Organizers can update own events" ON events FOR UPDATE USING (created_by = auth.uid() OR auth.jwt() ->> 'role' IN ('ADMIN', 'SUPER_ADMIN'));

-- Policies for registrations table
CREATE POLICY "Users can view own registrations" ON registrations FOR SELECT USING (user_id = auth.uid());
CREATE POLICY "Users can create own registrations" ON registrations FOR INSERT WITH CHECK (user_id = auth.uid());
CREATE POLICY "Users can update own registrations" ON registrations FOR UPDATE USING (user_id = auth.uid());

-- Policies for chat messages table
CREATE POLICY "Users can view own chat messages" ON chat_messages FOR SELECT USING (user_id = auth.uid());
CREATE POLICY "Users can create own chat messages" ON chat_messages FOR INSERT WITH CHECK (user_id = auth.uid());