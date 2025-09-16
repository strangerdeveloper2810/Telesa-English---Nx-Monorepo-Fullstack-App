import { createRouter, createWebHistory, RouteRecordRaw } from "vue-router";
import LoginPage from "../components/auth/LoginPage.vue";
import AdminDashboard from "../components/admin/AdminDashboard.vue";
import TeacherDashboard from "../components/teacher/TeacherDashboard.vue";
import TeachersPage from "../pages/TeachersPage.vue";
import CoursesPage from "../pages/CoursesPage.vue";
import TransactionsPage from "../pages/TransactionsPage.vue";
import MessagesPage from "../pages/MessagesPage.vue";
import StudentsPage from "../pages/StudentsPage.vue";
import DocumentsPage from "../pages/DocumentsPage.vue";
import CertificatesPage from "../pages/CertificatesPage.vue";
import SettingsPage from "../pages/SettingsPage.vue";
import SupportPage from "../pages/SupportPage.vue";
import { useAuth } from "../composables/useAuth";

const routes: RouteRecordRaw[] = [
  { path: "/", redirect: "/login" },
  {
    path: "/login",
    component: LoginPage,
    meta: { requiresGuest: true },
  },
  {
    path: "/admin",
    component: AdminDashboard,
    meta: { requiresAuth: true, requiresRole: "admin" },
  },
  {
    path: "/teacher",
    component: TeacherDashboard,
    meta: { requiresAuth: true, requiresRole: "teacher" },
  },
  {
    path: "/admin/teachers",
    component: TeachersPage,
    meta: { requiresAuth: true, requiresRole: "admin" },
  },
  {
    path: "/admin/courses",
    component: CoursesPage,
    meta: { requiresAuth: true, requiresRole: "admin" },
  },
  {
    path: "/admin/transactions",
    component: TransactionsPage,
    meta: { requiresAuth: true, requiresRole: "admin" },
  },
  {
    path: "/admin/messages",
    component: MessagesPage,
    meta: { requiresAuth: true, requiresRole: "admin" },
  },
  {
    path: "/admin/students",
    component: StudentsPage,
    meta: { requiresAuth: true, requiresRole: "admin" },
  },
  {
    path: "/admin/documents",
    component: DocumentsPage,
    meta: { requiresAuth: true, requiresRole: "admin" },
  },
  {
    path: "/admin/certificates",
    component: CertificatesPage,
    meta: { requiresAuth: true, requiresRole: "admin" },
  },
  {
    path: "/admin/settings",
    component: SettingsPage,
    meta: { requiresAuth: true, requiresRole: "admin" },
  },
  {
    path: "/admin/support",
    component: SupportPage,
    meta: { requiresAuth: true, requiresRole: "admin" },
  },
];

export const router = createRouter({
  history: createWebHistory(),
  routes,
});

// Navigation guards
router.beforeEach((to, from, next) => {
  const { isAuthenticated, isAdmin, isTeacher } = useAuth();

  // Check if route requires authentication
  if (to.meta.requiresAuth) {
    if (!isAuthenticated.value) {
      next("/login");
      return;
    }

    // Check role requirements
    if (to.meta.requiresRole === "admin" && !isAdmin.value) {
      next("/login");
      return;
    }

    if (to.meta.requiresRole === "teacher" && !isTeacher.value) {
      next("/login");
      return;
    }
  }

  // Check if route requires guest (not authenticated)
  if (to.meta.requiresGuest && isAuthenticated.value) {
    if (isAdmin.value) {
      next("/admin");
    } else if (isTeacher.value) {
      next("/teacher");
    } else {
      next("/login");
    }
    return;
  }

  next();
});

export default router;
