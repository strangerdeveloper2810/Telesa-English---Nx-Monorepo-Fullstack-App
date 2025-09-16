import { ref, computed } from "vue";
import { useRouter } from "vue-router";
import type { User } from "../types";

const token = ref<string | null>(localStorage.getItem("auth_token"));
const userRole = ref<string | null>(localStorage.getItem("user_role"));
const userData = ref<User | null>(
  JSON.parse(localStorage.getItem("user_data") || "null")
);

export function useAuth() {
  const router = useRouter();

  const isAuthenticated = computed(() => !!token.value && !!userRole.value);

  const isAdmin = computed(() => userRole.value === "admin");
  const isTeacher = computed(() => userRole.value === "teacher");

  const login = (authToken: string, role: string, data: User) => {
    token.value = authToken;
    userRole.value = role;
    userData.value = data;

    localStorage.setItem("auth_token", authToken);
    localStorage.setItem("user_role", role);
    localStorage.setItem("user_data", JSON.stringify(data));
  };

  const logout = () => {
    token.value = null;
    userRole.value = null;
    userData.value = null;

    localStorage.removeItem("auth_token");
    localStorage.removeItem("user_role");
    localStorage.removeItem("user_data");
    localStorage.removeItem("user_name");

    router.push("/login");
  };

  const clearAuth = () => {
    token.value = null;
    userRole.value = null;
    userData.value = null;

    localStorage.removeItem("auth_token");
    localStorage.removeItem("user_role");
    localStorage.removeItem("user_data");
  };

  const redirectBasedOnRole = () => {
    if (!isAuthenticated.value) {
      router.push("/login");
      return;
    }

    if (isAdmin.value) {
      router.push("/admin");
    } else if (isTeacher.value) {
      router.push("/teacher");
    } else {
      clearAuth();
      router.push("/login");
    }
  };

  return {
    token,
    userRole,
    userData,
    isAuthenticated,
    isAdmin,
    isTeacher,
    login,
    logout,
    clearAuth,
    redirectBasedOnRole,
  };
}
