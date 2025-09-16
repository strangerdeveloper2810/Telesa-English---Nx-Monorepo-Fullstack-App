// Common types for the dashboard application

export interface User {
  id: number;
  name: string;
  email: string;
  role: "admin" | "teacher" | "student";
}

export interface Student {
  id: number;
  name: string;
  email: string;
}

export interface Teacher {
  id: number;
  user: User;
  specialization: string | string[];
  rating: number;
}

export interface Course {
  id: number;
  title: string;
  description?: string;
  price: number;
}

export interface Transaction {
  id: number;
  student?: Student;
  course?: Course;
  price: number;
  status: "completed" | "pending" | "confirmed" | "cancelled";
  created_at: string;
}

export interface Booking {
  id: number;
  student: Student;
  course: Course;
  scheduled_at: string;
  duration_minutes: number;
  price: number;
  status: "completed" | "pending" | "confirmed" | "cancelled";
}

export interface MonthlyBreakdown {
  month: string;
  total_revenue: string;
}

export interface Revenue {
  total_revenue: number;
  this_month_revenue: number;
  monthly_breakdown: MonthlyBreakdown[];
}

export interface Toast {
  id: string;
  type: "success" | "error" | "warning" | "info";
  title: string;
  message?: string;
  duration?: number;
  timeoutId?: ReturnType<typeof setTimeout>;
}

export interface AuthResponse {
  token: string;
  user: User;
}

export interface LoginForm {
  email: string;
  password: string;
}
