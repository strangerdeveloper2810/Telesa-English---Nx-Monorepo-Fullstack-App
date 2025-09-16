import { createApp } from "vue";
import router from "./router";
import { VueQueryPlugin } from "@tanstack/vue-query";
import App from "./App.vue";
import "./style.css";

// routes moved to src/router/index.ts

const app = createApp(App);
app.use(router);
app.use(VueQueryPlugin);
app.mount("#app");
