<template>
  <AdminLayout>
    <!-- KPI Cards -->
    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
      <div class="metric-card">
        <div class="flex items-center justify-between">
          <div>
            <p class="text-sm font-medium text-gray-500 mb-1">
              Tổng số học viên
            </p>
            <p class="text-3xl font-bold text-gray-900">72,056</p>
            <div class="flex items-center mt-1">
              <svg
                class="w-4 h-4 text-green-500 mr-1"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path
                  stroke-linecap="round"
                  stroke-linejoin="round"
                  stroke-width="2"
                  d="M13 7h8m0 0v8m0-8l-8 8-4-4-6 6"
                ></path>
              </svg>
              <span class="text-sm text-green-600 font-medium">+12.05%</span>
            </div>
          </div>
          <div
            class="w-16 h-16 bg-gradient-to-r from-[#FF4FA3] to-[#9C0059] rounded-lg flex items-center justify-center"
          >
            <svg
              class="w-8 h-8 text-white"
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
          </div>
        </div>
      </div>

      <div class="metric-card">
        <div class="flex items-center justify-between">
          <div>
            <p class="text-sm font-medium text-gray-500 mb-1">
              Số lượng khóa học
            </p>
            <p class="text-3xl font-bold text-gray-900">12,056</p>
            <div class="flex items-center mt-1">
              <svg
                class="w-4 h-4 text-red-500 mr-1"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path
                  stroke-linecap="round"
                  stroke-linejoin="round"
                  stroke-width="2"
                  d="M13 7h8m0 0v8m0-8l-8 8-4-4-6 6"
                ></path>
              </svg>
              <span class="text-sm text-red-600 font-medium">-12.25%</span>
            </div>
          </div>
          <div
            class="w-16 h-16 bg-gradient-to-r from-[#2A74E4] to-[#1E5BB8] rounded-lg flex items-center justify-center"
          >
            <svg
              class="w-8 h-8 text-white"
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
            <p class="text-sm font-medium text-gray-500 mb-1">Số lượng video</p>
            <p class="text-3xl font-bold text-gray-900">31,056</p>
            <div class="flex items-center mt-1">
              <svg
                class="w-4 h-4 text-green-500 mr-1"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path
                  stroke-linecap="round"
                  stroke-linejoin="round"
                  stroke-width="2"
                  d="M13 7h8m0 0v8m0-8l-8 8-4-4-6 6"
                ></path>
              </svg>
              <span class="text-sm text-green-600 font-medium">+25.21%</span>
            </div>
          </div>
          <div
            class="w-16 h-16 bg-gradient-to-r from-[#FF4FA3] to-[#E63E8A] rounded-lg flex items-center justify-center"
          >
            <svg
              class="w-8 h-8 text-white"
              fill="none"
              stroke="currentColor"
              viewBox="0 0 24 24"
            >
              <path
                stroke-linecap="round"
                stroke-linejoin="round"
                stroke-width="2"
                d="M14.828 14.828a4 4 0 01-5.656 0M9 10h1m4 0h1m-6 4h1m4 0h1m-6-8h8a2 2 0 012 2v8a2 2 0 01-2 2H8a2 2 0 01-2-2V8a2 2 0 012-2z"
              ></path>
            </svg>
          </div>
        </div>
      </div>

      <div class="metric-card">
        <div class="flex items-center justify-between">
          <div>
            <p class="text-sm font-medium text-gray-500 mb-1">Tổng doanh thu</p>
            <p class="text-3xl font-bold text-gray-900">$8,05,056</p>
            <div class="flex items-center mt-1">
              <svg
                class="w-4 h-4 text-green-500 mr-1"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path
                  stroke-linecap="round"
                  stroke-linejoin="round"
                  stroke-width="2"
                  d="M13 7h8m0 0v8m0-8l-8 8-4-4-6 6"
                ></path>
              </svg>
              <span class="text-sm text-green-600 font-medium">+25.21%</span>
            </div>
          </div>
          <div
            class="w-16 h-16 bg-gradient-to-r from-[#22C55E] to-[#1A9F4A] rounded-lg flex items-center justify-center"
          >
            <svg
              class="w-8 h-8 text-white"
              fill="none"
              stroke="currentColor"
              viewBox="0 0 24 24"
            >
              <path
                stroke-linecap="round"
                stroke-linejoin="round"
                stroke-width="2"
                d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1"
              ></path>
            </svg>
          </div>
        </div>
      </div>
    </div>

    <!-- Revenue Overview Section -->
    <div class="grid grid-cols-1 lg:grid-cols-2 gap-6 mb-8">
      <!-- Revenue Line Chart -->
      <div class="card">
        <div class="flex items-center justify-between mb-4">
          <h3 class="text-lg font-semibold text-gray-900">
            Tổng quan doanh thu
          </h3>
          <div class="flex items-center space-x-2">
            <span class="text-sm text-green-600 font-medium">23.5%</span>
            <div class="flex items-center space-x-1">
              <svg
                class="w-4 h-4 text-gray-400"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path
                  stroke-linecap="round"
                  stroke-linejoin="round"
                  stroke-width="2"
                  d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"
                ></path>
              </svg>
              <span class="text-sm text-gray-500">T3/2025-T9/2025</span>
            </div>
          </div>
        </div>
        <div class="h-64">
          <canvas ref="revenueChart" class="w-full h-full"></canvas>
        </div>
      </div>

      <!-- Revenue Pie Chart -->
      <div class="card">
        <div class="flex items-center justify-between mb-4">
          <h3 class="text-lg font-semibold text-gray-900">
            Doanh thu theo nguồn
          </h3>
        </div>
        <div class="h-64 flex items-center justify-center">
          <canvas ref="revenuePieChart" class="w-full h-full"></canvas>
        </div>
      </div>
    </div>

    <!-- Student Management Section -->
    <div class="grid grid-cols-1 lg:grid-cols-2 gap-6 mb-8">
      <!-- Student Registration Chart -->
      <div class="card">
        <div class="flex items-center justify-between mb-4">
          <h3 class="text-lg font-semibold text-gray-900">Quản lý học viên</h3>
          <div class="flex items-center space-x-2">
            <span class="text-sm text-red-600 font-medium">3.5%</span>
            <div class="flex items-center space-x-1">
              <svg
                class="w-4 h-4 text-gray-400"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path
                  stroke-linecap="round"
                  stroke-linejoin="round"
                  stroke-width="2"
                  d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"
                ></path>
              </svg>
              <span class="text-sm text-gray-500">T3/2025-T9/2025</span>
            </div>
          </div>
        </div>
        <div class="h-64">
          <canvas ref="studentChart" class="w-full h-full"></canvas>
        </div>
      </div>

      <!-- Student Funnel Chart -->
      <div class="card">
        <div class="flex items-center justify-between mb-4">
          <h3 class="text-lg font-semibold text-gray-900">Phễu học viên</h3>
        </div>
        <div class="grid grid-cols-1 lg:grid-cols-3 gap-8 items-center">
          <!-- Funnel -->
          <div class="col-span-2">
            <VChart :option="funnelOption" autoresize style="height: 340px" />
          </div>
          <!-- Right labels -->
          <div class="space-y-10">
            <div class="flex items-center">
              <svg
                class="w-6 h-6 text-[#9C0059] mr-3"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path
                  stroke-linecap="round"
                  stroke-linejoin="round"
                  stroke-width="2"
                  d="M13 5l7 7-7 7"
                ></path>
              </svg>
              <div class="text-[#9C0059]">
                <p class="font-semibold">Tỷ lệ tải App</p>
                <p class="font-extrabold text-lg">85%</p>
              </div>
            </div>
            <div class="flex items-center">
              <svg
                class="w-6 h-6 text-[#FF4FA3] mr-3"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path
                  stroke-linecap="round"
                  stroke-linejoin="round"
                  stroke-width="2"
                  d="M13 5l7 7-7 7"
                ></path>
              </svg>
              <div class="text-[#FF4FA3]">
                <p class="font-semibold">Tỷ lệ chuyển đổi (Mua khóa học)</p>
                <p class="font-extrabold text-lg">30%</p>
              </div>
            </div>
            <div class="flex items-center">
              <svg
                class="w-6 h-6 text-[#22C55E] mr-3"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path
                  stroke-linecap="round"
                  stroke-linejoin="round"
                  stroke-width="2"
                  d="M13 5l7 7-7 7"
                ></path>
              </svg>
              <div class="text-[#22C55E]">
                <p class="font-semibold">Tỷ lệ chuyển đổi (Đăng ký học 1-1)</p>
                <p class="font-extrabold text-lg">33.3%</p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- Teacher Management Section -->
    <div class="mb-8">
      <div class="flex items-center justify-between mb-6">
        <h3 class="text-xl font-semibold text-gray-900">Quản lý giáo viên</h3>
        <div class="flex items-center space-x-1">
          <svg
            class="w-4 h-4 text-gray-400"
            fill="none"
            stroke="currentColor"
            viewBox="0 0 24 24"
          >
            <path
              stroke-linecap="round"
              stroke-linejoin="round"
              stroke-width="2"
              d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"
            ></path>
          </svg>
          <span class="text-sm text-gray-500">T9/2025</span>
        </div>
      </div>

      <!-- Teacher Summary Cards -->
      <div class="grid grid-cols-1 md:grid-cols-4 gap-4 mb-6">
        <div class="metric-card">
          <div class="flex items-center justify-between">
            <div>
              <p class="text-sm font-medium text-gray-500">Tổng số giáo viên</p>
              <p class="text-2xl font-bold text-gray-900">72</p>
            </div>
            <div
              class="w-12 h-12 bg-[#FF4FA3] rounded-lg flex items-center justify-center"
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
                  d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197m13.5-9a2.5 2.5 0 11-5 0 2.5 2.5 0 015 0z"
                ></path>
              </svg>
            </div>
          </div>
        </div>
        <div class="metric-card">
          <div class="flex items-center justify-between">
            <div>
              <p class="text-sm font-medium text-gray-500">
                Tổng thời gian dạy
              </p>
              <p class="text-2xl font-bold text-gray-900">500</p>
            </div>
            <div
              class="w-12 h-12 bg-[#9C0059] rounded-lg flex items-center justify-center"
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
              <p class="text-sm font-medium text-gray-500">Rating trung bình</p>
              <p class="text-2xl font-bold text-gray-900">4.2</p>
            </div>
            <div
              class="w-12 h-12 bg-[#2A74E4] rounded-lg flex items-center justify-center"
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
        <div class="metric-card">
          <div class="flex items-center justify-between">
            <div>
              <p class="text-sm font-medium text-gray-500">
                Lớp học đã hoàn thành
              </p>
              <p class="text-2xl font-bold text-gray-900">50</p>
            </div>
            <div
              class="w-12 h-12 bg-[#22C55E] rounded-lg flex items-center justify-center"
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
      </div>

      <!-- Teacher List Table -->
      <div class="card">
        <div class="flex items-center justify-between mb-4">
          <h3 class="text-lg font-semibold text-gray-900">
            Danh sách giáo viên
          </h3>
          <button
            class="text-[#9C0059] hover:text-[#8A004F] font-medium text-sm"
          >
            Xem tất cả
          </button>
        </div>
        <div class="overflow-x-auto">
          <table class="w-full">
            <thead>
              <tr class="border-b">
                <th class="text-left py-3 px-4 font-medium text-gray-600">
                  Giáo viên
                </th>
                <th class="text-left py-3 px-4 font-medium text-gray-600">
                  Kỹ năng
                </th>
                <th class="text-left py-3 px-4 font-medium text-gray-600">
                  Số giờ dạy/tuần
                </th>
                <th class="text-left py-3 px-4 font-medium text-gray-600">
                  Rating
                </th>
                <th class="text-left py-3 px-4 font-medium text-gray-600">
                  Status
                </th>
              </tr>
            </thead>
            <tbody>
              <tr
                v-for="teacher in teacherPerformance.slice(0, 4)"
                :key="teacher.id"
                class="border-b"
              >
                <td class="py-3 px-4">
                  <div class="flex items-center space-x-3">
                    <div
                      class="w-10 h-10 bg-gray-200 rounded-full flex items-center justify-center"
                    >
                      <span class="text-gray-600 text-sm font-medium">{{
                        teacher.user.name.charAt(0)
                      }}</span>
                    </div>
                    <div>
                      <p class="font-medium text-gray-900">
                        {{ teacher.user.name }}
                      </p>
                      <p class="text-sm text-gray-500">User ID: #54124</p>
                    </div>
                  </div>
                </td>
                <td class="py-3 px-4">
                  <p class="text-sm text-gray-900">
                    {{
                      Array.isArray(teacher.specialization)
                        ? teacher.specialization.join(", ")
                        : teacher.specialization
                    }}
                  </p>
                </td>
                <td class="py-3 px-4">
                  <p class="text-sm text-gray-900">
                    {{ Math.floor(Math.random() * 20) + 30 }}
                  </p>
                </td>
                <td class="py-3 px-4">
                  <p class="text-sm text-gray-900">{{ teacher.rating }}</p>
                </td>
                <td class="py-3 px-4">
                  <span
                    :class="
                      Math.random() > 0.5 ? 'status-success' : 'status-pending'
                    "
                    class="status-badge"
                  >
                    {{ Math.random() > 0.5 ? "Online" : "Offline" }}
                  </span>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>

    <!-- Transaction Management Section -->
    <div class="card">
      <div class="flex items-center justify-between mb-4">
        <h3 class="text-lg font-semibold text-gray-900">Quản lý giao dịch</h3>
        <button class="text-[#9C0059] hover:text-[#8A004F] font-medium text-sm">
          Xem tất cả
        </button>
      </div>
      <div class="overflow-x-auto">
        <table class="w-full">
          <thead>
            <tr class="border-b">
              <th class="text-left py-3 px-4 font-medium text-gray-600">
                Customer Name
              </th>
              <th class="text-left py-3 px-4 font-medium text-gray-600">
                Course
              </th>
              <th class="text-left py-3 px-4 font-medium text-gray-600">
                Price
              </th>
              <th class="text-left py-3 px-4 font-medium text-gray-600">
                Payment Methods
              </th>
              <th class="text-left py-3 px-4 font-medium text-gray-600">
                Status
              </th>
              <th class="text-left py-3 px-4 font-medium text-gray-600">
                Action
              </th>
            </tr>
          </thead>
          <tbody>
            <tr
              v-for="transaction in transactions.data.slice(0, 4)"
              :key="transaction.id"
              class="border-b"
            >
              <td class="py-3 px-4">
                <div class="flex items-center space-x-3">
                  <div
                    class="w-10 h-10 bg-gray-200 rounded-full flex items-center justify-center"
                  >
                    <span class="text-gray-600 text-sm font-medium">{{
                      transaction.student?.name?.charAt(0) || "S"
                    }}</span>
                  </div>
                  <div>
                    <p class="font-medium text-gray-900">
                      {{ transaction.student?.name || "Unknown" }}
                    </p>
                    <p class="text-sm text-gray-500">User ID: #54124</p>
                  </div>
                </div>
              </td>
              <td class="py-3 px-4">
                <p class="text-sm text-gray-900">
                  {{ transaction.course?.title || "Course" }}
                </p>
              </td>
              <td class="py-3 px-4">
                <p class="text-sm text-gray-900">
                  {{ formatCurrency(transaction.price) }}
                </p>
              </td>
              <td class="py-3 px-4">
                <div class="flex items-center space-x-2">
                  <div
                    class="w-6 h-4 bg-red-500 rounded flex items-center justify-center"
                  >
                    <span class="text-white text-xs">****</span>
                  </div>
                  <span class="text-sm text-gray-900">1264</span>
                </div>
              </td>
              <td class="py-3 px-4">
                <span
                  :class="getStatusClass(transaction.status)"
                  class="status-badge"
                  >{{ transaction.status }}</span
                >
              </td>
              <td class="py-3 px-4">
                <div class="flex space-x-2">
                  <button class="p-1 hover:bg-gray-100 rounded">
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
                        d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"
                      ></path>
                      <path
                        stroke-linecap="round"
                        stroke-linejoin="round"
                        stroke-width="2"
                        d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"
                      ></path>
                    </svg>
                  </button>
                  <button class="p-1 hover:bg-gray-100 rounded">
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
                        d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"
                      ></path>
                    </svg>
                  </button>
                  <button class="p-1 hover:bg-gray-100 rounded">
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
                        d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"
                      ></path>
                    </svg>
                  </button>
                </div>
              </td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- Pagination -->
      <div
        class="flex items-center justify-between mt-6 pt-4 border-t border-gray-200"
      >
        <p class="text-sm text-gray-700">Showing 1 to 10 of 97 results</p>
        <div class="flex items-center space-x-2">
          <button
            class="px-3 py-1 text-sm border border-gray-300 rounded hover:bg-gray-50"
          >
            &lt;
          </button>
          <button class="px-3 py-1 text-sm bg-[#9C0059] text-white rounded">
            1
          </button>
          <button
            class="px-3 py-1 text-sm border border-gray-300 rounded hover:bg-gray-50"
          >
            2
          </button>
          <button
            class="px-3 py-1 text-sm border border-gray-300 rounded hover:bg-gray-50"
          >
            3
          </button>
          <button
            class="px-3 py-1 text-sm border border-gray-300 rounded hover:bg-gray-50"
          >
            4
          </button>
          <span class="px-2 text-sm text-gray-500">...</span>
          <button
            class="px-3 py-1 text-sm border border-gray-300 rounded hover:bg-gray-50"
          >
            20
          </button>
          <button
            class="px-3 py-1 text-sm border border-gray-300 rounded hover:bg-gray-50"
          >
            21
          </button>
          <button
            class="px-3 py-1 text-sm border border-gray-300 rounded hover:bg-gray-50"
          >
            &gt;
          </button>
        </div>
      </div>
    </div>
  </AdminLayout>
</template>

<script setup lang="ts">
import { ref, onMounted, nextTick } from "vue";
import axios from "axios";
import Chart from "chart.js/auto";
import AdminLayout from "../../layouts/AdminLayout.vue";
import VChart from "vue-echarts";
import * as echarts from "echarts/core";
import { FunnelChart } from "echarts/charts";
import {
  TooltipComponent,
  LegendComponent,
  TitleComponent,
  GraphicComponent,
} from "echarts/components";
import { CanvasRenderer } from "echarts/renderers";
import type {
  Revenue,
  Teacher,
  Transaction,
  MonthlyBreakdown,
} from "../../types";

// Register ECharts modules
echarts.use([
  FunnelChart,
  TooltipComponent,
  LegendComponent,
  TitleComponent,
  GraphicComponent,
  CanvasRenderer,
]);

const revenueChart = ref<HTMLCanvasElement>();
const revenuePieChart = ref<HTMLCanvasElement>();
const studentChart = ref<HTMLCanvasElement>();

// Funnel chart option
const funnelOption = ref({
  tooltip: {
    trigger: "item",
    formatter: ({ name, value }: any) => `${name}: ${value}`,
  },
  legend: { show: false },
  graphic: [
    {
      type: "ellipse",
      left: "center",
      top: 42,
      shape: { cx: 0, cy: 0, rx: 260, ry: 18 },
      style: { fill: "#EED5E3", opacity: 0.6 },
    },
  ],
  series: [
    {
      type: "funnel",
      left: "7%",
      top: 20,
      bottom: 20,
      width: "68%",
      min: 0,
      max: 1000,
      minSize: "20%",
      maxSize: "96%",
      sort: "descending",
      gap: 10,
      label: {
        show: true,
        position: "inside",
        color: "#fff",
        fontWeight: 700,
        fontSize: 18,
        formatter: ({ name, value }: any) => `${value} ${name}`,
      },
      labelLine: { show: false },
      itemStyle: {
        borderColor: "#fff",
        borderWidth: 6,
        shadowColor: "rgba(0,0,0,0.12)",
        shadowBlur: 12,
      },
      data: [
        {
          value: 1000,
          name: "Đang tư vấn",
          itemStyle: {
            color: new (echarts as any).graphic.LinearGradient(0, 0, 0, 1, [
              { offset: 0, color: "#B3126F" },
              { offset: 1, color: "#8C0A57" },
            ]),
          },
        },
        {
          value: 850,
          name: "Tải app",
          itemStyle: {
            color: new (echarts as any).graphic.LinearGradient(0, 0, 0, 1, [
              { offset: 0, color: "#FF64B2" },
              { offset: 1, color: "#FF429E" },
            ]),
          },
        },
        {
          value: 300,
          name: "Mua khóa học",
          itemStyle: {
            color: new (echarts as any).graphic.LinearGradient(0, 0, 0, 1, [
              { offset: 0, color: "#3B82F6" },
              { offset: 1, color: "#2563EB" },
            ]),
          },
        },
        {
          value: 100,
          name: "Học 1-1",
          itemStyle: {
            color: new (echarts as any).graphic.LinearGradient(0, 0, 0, 1, [
              { offset: 0, color: "#34D399" },
              { offset: 1, color: "#22C55E" },
            ]),
          },
        },
      ],
    },
  ],
});

const revenue = ref<Revenue>({
  total_revenue: 0,
  this_month_revenue: 0,
  monthly_breakdown: [],
});

const teachers = ref<any[]>([]);
const courses = ref<any[]>([]);
const teacherPerformance = ref<Teacher[]>([]);
const transactions = ref<{ data: Transaction[] }>({ data: [] });

const formatCurrency = (amount: number) => {
  return new Intl.NumberFormat("vi-VN", {
    style: "currency",
    currency: "VND",
  }).format(amount);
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

const fetchData = async () => {
  const token = localStorage.getItem("auth_token");
  const headers = { Authorization: `Bearer ${token}` };

  try {
    // Fetch revenue data
    const revenueResponse = await axios.get(
      "http://localhost:8080/api/admin/metrics/revenue",
      { headers }
    );
    revenue.value = revenueResponse.data;

    // Fetch teacher performance
    const performanceResponse = await axios.get(
      "http://localhost:8080/api/admin/metrics/teacher-performance",
      { headers }
    );
    teacherPerformance.value = performanceResponse.data;

    // Fetch transactions
    const transactionsResponse = await axios.get(
      "http://localhost:8080/api/admin/transactions",
      { headers }
    );
    transactions.value = transactionsResponse.data;

    // Fetch teachers
    const teachersResponse = await axios.get(
      "http://localhost:8080/api/teachers",
      { headers }
    );
    teachers.value = teachersResponse.data;

    // Fetch courses
    const coursesResponse = await axios.get(
      "http://localhost:8080/api/courses",
      { headers }
    );
    courses.value = coursesResponse.data;

    // Initialize chart after data is loaded
    await nextTick();
    initRevenueChart();
    initRevenuePieChart();
    initStudentChart();
  } catch (error) {
    console.error("Error fetching data:", error);
  }
};

const initRevenueChart = () => {
  if (!revenueChart.value || !revenue.value.monthly_breakdown.length) return;

  const ctx = revenueChart.value.getContext("2d");
  if (!ctx) return;

  const monthlyData = revenue.value.monthly_breakdown.map((item) => ({
    month: item.month,
    revenue: parseFloat(item.total_revenue),
  }));

  new Chart(ctx, {
    type: "line",
    data: {
      labels: monthlyData.map((item) => item.month),
      datasets: [
        {
          label: "Doanh thu",
          data: monthlyData.map((item) => item.revenue),
          borderColor: "#9C0059",
          backgroundColor: (ctx) => {
            const g = ctx.chart.ctx.createLinearGradient(0, 0, 0, 260);
            g.addColorStop(0, "rgba(156, 0, 89, 0.25)");
            g.addColorStop(1, "rgba(156, 0, 89, 0.03)");
            return g;
          },
          borderWidth: 3,
          fill: true,
          tension: 0.4,
          pointRadius: 4,
          pointHoverRadius: 6,
          pointBackgroundColor: "#9C0059",
          pointBorderColor: "#fff",
          pointBorderWidth: 2,
        },
      ],
    },
    options: {
      responsive: true,
      maintainAspectRatio: false,
      plugins: {
        legend: {
          display: false,
        },
      },
      scales: {
        y: {
          beginAtZero: true,
          grid: { color: "rgba(0,0,0,0.05)" },
          ticks: {
            callback: function (value: string | number) {
              return new Intl.NumberFormat("vi-VN", {
                style: "currency",
                currency: "VND",
                minimumFractionDigits: 0,
              }).format(Number(value));
            },
          },
        },
        x: { grid: { display: false } },
      },
    },
  });
};

const initRevenuePieChart = () => {
  if (!revenuePieChart.value) return;
  const ctx = revenuePieChart.value.getContext("2d");
  if (!ctx) return;

  const labels = ["Khóa học Online", "Dịch vụ 1-1", "Subscription"];
  const data = [55, 30, 15];

  new Chart(ctx, {
    type: "pie",
    data: {
      labels,
      datasets: [
        {
          data,
          backgroundColor: ["#9C0059", "#FF4FA3", "#FFA94D"],
          borderColor: "#fff",
          borderWidth: 2,
        },
      ],
    },
    options: {
      plugins: {
        legend: { position: "right", labels: { usePointStyle: true } },
        tooltip: {
          callbacks: { label: (ctx) => `${ctx.label}: ${ctx.parsed}%` },
        },
      },
      responsive: true,
      maintainAspectRatio: false,
    },
  });
};

const initStudentChart = () => {
  if (!studentChart.value) return;
  const ctx = studentChart.value.getContext("2d");
  if (!ctx) return;

  const labels = ["T3", "T4", "T5", "T6", "T7", "T8", "T9"];
  const data = [320, 300, 280, 550, 480, 360, 340];

  new Chart(ctx, {
    type: "line",
    data: {
      labels,
      datasets: [
        {
          label: "Học viên đăng ký",
          data,
          borderColor: "#9C0059",
          backgroundColor: "rgba(156,0,89,0.15)",
          borderWidth: 3,
          fill: true,
          tension: 0.45,
          pointRadius: 4,
          pointHoverRadius: 6,
          pointBackgroundColor: "#9C0059",
          pointBorderColor: "#fff",
          pointBorderWidth: 2,
        },
      ],
    },
    options: {
      responsive: true,
      maintainAspectRatio: false,
      plugins: { legend: { display: false } },
      scales: {
        y: { beginAtZero: true, grid: { color: "rgba(0,0,0,0.05)" } },
        x: { grid: { display: false } },
      },
    },
  });
};

onMounted(() => {
  fetchData();
  document.title = "Dashboard | Telesa English";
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

.status-success {
  @apply bg-green-100 text-green-800;
}

.status-pending {
  @apply bg-yellow-100 text-yellow-800;
}
</style>
