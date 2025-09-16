<template>
  <AdminLayout>
    <h2 class="text-xl font-semibold mb-4">Tài liệu</h2>
    <div class="bg-white border rounded-lg p-6 text-gray-600">
      <ul class="list-disc pl-6 space-y-2">
        <li v-for="d in docs" :key="d.id">
          <a
            :href="d.url"
            target="_blank"
            class="text-[#9C0059] hover:underline"
            >{{ d.title }}</a
          >
        </li>
      </ul>
    </div>
  </AdminLayout>
</template>

<script setup lang="ts">
import { ref, onMounted } from "vue";
import AdminLayout from "../layouts/AdminLayout.vue";
import api from "../services/http";

const docs = ref<any[]>([]);
const load = async () => {
  const { data } = await api.get("/documents");
  docs.value = data;
};
onMounted(load);
onMounted(() => {
  document.title = "Tài liệu | Telesa English";
});
</script>
