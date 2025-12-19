<script setup lang="ts">
import { useI18n } from "vue-i18n";
import { Menu } from "lucide-vue-next";
import { useSidebarStore } from "@/stores";
import { Button } from "@/components/ui/button";
import ThemeToggle from "./ThemeToggle.vue";
import LanguageSwitcher from "./LanguageSwitcher.vue";

const { t } = useI18n();
const sidebarStore = useSidebarStore();
</script>

<template>
  <header
    class="sticky top-0 z-30 flex h-14 items-center gap-4 border-b bg-background/95 px-4 backdrop-blur supports-[backdrop-filter]:bg-background/60 lg:px-6"
  >
    <!-- Mobile menu button -->
    <Button
      variant="ghost"
      size="icon"
      class="lg:hidden"
      @click="sidebarStore.toggleMobile"
    >
      <Menu class="h-5 w-5" />
      <span class="sr-only">{{ t("sidebar.toggle") }}</span>
    </Button>

    <!-- Spacer -->
    <div class="flex-1" />

    <!-- Actions -->
    <div class="flex items-center gap-2">
      <LanguageSwitcher />
      <ThemeToggle />
    </div>
  </header>
</template>
