<template>
  <AdminLayout>
    <h2 class="text-xl font-semibold mb-4">Chứng chỉ</h2>
    <div class="bg-white border rounded-lg p-6 text-gray-600">
      <div class="overflow-x-auto">
        <table class="w-full">
          <thead>
            <tr class="border-b">
              <th class="text-left py-3 px-4">Tên chứng chỉ</th>
              <th class="text-left py-3 px-4">Học viên</th>
              <th class="text-left py-3 px-4">Ngày cấp</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="c in certs" :key="c.id" class="border-b">
              <td class="py-3 px-4">{{ c.name }}</td>
              <td class="py-3 px-4">{{ c.student }}</td>
              <td class="py-3 px-4">
                {{ new Date(c.issued_at).toLocaleString("vi-VN") }}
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
import AdminLayout from "../layouts/AdminLayout.vue";
import api from "../services/http";

const certs = ref<any[]>([]);
const load = async () => {
  const { data } = await api.get("/certificates");
  certs.value = data;
};
onMounted(load);
onMounted(() => {
  document.title = "Chứng chỉ | Telesa English";
});
</script>
