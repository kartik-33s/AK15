export interface User {
  id: string
  email: string
  name: string
  role: UserRole
  department?: string
  phone?: string
  avatar?: string
  createdAt: string
  updatedAt: string
}

export enum UserRole {
  SUPER_ADMIN = 'SUPER_ADMIN',
  ADMIN = 'ADMIN',
  EVENT_ORGANIZER = 'EVENT_ORGANIZER',
  STUDENT = 'STUDENT',
  GUEST = 'GUEST'
}

export interface Event {
  id: string
  title: string
  slug: string
  description: string
  shortDescription: string
  category: EventCategory
  tags: string[]
  images: EventImages
  venue: EventVenue
  timing: EventTiming
  registration: EventRegistration
  organizer: EventOrganizer
  status: EventStatus
  metadata: EventMetadata
}

export enum EventCategory {
  TECHNICAL = 'Technical',
  CULTURAL = 'Cultural',
  SPORTS = 'Sports',
  WORKSHOP = 'Workshop',
  SEMINAR = 'Seminar',
  OTHER = 'Other'
}

export enum EventStatus {
  DRAFT = 'draft',
  PUBLISHED = 'published',
  CANCELLED = 'cancelled',
  COMPLETED = 'completed'
}

export interface EventImages {
  thumbnail?: string
  banner?: string
  gallery: string[]
}

export interface EventVenue {
  name: string
  address: string
  mapLink?: string
  capacity: number
}

export interface EventTiming {
  startDate: string
  endDate: string
  timezone: string
  isRecurring: boolean
  recurringPattern?: RecurringPattern
}

export interface RecurringPattern {
  frequency: 'daily' | 'weekly' | 'monthly'
  interval: number
  endDate?: string
  occurrences?: number
}

export interface EventRegistration {
  required: boolean
  maxAttendees?: number
  currentCount: number
  waitlistEnabled: boolean
  deadline?: string
  fee?: number
  earlyBirdDiscount?: EarlyBirdDiscount
}

export interface EarlyBirdDiscount {
  amount: number
  deadline: string
  type: 'percentage' | 'fixed'
}

export interface EventOrganizer {
  name: string
  email: string
  phone?: string
  department?: string
}

export interface EventMetadata {
  createdAt: string
  updatedAt: string
  createdBy: string
  views: number
  shares: number
}

export interface Registration {
  id: string
  userId: string
  eventId: string
  status: RegistrationStatus
  registeredAt: string
  checkInAt?: string
  paymentId?: string
  groupSize?: number
  specialRequests?: string
}

export enum RegistrationStatus {
  REGISTERED = 'registered',
  WAITLISTED = 'waitlisted',
  CONFIRMED = 'confirmed',
  CANCELLED = 'cancelled',
  ATTENDED = 'attended'
}

export interface ChatMessage {
  id: string
  message: string
  response: string
  timestamp: string
  userId?: string
}

export interface ApiResponse<T> {
  data: T
  message: string
  success: boolean
}

export interface PaginatedResponse<T> {
  data: T[]
  pagination: {
    page: number
    limit: number
    total: number
    totalPages: number
  }
}

export interface EventFilters {
  category?: EventCategory
  startDate?: string
  endDate?: string
  tags?: string[]
  department?: string
  search?: string
  price?: 'free' | 'paid'
  status?: EventStatus
}

export interface DashboardStats {
  totalEvents: number
  activeEvents: number
  totalRegistrations: number
  todayRegistrations: number
  upcomingEvents: number
  totalRevenue?: number
}