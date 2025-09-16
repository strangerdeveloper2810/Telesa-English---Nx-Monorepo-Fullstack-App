<template>
  <div
    class="min-h-screen bg-gray-50 flex items-center justify-center py-12 px-4 sm:px-6 lg:px-8"
  >
    <div class="max-w-md w-full space-y-8">
      <!-- Logo and Title -->
      <div class="text-center">
        <div
          class="mx-auto w-16 h-16 bg-blue-600 rounded-lg flex items-center justify-center"
        >
          <span class="text-white text-2xl font-bold">T</span>
        </div>
        <h2 class="mt-4 text-3xl font-bold text-gray-900">Telesa English</h2>
        <p class="mt-2 text-sm text-gray-600">
          Your Gateway to English Excellence
        </p>
      </div>

      <!-- Login Form -->
      <div class="bg-white rounded-lg shadow-sm border p-8">
        <form @submit.prevent="handleLogin" class="space-y-6">
          <div>
            <label
              for="email"
              class="block text-sm font-medium text-gray-700 mb-2"
              >Email Address</label
            >
            <input
              id="email"
              v-model="form.email"
              type="email"
              required
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              placeholder="Enter your email"
            />
          </div>

          <div>
            <label
              for="password"
              class="block text-sm font-medium text-gray-700 mb-2"
              >Password</label
            >
            <input
              id="password"
              v-model="form.password"
              type="password"
              required
              class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 focus:border-transparent"
              placeholder="Enter your password"
            />
          </div>

          <div
            v-if="errorMessage"
            class="bg-red-50 border border-red-200 rounded-md p-3"
          >
            <div class="flex">
              <svg
                class="w-4 h-4 text-red-400 mt-0.5"
                fill="currentColor"
                viewBox="0 0 20 20"
              >
                <path
                  fill-rule="evenodd"
                  d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z"
                  clip-rule="evenodd"
                ></path>
              </svg>
              <div class="ml-3">
                <p class="text-sm text-red-800">{{ errorMessage }}</p>
              </div>
            </div>
          </div>

          <button
            type="submit"
            :disabled="loading"
            class="w-full bg-blue-600 text-white py-2 px-4 rounded-md font-medium hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2 transition-colors disabled:opacity-50 disabled:cursor-not-allowed"
          >
            <span v-if="loading" class="flex items-center justify-center">
              <svg
                class="animate-spin -ml-1 mr-3 h-4 w-4 text-white"
                xmlns="http://www.w3.org/2000/svg"
                fill="none"
                viewBox="0 0 24 24"
              >
                <circle
                  class="opacity-25"
                  cx="12"
                  cy="12"
                  r="10"
                  stroke="currentColor"
                  stroke-width="4"
                ></circle>
                <path
                  class="opacity-75"
                  fill="currentColor"
                  d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"
                ></path>
              </svg>
              Signing in...
            </span>
            <span v-else>Sign In</span>
          </button>
        </form>

        <!-- Demo Accounts -->
        <div class="mt-6 pt-6 border-t border-gray-200">
          <p class="text-sm text-gray-600 text-center mb-3">Demo Accounts</p>
          <div class="space-y-2">
            <button
              @click="fillDemoAccount('admin@telesa.com', 'password')"
              class="w-full text-left px-3 py-2 bg-gray-50 hover:bg-gray-100 rounded-md text-sm text-gray-700 transition-colors"
            >
              <span class="font-medium">Admin:</span> admin@telesa.com /
              password
            </button>
            <button
              @click="fillDemoAccount('teacher@telesa.com', 'password')"
              class="w-full text-left px-3 py-2 bg-gray-50 hover:bg-gray-100 rounded-md text-sm text-gray-700 transition-colors"
            >
              <span class="font-medium">Teacher:</span> teacher@telesa.com /
              password
            </button>
          </div>
        </div>
      </div>

      <!-- Footer -->
      <div class="text-center">
        <p class="text-gray-500 text-sm">
          © 2024 Telesa English. All rights reserved.
        </p>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from "vue";
import { useRouter } from "vue-router";
import axios from "axios";
import { useAuth } from "../../composables/useAuth";
import { useToast } from "../../composables/useToast";

const router = useRouter();
const { login } = useAuth();
const { error, success } = useToast();
const loading = ref(false);
const errorMessage = ref("");

const form = ref({
  email: "",
  password: "",
});

const fillDemoAccount = (email: string, password: string) => {
  form.value.email = email;
  form.value.password = password;
};

const handleLogin = async () => {
  loading.value = true;
  errorMessage.value = "";

  try {
    const response = await axios.post(
      "http://localhost:8080/api/auth/login",
      form.value
    );

    // Use useAuth login method
    login(response.data.token, response.data.user.role, response.data.user);

    // Store user name separately for display
    localStorage.setItem("user_name", response.data.user.name);

    // Show success toast
    success(
      "Đăng nhập thành công!",
      `Chào mừng ${response.data.user.role === "admin" ? "Admin" : "Giáo viên"}`
    );

    // Redirect will be handled by useAuth
    if (response.data.user.role === "admin") {
      router.push("/admin");
    } else if (response.data.user.role === "teacher") {
      router.push("/teacher");
    }
  } catch (err: any) {
    errorMessage.value = err.response?.data?.message || "Login failed";
    error(
      "Đăng nhập thất bại",
      err.response?.data?.message || "Vui lòng kiểm tra lại thông tin"
    );
  } finally {
    loading.value = false;
  }
};
</script>
