<template>
  <AdminLayout>
    <h2 class="text-xl font-semibold mb-4">Thông báo</h2>
    <div class="bg-white border rounded-lg p-4 space-y-3">
      <div v-if="loading" class="space-y-3">
        <div
          v-for="i in 5"
          :key="i"
          class="h-16 bg-gray-100 rounded animate-pulse"
        ></div>
      </div>
      <div
        v-else
        v-for="n in items"
        :key="n.id"
        class="flex items-start space-x-3 p-3 rounded-lg border"
      >
        <div
          class="w-8 h-8 bg-gray-200 rounded-full flex items-center justify-center"
        >
          <span class="text-gray-600 text-xs font-medium">{{
            n.title?.charAt(0) || "N"
          }}</span>
        </div>
        <div class="flex-1">
          <p class="font-medium text-gray-900">{{ n.title }}</p>
          <p class="text-sm text-gray-600">{{ n.body }}</p>
          <p class="text-xs text-gray-500 mt-1">
            {{ new Date(n.created_at).toLocaleString("vi-VN") }}
          </p>
        </div>
        <button class="btn-secondary" @click="markRead(n.id)" v-if="!n.is_read">
          Đánh dấu đã đọc
        </button>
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

const load = async () => {
  const { data } = await api.get("/notifications");
  items.value = data;
  loading.value = false;
};

const markRead = async (id: number) => {
  await api.post(`/notifications/${id}/read`);
  items.value = items.value.map((n) =>
    n.id === id ? { ...n, is_read: true } : n
  );
};

onMounted(load);
onMounted(() => {
  document.title = "Thông báo | Telesa English";
});
</script>
