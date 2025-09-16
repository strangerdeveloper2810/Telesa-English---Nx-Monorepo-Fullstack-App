<template>
  <AdminLayout>
    <h2 class="text-xl font-semibold mb-4">Cài đặt</h2>
    <div class="bg-white border rounded-lg p-6 space-y-4">
      <div>
        <label class="block text-sm font-medium mb-1">Tên hệ thống</label>
        <input
          v-model="siteName"
          class="input-field max-w-md"
          placeholder="Telesa English"
        />
      </div>
      <div>
        <label class="block text-sm font-medium mb-1">Timezone</label>
        <input
          v-model="timezone"
          class="input-field max-w-md"
          placeholder="Asia/Ho_Chi_Minh"
        />
      </div>
      <button class="btn-primary" :disabled="saving" @click="save">
        {{ saving ? "Đang lưu..." : "Lưu" }}
      </button>
    </div>
  </AdminLayout>
</template>

<script setup lang="ts">
import { ref, onMounted } from "vue";
import AdminLayout from "../layouts/AdminLayout.vue";
import api from "../services/http";

const siteName = ref("");
const timezone = ref("");
const saving = ref(false);

const load = async () => {
  const { data } = await api.get("/settings");
  siteName.value = data.site_name;
  timezone.value = data.timezone;
};

const save = async () => {
  saving.value = true;
  try {
    await api.post("/settings", {
      site_name: siteName.value,
      timezone: timezone.value,
    });
  } finally {
    saving.value = false;
  }
};

onMounted(load);
onMounted(() => {
  document.title = "Cài đặt | Telesa English";
});
</script>
