<template>
  <AdminLayout>
    <h2 class="text-xl font-semibold mb-4">Học viên</h2>
    <div class="bg-white border rounded-lg p-6 text-gray-600">
      <div class="overflow-x-auto">
        <table class="w-full">
          <thead>
            <tr class="border-b">
              <th class="text-left py-3 px-4">Tên</th>
              <th class="text-left py-3 px-4">Email</th>
              <th class="text-left py-3 px-4">Ngày tạo</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="s in students" :key="s.id" class="border-b">
              <td class="py-3 px-4">{{ s.name }}</td>
              <td class="py-3 px-4">{{ s.email }}</td>
              <td class="py-3 px-4">
                {{ new Date(s.created_at).toLocaleString("vi-VN") }}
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

const students = ref<any[]>([]);

const load = async () => {
  const { data } = await api.get("/students");
  students.value = data.data || [];
};

onMounted(load);
onMounted(() => {
  document.title = "Học viên | Telesa English";
});
</script>
