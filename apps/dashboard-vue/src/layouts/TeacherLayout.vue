<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Header -->
    <header class="bg-white shadow-sm border-b">
      <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex justify-between items-center py-4">
          <div class="flex items-center space-x-3">
            <div
              class="w-10 h-10 bg-green-600 rounded-lg flex items-center justify-center"
            >
              <span class="text-white text-lg font-bold">T</span>
            </div>
            <div>
              <h1 class="text-2xl font-semibold text-gray-900">
                Teacher Dashboard
              </h1>
              <p class="text-sm text-gray-600">Welcome back, {{ userName }}</p>
            </div>
          </div>
          <div class="flex items-center space-x-4">
            <div class="text-right">
              <p class="text-xs text-gray-500">Rating</p>
              <div class="flex items-center space-x-1">
                <svg
                  class="w-3 h-3 text-yellow-400"
                  fill="currentColor"
                  viewBox="0 0 20 20"
                >
                  <path
                    d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z"
                  ></path>
                </svg>
                <span class="text-sm font-medium text-gray-900">{{
                  teacherInfo?.rating || 4.5
                }}</span>
              </div>
            </div>
            <button
              @click="logout"
              class="bg-red-500 hover:bg-red-600 text-white px-4 py-2 rounded-md text-sm font-medium transition-colors"
            >
              Logout
            </button>
          </div>
        </div>
      </div>
    </header>

    <!-- Main Content -->
    <main class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
      <slot />
    </main>
  </div>
</template>

<script setup lang="ts">
import { ref } from "vue";
import { useAuth } from "../composables/useAuth";
import { useToast } from "../composables/useToast";

const userName = ref(localStorage.getItem("user_name") || "Teacher");
const teacherInfo = ref({ rating: 4.5 });

const { logout: authLogout } = useAuth();
const { info } = useToast();

const logout = () => {
  info("Đã đăng xuất", "Bạn đã đăng xuất thành công");
  authLogout();
};
</script>
