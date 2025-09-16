<template>
  <div id="app" class="min-h-screen bg-gray-50">
    <router-view />
    <ToastContainer />
  </div>
</template>

<script setup lang="ts">
import { onMounted } from "vue";
import { useAuth } from "./composables/useAuth";
import ToastContainer from "./components/ui/ToastContainer.vue";

const { redirectBasedOnRole } = useAuth();

onMounted(() => {
  redirectBasedOnRole();
});
</script>
