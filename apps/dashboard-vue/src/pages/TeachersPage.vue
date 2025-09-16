<template>
  <AdminLayout>
    <h2 class="text-xl font-semibold mb-4">Giáo viên</h2>
    <div class="bg-white border rounded-lg p-4">
      <div class="flex justify-between items-center mb-4">
        <input
          v-model="query"
          class="input-field max-w-sm"
          placeholder="Tìm giáo viên"
        />
      </div>
      <div v-if="loading" class="space-y-3">
        <div class="h-10 bg-gray-100 rounded animate-pulse"></div>
        <div class="h-10 bg-gray-100 rounded animate-pulse"></div>
        <div class="h-10 bg-gray-100 rounded animate-pulse"></div>
      </div>
      <div v-else class="overflow-x-auto">
        <table class="w-full">
          <thead>
            <tr class="border-b">
              <th class="text-left py-3 px-4">Tên</th>
              <th class="text-left py-3 px-4">Chuyên môn</th>
              <th class="text-left py-3 px-4">Rating</th>
              <th class="text-left py-3 px-4">Action</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="t in filtered" :key="t.id" class="border-b">
              <td class="py-3 px-4 font-medium">{{ t.user.name }}</td>
              <td class="py-3 px-4">{{ asSpec(t.specialization) }}</td>
              <td class="py-3 px-4">{{ t.rating }} ({{ t.total_reviews }})</td>
              <td class="py-3 px-4">
                <button class="btn-primary" @click="openTimeslots(t)">
                  Timeslots
                </button>
              </td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>

    <div
      v-if="show"
      class="fixed inset-0 bg-black/40 flex items-center justify-center"
    >
      <div class="bg-white rounded-lg w-full max-w-lg p-6">
        <div class="flex justify-between items-center mb-4">
          <h3 class="text-lg font-semibold">
            Timeslots - {{ current?.user.name }}
          </h3>
          <button class="btn-secondary" @click="show = false">Đóng</button>
        </div>
        <ul class="list-disc pl-6 space-y-1">
          <li v-for="s in timeslots" :key="s">{{ s }}</li>
        </ul>
      </div>
    </div>
  </AdminLayout>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from "vue";
import api from "../services/http";
import AdminLayout from "../layouts/AdminLayout.vue";

type Teacher = any;

const items = ref<Teacher[]>([]);
const query = ref("");
const show = ref(false);
const current = ref<Teacher | null>(null);
const timeslots = ref<string[]>([]);
const loading = ref(true);

const filtered = computed(() =>
  items.value.filter((t) =>
    t.user.name.toLowerCase().includes(query.value.toLowerCase())
  )
);

const asSpec = (s: any) => (Array.isArray(s) ? s.join(", ") : s);

const load = async () => {
  loading.value = true;
  try {
    const { data } = await api.get("/teachers");
    items.value = data;
  } finally {
    loading.value = false;
  }
};

const openTimeslots = async (t: Teacher) => {
  current.value = t;
  show.value = true;
  const { data } = await api.get(`/teachers/${t.id}/timeslots`);
  timeslots.value = data;
};

onMounted(load);
onMounted(() => {
  document.title = "Giáo viên | Telesa English";
});
</script>
