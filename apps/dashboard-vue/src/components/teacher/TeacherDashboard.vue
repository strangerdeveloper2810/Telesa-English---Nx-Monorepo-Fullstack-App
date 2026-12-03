<template>
  <TeacherLayout>
    <!-- Stats Cards -->
    <div class="grid grid-cols-1 md:grid-cols-4 gap-6 mb-8">
      <div class="metric-card">
        <div class="flex items-center justify-between">
          <div>
            <p class="text-sm font-medium text-gray-500">Tổng số lớp</p>
            <p class="text-2xl font-bold text-gray-900">
              {{ bookings.length }}
            </p>
          </div>
          <div
            class="w-12 h-12 bg-blue-500 rounded-lg flex items-center justify-center"
          >
            <svg
              class="w-6 h-6 text-white"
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
          </div>
        </div>
      </div>

      <div class="metric-card">
        <div class="flex items-center justify-between">
          <div>
            <p class="text-sm font-medium text-gray-500">Đã hoàn thành</p>
            <p class="text-2xl font-bold text-gray-900">
              {{ completedBookings }}
            </p>
          </div>
          <div
            class="w-12 h-12 bg-green-500 rounded-lg flex items-center justify-center"
          >
            <svg
              class="w-6 h-6 text-white"
              fill="none"
              stroke="currentColor"
              viewBox="0 0 24 24"
            >
              <path
                stroke-linecap="round"
                stroke-linejoin="round"
                stroke-width="2"
                d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"
              ></path>
            </svg>
          </div>
        </div>
      </div>

      <div class="metric-card">
        <div class="flex items-center justify-between">
          <div>
            <p class="text-sm font-medium text-gray-500">Đang chờ</p>
            <p class="text-2xl font-bold text-gray-900">
              {{ pendingBookings }}
            </p>
          </div>
          <div
            class="w-12 h-12 bg-yellow-500 rounded-lg flex items-center justify-center"
          >
            <svg
              class="w-6 h-6 text-white"
              fill="none"
              stroke="currentColor"
              viewBox="0 0 24 24"
            >
              <path
                stroke-linecap="round"
                stroke-linejoin="round"
                stroke-width="2"
                d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"
              ></path>
            </svg>
          </div>
        </div>
      </div>

      <div class="metric-card">
        <div class="flex items-center justify-between">
          <div>
            <p class="text-sm font-medium text-gray-500">Rating</p>
            <p class="text-2xl font-bold text-gray-900">
              {{ teacherInfo?.rating || 4.5 }}
            </p>
          </div>
          <div
            class="w-12 h-12 bg-purple-500 rounded-lg flex items-center justify-center"
          >
            <svg
              class="w-6 h-6 text-white"
              fill="currentColor"
              viewBox="0 0 20 20"
            >
              <path
                d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z"
              ></path>
            </svg>
          </div>
        </div>
      </div>
    </div>

    <!-- Upcoming Classes -->
    <div class="card mb-8">
      <div class="flex items-center justify-between mb-4">
        <h3 class="text-lg font-semibold text-gray-900">Lớp học sắp tới</h3>
        <button class="text-blue-600 hover:text-blue-700 font-medium text-sm">
          Xem tất cả
        </button>
      </div>
      <div class="space-y-4">
        <div
          v-for="booking in upcomingBookings.slice(0, 3)"
          :key="booking.id"
          class="flex items-center justify-between p-4 bg-gray-50 rounded-lg"
        >
          <div class="flex items-center space-x-4">
            <div
              class="w-12 h-12 bg-blue-100 rounded-full flex items-center justify-center"
            >
              <span class="text-blue-600 font-semibold">{{
                booking.student.name.charAt(0)
              }}</span>
            </div>
            <div>
              <h4 class="font-medium text-gray-900">
                {{ booking.student.name }}
              </h4>
              <p class="text-sm text-gray-600">
                {{ booking.course?.title || "Không có khóa học" }}
              </p>
            </div>
          </div>
          <div class="text-right">
            <p class="text-sm font-medium text-gray-900">
              {{ formatDateTime(booking.scheduled_at) }}
            </p>
            <span
              :class="getStatusClass(booking.status)"
              class="status-badge"
              >{{ booking.status }}</span
            >
          </div>
        </div>
      </div>
    </div>

    <!-- Recent Classes -->
    <div class="card mb-8">
      <div class="flex items-center justify-between mb-4">
        <h3 class="text-lg font-semibold text-gray-900">Lớp học gần đây</h3>
        <button class="text-blue-600 hover:text-blue-700 font-medium text-sm">
          Xem tất cả
        </button>
      </div>
      <div class="space-y-4">
        <div
          v-for="booking in recentBookings.slice(0, 3)"
          :key="booking.id"
          class="flex items-center justify-between p-4 bg-gray-50 rounded-lg"
        >
          <div class="flex items-center space-x-4">
            <div
              class="w-12 h-12 bg-green-100 rounded-full flex items-center justify-center"
            >
              <span class="text-green-600 font-semibold">{{
                booking.student.name.charAt(0)
              }}</span>
            </div>
            <div>
              <h4 class="font-medium text-gray-900">
                {{ booking.student.name }}
              </h4>
              <p class="text-sm text-gray-600">
                {{ booking.course?.title || "Không có khóa học" }}
              </p>
            </div>
          </div>
          <div class="text-right">
            <p class="text-sm font-medium text-gray-900">
              {{ formatDateTime(booking.scheduled_at) }}
            </p>
            <span
              :class="getStatusClass(booking.status)"
              class="status-badge"
              >{{ booking.status }}</span
            >
          </div>
        </div>
      </div>
    </div>

    <!-- All Bookings Table -->
    <div class="card">
      <div class="flex items-center justify-between mb-4">
        <h3 class="text-lg font-semibold text-gray-900">Tất cả lớp học</h3>
        <div class="flex space-x-2">
          <button class="px-3 py-1 text-sm bg-blue-500 text-white rounded">
            Tất cả
          </button>
          <button
            class="px-3 py-1 text-sm border border-gray-300 rounded hover:bg-gray-50"
          >
            Sắp tới
          </button>
          <button
            class="px-3 py-1 text-sm border border-gray-300 rounded hover:bg-gray-50"
          >
            Hoàn thành
          </button>
        </div>
      </div>
      <div class="overflow-x-auto">
        <table class="w-full">
          <thead>
            <tr class="border-b">
              <th class="text-left py-3 px-4 font-medium text-gray-600">
                Học viên
              </th>
              <th class="text-left py-3 px-4 font-medium text-gray-600">
                Khóa học
              </th>
              <th class="text-left py-3 px-4 font-medium text-gray-600">
                Thời gian
              </th>
              <th class="text-left py-3 px-4 font-medium text-gray-600">
                Thời lượng
              </th>
              <th class="text-left py-3 px-4 font-medium text-gray-600">Giá</th>
              <th class="text-left py-3 px-4 font-medium text-gray-600">
                Trạng thái
              </th>
              <th class="text-left py-3 px-4 font-medium text-gray-600">
                Hành động
              </th>
            </tr>
          </thead>
          <tbody>
            <tr
              v-for="booking in bookings.slice(0, 5)"
              :key="booking.id"
              class="border-b"
            >
              <td class="py-3 px-4">
                <div class="flex items-center space-x-3">
                  <div
                    class="w-10 h-10 bg-gray-200 rounded-full flex items-center justify-center"
                  >
                    <span class="text-gray-600 text-sm font-medium">{{
                      booking.student.name.charAt(0)
                    }}</span>
                  </div>
                  <div>
                    <p class="font-medium text-gray-900">
                      {{ booking.student.name }}
                    </p>
                  </div>
                </div>
              </td>
              <td class="py-3 px-4">
                <p class="text-sm text-gray-900">
                  {{ booking.course?.title || "Không có khóa học" }}
                </p>
              </td>
              <td class="py-3 px-4">
                <p class="text-sm text-gray-900">
                  {{ formatDateTime(booking.scheduled_at) }}
                </p>
              </td>
              <td class="py-3 px-4">
                <p class="text-sm text-gray-900">
                  {{ booking.duration_minutes }} phút
                </p>
              </td>
              <td class="py-3 px-4">
                <p class="text-sm text-gray-900">
                  {{ formatCurrency(booking.price) }}
                </p>
              </td>
              <td class="py-3 px-4">
                <span
                  :class="getStatusClass(booking.status)"
                  class="status-badge"
                  >{{ booking.status }}</span
                >
              </td>
              <td class="py-3 px-4">
                <div class="flex space-x-2">
                  <button
                    v-if="booking.status === 'pending'"
                    @click="confirmBooking(booking.id)"
                    class="px-3 py-1 text-xs bg-green-500 text-white rounded hover:bg-green-600"
                  >
                    Xác nhận
                  </button>
                  <button
                    v-if="booking.status === 'confirmed'"
                    @click="completeBooking(booking.id)"
                    class="px-3 py-1 text-xs bg-blue-500 text-white rounded hover:bg-blue-600"
                  >
                    Hoàn thành
                  </button>
                  <button
                    v-if="booking.status === 'pending'"
                    @click="cancelBooking(booking.id)"
                    class="px-3 py-1 text-xs bg-red-500 text-white rounded hover:bg-red-600"
                  >
                    Hủy
                  </button>
                </div>
              </td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>
  </TeacherLayout>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from "vue";
import axios from "axios";
import TeacherLayout from "../../layouts/TeacherLayout.vue";
import { useToast } from "../../composables/useToast";
import type { Booking } from "../../types";

const { info } = useToast();
const userName = ref(localStorage.getItem("user_name") || "Teacher");
const bookings = ref<Booking[]>([]);
const teacherInfo = ref({ rating: 4.5 });

const completedBookings = computed(
  () => bookings.value.filter((b) => b.status === "completed").length
);

const pendingBookings = computed(
  () => bookings.value.filter((b) => b.status === "pending").length
);

const upcomingBookings = computed(() =>
  bookings.value
    .filter((b) => b.status === "pending" || b.status === "confirmed")
    .sort(
      (a, b) =>
        new Date(a.scheduled_at).getTime() - new Date(b.scheduled_at).getTime()
    )
);

const recentBookings = computed(() =>
  bookings.value
    .filter((b) => b.status === "completed")
    .sort(
      (a, b) =>
        new Date(b.scheduled_at).getTime() - new Date(a.scheduled_at).getTime()
    )
);

const formatCurrency = (amount: number) => {
  return new Intl.NumberFormat("vi-VN", {
    style: "currency",
    currency: "VND",
  }).format(amount);
};

const formatDateTime = (dateString: string) => {
  return new Date(dateString).toLocaleString("vi-VN", {
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
    hour: "2-digit",
    minute: "2-digit",
  });
};

const getStatusClass = (status: string) => {
  const classes: Record<string, string> = {
    completed: "bg-green-100 text-green-800",
    pending: "bg-yellow-100 text-yellow-800",
    confirmed: "bg-blue-100 text-blue-800",
    cancelled: "bg-red-100 text-red-800",
  };
  return classes[status] || "bg-gray-100 text-gray-800";
};

const confirmBooking = async (bookingId: number) => {
  try {
    const token = localStorage.getItem("auth_token");
    const headers = { Authorization: `Bearer ${token}` };

    await axios.put(
      `http://localhost:8080/api/bookings/${bookingId}/confirm`,
      {},
      { headers }
    );

    // Update local state
    const booking = bookings.value.find((b) => b.id === bookingId);
    if (booking) {
      booking.status = "confirmed";
    }

    info("Đã xác nhận lớp học", "Lớp học đã được xác nhận thành công");
  } catch (error) {
    console.error("Error confirming booking:", error);
  }
};

const completeBooking = async (bookingId: number) => {
  try {
    const token = localStorage.getItem("auth_token");
    const headers = { Authorization: `Bearer ${token}` };

    await axios.put(
      `http://localhost:8080/api/bookings/${bookingId}/complete`,
      {},
      { headers }
    );

    // Update local state
    const booking = bookings.value.find((b) => b.id === bookingId);
    if (booking) {
      booking.status = "completed";
    }

    info("Đã hoàn thành lớp học", "Lớp học đã được hoàn thành thành công");
  } catch (error) {
    console.error("Error completing booking:", error);
  }
};

const cancelBooking = async (bookingId: number) => {
  try {
    const token = localStorage.getItem("auth_token");
    const headers = { Authorization: `Bearer ${token}` };

    await axios.post(
      `http://localhost:8080/api/bookings/${bookingId}/cancel`,
      {},
      { headers }
    );

    // Update local state
    const booking = bookings.value.find((b) => b.id === bookingId);
    if (booking) {
      booking.status = "cancelled";
    }

    info("Đã hủy lớp học", "Lớp học đã được hủy");
  } catch (error) {
    console.error("Error cancelling booking:", error);
  }
};

const fetchBookings = async () => {
  try {
    const token = localStorage.getItem("auth_token");
    const headers = { Authorization: `Bearer ${token}` };

    const response = await axios.get(
      "http://localhost:8080/api/teacher/bookings",
      { headers }
    );

    bookings.value = response.data;
  } catch (error) {
    console.error("Error fetching bookings:", error);
  }
};

onMounted(() => {
  fetchBookings();
  document.title = "Teacher Dashboard | Telesa English";
});
</script>

<style scoped>
.metric-card {
  @apply bg-white p-6 rounded-lg shadow-sm border border-gray-200;
}

.card {
  @apply bg-white p-6 rounded-lg shadow-sm border border-gray-200;
}

.status-badge {
  @apply px-2 py-1 text-xs font-medium rounded-full;
}
</style>
