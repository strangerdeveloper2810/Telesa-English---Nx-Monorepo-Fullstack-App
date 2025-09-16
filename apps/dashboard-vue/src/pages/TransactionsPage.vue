<template>
  <AdminLayout>
    <h2 class="text-xl font-semibold mb-4">Giao dịch</h2>
    <div class="bg-white border rounded-lg p-4">
      <div v-if="loading" class="space-y-3">
        <div
          v-for="i in 8"
          :key="i"
          class="h-10 bg-gray-100 rounded animate-pulse"
        ></div>
      </div>
      <div v-else class="overflow-x-auto">
        <table class="w-full">
          <thead>
            <tr class="border-b">
              <th class="text-left py-3 px-4">Học viên</th>
              <th class="text-left py-3 px-4">Khóa học</th>
              <th class="text-left py-3 px-4">Giá</th>
              <th class="text-left py-3 px-4">Trạng thái</th>
              <th class="text-left py-3 px-4">Ngày</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="tx in items" :key="tx.id" class="border-b">
              <td class="py-3 px-4">{{ tx.student?.name || "Unknown" }}</td>
              <td class="py-3 px-4">{{ tx.course?.title }}</td>
              <td class="py-3 px-4">{{ currency(tx.price) }}</td>
              <td class="py-3 px-4">
                <span :class="status(tx.status)" class="status-badge">{{
                  tx.status
                }}</span>
              </td>
              <td class="py-3 px-4">
                {{ new Date(tx.created_at).toLocaleString("vi-VN") }}
              </td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>
  </AdminLayout>
</template>

<script setup lang="ts">
import { ref, onMounted } from "vue";
import api from "../services/http";
import AdminLayout from "../layouts/AdminLayout.vue";

const items = ref<any[]>([]);
const loading = ref(true);

const currency = (v: number) =>
  new Intl.NumberFormat("vi-VN", { style: "currency", currency: "VND" }).format(
    v
  );
const status = (s: string) =>
  ({
    completed: "status-success",
    pending: "status-pending",
    confirmed: "status-confirmed",
    cancelled: "status-cancelled",
  })[s] || "bg-gray-100 text-gray-800";

const load = async () => {
  const { data } = await api.get("/admin/transactions");
  items.value = data.data || [];
  loading.value = false;
};

onMounted(load);
onMounted(() => {
  document.title = "Giao dịch | Telesa English";
});
</script>
