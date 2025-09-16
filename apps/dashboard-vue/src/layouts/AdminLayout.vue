<template>
  <div class="min-h-screen bg-gray-50 flex">
    <!-- Sidebar -->
    <div
      :class="sidebarCollapsed ? 'w-16' : 'w-64'"
      class="bg-white shadow-lg border-r border-gray-200 transition-all duration-300"
    >
      <!-- Logo -->
      <div class="p-6 border-b border-gray-200">
        <div class="flex items-center space-x-3">
          <div
            class="w-10 h-10 bg-gradient-to-r from-[#9C0059] to-[#FF4FA3] rounded-lg flex items-center justify-center"
          >
            <span class="text-white text-lg font-bold">T</span>
          </div>
          <div v-show="!sidebarCollapsed">
            <h1 class="text-lg font-semibold text-gray-900">Telesa English</h1>
          </div>
        </div>
      </div>

      <!-- Navigation -->
      <nav class="mt-6">
        <div class="sidebar-item active" @click="$router.push('/admin')">
          <svg
            class="w-5 h-5"
            fill="none"
            stroke="currentColor"
            viewBox="0 0 24 24"
          >
            <path
              stroke-linecap="round"
              stroke-linejoin="round"
              stroke-width="2"
              d="M4 6a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2H6a2 2 0 01-2-2V6zM14 6a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2h-2a2 2 0 01-2-2V6zM4 16a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2H6a2 2 0 01-2-2v-2zM14 16a2 2 0 012-2h2a2 2 0 012 2v2a2 2 0 01-2 2h-2a2 2 0 01-2-2v-2z"
            ></path>
          </svg>
          <span v-show="!sidebarCollapsed">Dashboards</span>
        </div>
        <div class="sidebar-item" @click="$router.push('/admin/teachers')">
          <svg
            class="w-5 h-5"
            fill="none"
            stroke="currentColor"
            viewBox="0 0 24 24"
          >
            <path
              stroke-linecap="round"
              stroke-linejoin="round"
              stroke-width="2"
              d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197m13.5-9a2.5 2.5 0 11-5 0 2.5 2.5 0 015 0z"
            ></path>
          </svg>
          <span v-show="!sidebarCollapsed">Giáo viên</span>
        </div>
        <div class="sidebar-item" @click="$router.push('/admin/students')">
          <svg
            class="w-5 h-5"
            fill="none"
            stroke="currentColor"
            viewBox="0 0 24 24"
          >
            <path
              stroke-linecap="round"
              stroke-linejoin="round"
              stroke-width="2"
              d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197m13.5-9a2.5 2.5 0 11-5 0 2.5 2.5 0 015 0z"
            ></path>
          </svg>
          <span v-show="!sidebarCollapsed">Học viên</span>
        </div>
        <div class="sidebar-item" @click="$router.push('/admin/courses')">
          <svg
            class="w-5 h-5"
            fill="none"
            stroke="currentColor"
            viewBox="0 0 24 24"
          >
            <path
              stroke-linecap="round"
              stroke-linejoin="round"
              stroke-width="2"
              d="M12 6.253v13m0-13C10.832 5.477 9.246 5 7.5 5S4.168 5.477 3 6.253v13C4.168 18.477 5.754 18 7.5 18s3.332.477 4.5 1.253m0-13C13.168 5.477 14.754 5 16.5 5c1.746 0 3.332.477 4.5 1.253v13C19.832 18.477 18.246 18 16.5 18c-1.746 0-3.332.477-4.5 1.253"
            ></path>
          </svg>
          <span v-show="!sidebarCollapsed">Khóa học</span>
        </div>
        <div class="sidebar-item" @click="$router.push('/admin/documents')">
          <svg
            class="w-5 h-5"
            fill="none"
            stroke="currentColor"
            viewBox="0 0 24 24"
          >
            <path
              stroke-linecap="round"
              stroke-linejoin="round"
              stroke-width="2"
              d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"
            ></path>
          </svg>
          <span v-show="!sidebarCollapsed">Tài liệu</span>
        </div>
        <div class="sidebar-item" @click="$router.push('/admin/certificates')">
          <svg
            class="w-5 h-5"
            fill="none"
            stroke="currentColor"
            viewBox="0 0 24 24"
          >
            <path
              stroke-linecap="round"
              stroke-linejoin="round"
              stroke-width="2"
              d="M9 12l2 2 4-4M7.835 4.697a3.42 3.42 0 001.946-.806 3.42 3.42 0 014.438 0 3.42 3.42 0 001.946.806 3.42 3.42 0 013.138 3.138 3.42 3.42 0 00.806 1.946 3.42 3.42 0 010 4.438 3.42 3.42 0 00-.806 1.946 3.42 3.42 0 01-3.138 3.138 3.42 3.42 0 00-1.946.806 3.42 3.42 0 01-4.438 0 3.42 3.42 0 00-1.946-.806 3.42 3.42 0 01-3.138-3.138 3.42 3.42 0 00-.806-1.946 3.42 3.42 0 010-4.438 3.42 3.42 0 00.806-1.946 3.42 3.42 0 013.138-3.138z"
            ></path>
          </svg>
          <span v-show="!sidebarCollapsed">Chứng chỉ</span>
        </div>
        <div class="sidebar-item" @click="$router.push('/admin/messages')">
          <svg
            class="w-5 h-5"
            fill="none"
            stroke="currentColor"
            viewBox="0 0 24 24"
          >
            <path
              stroke-linecap="round"
              stroke-linejoin="round"
              stroke-width="2"
              d="M8 12h.01M12 12h.01M16 12h.01M21 12c0 4.418-4.03 8-9 8a9.863 9.863 0 01-4.255-.949L3 20l1.395-3.72C3.512 15.042 3 13.574 3 12c0-4.418 4.03-8 9-8s9 3.582 9 8z"
            ></path>
          </svg>
          <span v-show="!sidebarCollapsed">Tin nhắn</span>
        </div>
        <div class="sidebar-item" @click="$router.push('/admin/transactions')">
          <svg
            class="w-5 h-5"
            fill="none"
            stroke="currentColor"
            viewBox="0 0 24 24"
          >
            <path
              stroke-linecap="round"
              stroke-linejoin="round"
              stroke-width="2"
              d="M17 9V7a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2m2 4h10a2 2 0 002-2v-6a2 2 0 00-2-2H9a2 2 0 00-2 2v6a2 2 0 002 2zm7-5a2 2 0 11-4 0 2 2 0 014 0z"
            ></path>
          </svg>
          <span v-show="!sidebarCollapsed">Giao dịch</span>
        </div>
      </nav>

      <!-- Help Section -->
      <div class="mt-8 pt-6 border-t border-gray-200">
        <p
          class="px-4 text-xs font-medium text-gray-500 uppercase tracking-wider mb-4"
        >
          Help
        </p>
        <div class="sidebar-item" @click="$router.push('/admin/settings')">
          <svg
            class="w-5 h-5"
            fill="none"
            stroke="currentColor"
            viewBox="0 0 24 24"
          >
            <path
              stroke-linecap="round"
              stroke-linejoin="round"
              stroke-width="2"
              d="M10.325 4.317c.426-1.756 2.924-1.756 3.35 0a1.724 1.724 0 002.573 1.066c1.543-.94 3.31.826 2.37 2.37a1.724 1.724 0 001.065 2.572c1.756.426 1.756 2.924 0 3.35a1.724 1.724 0 00-1.066 2.573c.94 1.543-.826 3.31-2.37 2.37a1.724 1.724 0 00-2.572 1.065c-.426 1.756-2.924 1.756-3.35 0a1.724 1.724 0 00-2.573-1.066c-1.543.94-3.31-.826-2.37-2.37a1.724 1.724 0 00-1.065-2.572c-1.756-.426-1.756-2.924 0-3.35a1.724 1.724 0 001.066-2.573c-.94-1.543.826-3.31 2.37-2.37.996.608 2.296.07 2.572-1.065z"
            ></path>
            <path
              stroke-linecap="round"
              stroke-linejoin="round"
              stroke-width="2"
              d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"
            ></path>
          </svg>
          <span v-show="!sidebarCollapsed">Cài đặt</span>
        </div>
        <div class="sidebar-item" @click="$router.push('/admin/support')">
          <svg
            class="w-5 h-5"
            fill="none"
            stroke="currentColor"
            viewBox="0 0 24 24"
          >
            <path
              stroke-linecap="round"
              stroke-linejoin="round"
              stroke-width="2"
              d="M18.364 5.636l-3.536 3.536m0 5.656l3.536 3.536M9.172 9.172L5.636 5.636m3.536 9.192L5.636 18.364M12 2.25a9.75 9.75 0 100 19.5 9.75 9.75 0 000-19.5z"
            ></path>
          </svg>
          <span v-show="!sidebarCollapsed">Hỗ trợ</span>
        </div>
        <div class="sidebar-item" @click="handleLogout">
          <svg
            class="w-5 h-5"
            fill="none"
            stroke="currentColor"
            viewBox="0 0 24 24"
          >
            <path
              stroke-linecap="round"
              stroke-linejoin="round"
              stroke-width="2"
              d="M17 16l4-4m0 0l-4-4m4 4H7m6 4v1a3 3 0 01-3 3H6a3 3 0 01-3-3V7a3 3 0 013-3h4a3 3 0 013 3v1"
            ></path>
          </svg>
          <span v-show="!sidebarCollapsed">Đăng xuất</span>
        </div>
      </div>
    </div>

    <!-- Main Content -->
    <div class="flex-1 flex flex-col">
      <!-- Header -->
      <header class="bg-white shadow-sm border-b border-gray-200 px-6 py-4">
        <div class="flex justify-between items-center">
          <div class="flex items-center space-x-4">
            <button
              @click="toggleSidebar"
              class="p-2 hover:bg-gray-100 rounded-md"
            >
              <svg
                class="w-5 h-5 text-gray-600"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path
                  stroke-linecap="round"
                  stroke-linejoin="round"
                  stroke-width="2"
                  d="M15 19l-7-7 7-7"
                ></path>
              </svg>
            </button>
            <div class="relative">
              <input
                type="text"
                placeholder="Search"
                class="w-64 px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-[#2A74E4] focus:border-transparent"
              />
              <svg
                class="w-5 h-5 text-gray-400 absolute right-3 top-2.5"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path
                  stroke-linecap="round"
                  stroke-linejoin="round"
                  stroke-width="2"
                  d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"
                ></path>
              </svg>
            </div>
          </div>

          <div class="flex items-center space-x-4">
            <div class="text-center">
              <h2 class="text-lg font-semibold text-gray-900">
                Welcome back, {{ userName }}!
              </h2>
              <p class="text-sm text-gray-600">
                Theo dõi hiệu suất quản lý và nền tảng LMS của bạn
              </p>
            </div>

            <div class="flex items-center space-x-3">
              <button
                @click="toggleNotifications"
                class="relative p-2 hover:bg-gray-100 rounded-md"
                aria-label="Notifications"
              >
                <svg
                  class="w-6 h-6 text-gray-600"
                  fill="none"
                  stroke="currentColor"
                  viewBox="0 0 24 24"
                >
                  <path
                    stroke-linecap="round"
                    stroke-linejoin="round"
                    stroke-width="2"
                    d="M14 17h6l-2-2V11a6 6 0 10-12 0v4l-2 2h6m0 0a3 3 0 006 0"
                  ></path>
                </svg>
                <span
                  class="absolute -top-1 -right-1 bg-red-500 text-white text-xs rounded-full h-5 w-5 flex items-center justify-center"
                  >99+</span
                >
              </button>
              <button class="relative p-2 hover:bg-gray-100 rounded-md">
                <svg
                  class="w-6 h-6 text-gray-600"
                  fill="none"
                  stroke="currentColor"
                  viewBox="0 0 24 24"
                >
                  <path
                    stroke-linecap="round"
                    stroke-linejoin="round"
                    stroke-width="2"
                    d="M8 12h.01M12 12h.01M16 12h.01M21 12c0 4.418-4.03 8-9 8a9.863 9.863 0 01-4.255-.949L3 20l1.395-3.72C3.512 15.042 3 13.574 3 12c0-4.418 4.03-8 9-8s9 3.582 9 8z"
                  ></path>
                </svg>
                <span
                  class="absolute -top-1 -right-1 bg-red-500 text-white text-xs rounded-full h-5 w-5 flex items-center justify-center"
                  >99+</span
                >
              </button>
              <button class="p-2 hover:bg-gray-100 rounded-md">
                <svg
                  class="w-6 h-6 text-gray-600"
                  fill="none"
                  stroke="currentColor"
                  viewBox="0 0 24 24"
                >
                  <path
                    stroke-linecap="round"
                    stroke-linejoin="round"
                    stroke-width="2"
                    d="M10.325 4.317c.426-1.756 2.924-1.756 3.35 0a1.724 1.724 0 002.573 1.066c1.543-.94 3.31.826 2.37 2.37a1.724 1.724 0 001.065 2.572c1.756.426 1.756 2.924 0 3.35a1.724 1.724 0 00-1.066 2.573c.94 1.543-.826 3.31-2.37 2.37a1.724 1.724 0 00-2.572 1.065c-.426 1.756-2.924 1.756-3.35 0a1.724 1.724 0 00-2.573-1.066c-1.543.94-3.31-.826-2.37-2.37a1.724 1.724 0 00-1.065-2.572c-1.756-.426-1.756-2.924 0-3.35a1.724 1.724 0 001.066-2.573c-.94-1.543.826-3.31 2.37-2.37.996.608 2.296.07 2.572-1.065z"
                  ></path>
                  <path
                    stroke-linecap="round"
                    stroke-linejoin="round"
                    stroke-width="2"
                    d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"
                  ></path>
                </svg>
              </button>
              <div class="flex items-center space-x-2">
                <div class="w-8 h-8 bg-gray-300 rounded-full"></div>
                <svg
                  class="w-4 h-4 text-gray-600"
                  fill="none"
                  stroke="currentColor"
                  viewBox="0 0 24 24"
                >
                  <path
                    stroke-linecap="round"
                    stroke-linejoin="round"
                    stroke-width="2"
                    d="M19 9l-7 7-7-7"
                  ></path>
                </svg>
              </div>
            </div>
          </div>
        </div>
      </header>

      <!-- Main Content -->
      <main class="flex-1 p-6">
        <slot />
      </main>
    </div>

    <!-- Notification Popup -->
    <div
      v-show="showNotifications"
      class="fixed bottom-4 left-4 w-80 bg-white rounded-lg shadow-lg border border-gray-200 p-4 z-50"
    >
      <div class="flex items-center justify-between mb-3">
        <h4 class="font-semibold text-gray-900">Thông báo</h4>
        <button class="text-[#9C0059] hover:text-[#8A004F] text-sm font-medium">
          Đọc tất cả
        </button>
      </div>
      <div class="space-y-3">
        <div class="flex items-start space-x-3">
          <div
            class="w-8 h-8 bg-gray-200 rounded-full flex items-center justify-center"
          >
            <span class="text-gray-600 text-xs font-medium">A</span>
          </div>
          <div class="flex-1">
            <p class="text-sm text-gray-900">
              Feedback mới từ học viên Nguyễn Văn A
            </p>
            <p class="text-xs text-gray-500">10 minutes ago</p>
          </div>
        </div>
        <div class="flex items-start space-x-3">
          <div
            class="w-8 h-8 bg-purple-100 rounded-full flex items-center justify-center"
          >
            <svg
              class="w-4 h-4 text-purple-600"
              fill="none"
              stroke="currentColor"
              viewBox="0 0 24 24"
            >
              <path
                stroke-linecap="round"
                stroke-linejoin="round"
                stroke-width="2"
                d="M9 5H7a2 2 0 00-2 2v10a2 2 0 002 2h8a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"
              ></path>
            </svg>
          </div>
          <div class="flex-1">
            <p class="text-sm text-gray-900">Có feedback mới từ học viên</p>
            <p class="text-xs text-gray-500">10 minutes ago</p>
          </div>
        </div>
        <div class="flex items-start space-x-3">
          <div
            class="w-8 h-8 bg-yellow-100 rounded-full flex items-center justify-center"
          >
            <svg
              class="w-4 h-4 text-yellow-600"
              fill="none"
              stroke="currentColor"
              viewBox="0 0 24 24"
            >
              <path
                stroke-linecap="round"
                stroke-linejoin="round"
                stroke-width="2"
                d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.964-.833-2.732 0L3.732 16.5c-.77.833.192 2.5 1.732 2.5z"
              ></path>
            </svg>
          </div>
          <div class="flex-1">
            <p class="text-sm text-gray-900">
              Học viên Nguyễn Văn A thanh toán thất bại
            </p>
            <p class="text-xs text-gray-500">10 minutes ago</p>
          </div>
        </div>
      </div>
      <div class="mt-4 pt-3 border-t border-gray-200">
        <button
          class="w-full text-center text-[#9C0059] hover:text-[#8A004F] text-sm font-medium"
        >
          Xem tất cả thông báo
        </button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref } from "vue";
import { useRoute } from "vue-router";
import { useAuth } from "../composables/useAuth";
import { useToast } from "../composables/useToast";

const { logout } = useAuth();
const { info } = useToast();
const userName = ref(localStorage.getItem("user_name") || "Admin");
const sidebarCollapsed = ref(false);
const showNotifications = ref(false);

const toggleSidebar = () => (sidebarCollapsed.value = !sidebarCollapsed.value);
const toggleNotifications = () =>
  (showNotifications.value = !showNotifications.value);

const route = useRoute();
const isActive = (path: string, exact: boolean = false) =>
  exact ? route.path === path : route.path.startsWith(path);

const handleLogout = () => {
  info("Đã đăng xuất", "Bạn đã đăng xuất thành công");
  logout();
};
</script>

<style scoped>
.sidebar-item {
  @apply flex items-center space-x-3 px-4 py-3 text-gray-700 hover:bg-gray-100 cursor-pointer transition-colors;
}

.sidebar-item.active {
  @apply bg-[#9C0059] text-white;
}

.sidebar-item.active:hover {
  @apply bg-[#8A004F];
}
</style>
