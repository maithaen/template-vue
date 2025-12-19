<script setup lang="ts">
import { useI18n } from "vue-i18n";
import { Sun, Moon, Monitor } from "lucide-vue-next";
import { useThemeStore, type Theme } from "@/stores/theme";
import { Button } from "@/components/ui/button";
import {
  DropdownMenu,
  DropdownMenuItem,
  DropdownMenuLabel,
  DropdownMenuSeparator,
} from "@/components/ui/dropdown-menu";

const { t } = useI18n();
const themeStore = useThemeStore();

const themes: { value: Theme; icon: typeof Sun; label: string }[] = [
  { value: "light", icon: Sun, label: "theme.light" },
  { value: "dark", icon: Moon, label: "theme.dark" },
  { value: "auto", icon: Monitor, label: "theme.system" },
];
</script>

<template>
  <DropdownMenu>
    <template #trigger>
      <Button variant="ghost" size="icon">
        <Sun
          class="h-5 w-5 rotate-0 scale-100 transition-all dark:-rotate-90 dark:scale-0"
        />
        <Moon
          class="absolute h-5 w-5 rotate-90 scale-0 transition-all dark:rotate-0 dark:scale-100"
        />
        <span class="sr-only">{{ t("theme.toggle") }}</span>
      </Button>
    </template>

    <DropdownMenuLabel>{{ t("theme.toggle") }}</DropdownMenuLabel>
    <DropdownMenuSeparator />

    <DropdownMenuItem
      v-for="theme in themes"
      :key="theme.value"
      @select="themeStore.setTheme(theme.value)"
    >
      <component :is="theme.icon" class="mr-2 h-4 w-4" />
      <span>{{ t(theme.label) }}</span>
    </DropdownMenuItem>
  </DropdownMenu>
</template>
