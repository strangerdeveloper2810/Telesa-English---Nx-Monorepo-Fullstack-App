<template>
  <AdminLayout>
    <h2 class="text-xl font-semibold mb-4">Khóa học</h2>
    <div class="bg-white border rounded-lg p-4">
      <div v-if="loading" class="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
        <div
          v-for="i in 6"
          :key="i"
          class="h-40 bg-gray-100 rounded animate-pulse"
        ></div>
      </div>
      <div v-else class="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
        <div v-for="c in courses" :key="c.id" class="border rounded-lg p-4">
          <h3 class="font-semibold text-gray-900 mb-1">{{ c.title }}</h3>
          <p class="text-sm text-gray-600 mb-3">{{ c.description }}</p>
          <button class="btn-secondary" @click="openLessons(c)">
            Xem bài học
          </button>
        </div>
      </div>
    </div>

    <div
      v-if="show"
      class="fixed inset-0 bg-black/40 flex items-center justify-center"
    >
      <div class="bg-white rounded-lg w-full max-w-lg p-6">
        <div class="flex justify-between items-center mb-4">
          <h3 class="text-lg font-semibold">Bài học - {{ current?.title }}</h3>
          <button class="btn-secondary" @click="show = false">Đóng</button>
        </div>
        <ul class="list-disc pl-6 space-y-1">
          <li v-for="l in lessons" :key="l.id">{{ l.title }}</li>
        </ul>
      </div>
    </div>
  </AdminLayout>
</template>

<script setup lang="ts">
import { ref, onMounted } from "vue";
import api from "../services/http";
import AdminLayout from "../layouts/AdminLayout.vue";

type Course = any;

const courses = ref<Course[]>([]);
const lessons = ref<any[]>([]);
const show = ref(false);
const current = ref<Course | null>(null);
const loading = ref(true);

const load = async () => {
  const { data } = await api.get("/courses");
  courses.value = data;
  loading.value = false;
};

const openLessons = async (c: Course) => {
  current.value = c;
  show.value = true;
  const { data } = await api.get(`/courses/${c.id}/lessons`);
  lessons.value = data;
};

onMounted(load);
onMounted(() => {
  document.title = "Khóa học | Telesa English";
});
</script>
