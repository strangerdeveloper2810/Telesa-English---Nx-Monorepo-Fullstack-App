import { ref } from "vue";
import type { Toast } from "../types";

const toasts = ref<Toast[]>([]);

export function useToast() {
  const addToast = (toast: Omit<Toast, "id">) => {
    const id = Date.now().toString();
    const newToast: Toast = {
      id,
      duration: 5000,
      ...toast,
    };

    toasts.value.push(newToast);

    // Auto remove after duration
    setTimeout(() => {
      removeToast(id);
    }, newToast.duration);

    return id;
  };

  const removeToast = (id: string) => {
    const index = toasts.value.findIndex((toast) => toast.id === id);
    if (index > -1) {
      toasts.value.splice(index, 1);
    }
  };

  const success = (title: string, message?: string) => {
    return addToast({ type: "success", title, message });
  };

  const error = (title: string, message?: string) => {
    return addToast({ type: "error", title, message });
  };

  const warning = (title: string, message?: string) => {
    return addToast({ type: "warning", title, message });
  };

  const info = (title: string, message?: string) => {
    return addToast({ type: "info", title, message });
  };

  return {
    toasts,
    addToast,
    removeToast,
    success,
    error,
    warning,
    info,
  };
}
