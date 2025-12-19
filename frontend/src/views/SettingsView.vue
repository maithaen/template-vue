<script setup lang="ts">
import { useI18n } from "vue-i18n";
import { Sun, Moon, Monitor, Languages, Check, Info } from "lucide-vue-next";
import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";
import { Button } from "@/components/ui/button";
import { useThemeStore, type Theme } from "@/stores/theme";
import { LOCALES, setLocale, type Locale } from "@/lib/i18n";
import { cn } from "@/lib/utils";

const { t, locale } = useI18n();
const themeStore = useThemeStore();

const themes: { value: Theme; icon: typeof Sun; label: string }[] = [
  { value: "light", icon: Sun, label: "theme.light" },
  { value: "dark", icon: Moon, label: "theme.dark" },
  { value: "auto", icon: Monitor, label: "theme.system" },
];

const handleThemeChange = (theme: Theme) => {
  themeStore.setTheme(theme);
};

const handleLocaleChange = (newLocale: Locale) => {
  setLocale(newLocale);
};
</script>

<template>
  <div class="space-y-6">
    <!-- Header -->
    <div>
      <h1 class="text-3xl font-bold">{{ t("settings.title") }}</h1>
      <p class="text-muted-foreground">{{ t("settings.subtitle") }}</p>
    </div>

    <!-- Appearance Settings -->
    <Card>
      <CardHeader>
        <CardTitle class="flex items-center gap-2">
          <Sun class="h-5 w-5" />
          {{ t("settings.appearance.title") }}
        </CardTitle>
        <CardDescription>{{
          t("settings.appearance.description")
        }}</CardDescription>
      </CardHeader>
      <CardContent class="space-y-6">
        <!-- Theme Selection -->
        <div class="space-y-3">
          <label class="text-sm font-medium">{{
            t("settings.appearance.theme")
          }}</label>
          <div class="grid grid-cols-3 gap-3">
            <Button
              v-for="theme in themes"
              :key="theme.value"
              :variant="
                themeStore.theme === theme.value ? 'default' : 'outline'
              "
              :class="
                cn(
                  'flex flex-col gap-2 h-auto py-4',
                  themeStore.theme === theme.value &&
                    'ring-2 ring-primary ring-offset-2'
                )
              "
              @click="handleThemeChange(theme.value)"
            >
              <component :is="theme.icon" class="h-6 w-6" />
              <span class="text-sm">{{ t(theme.label) }}</span>
            </Button>
          </div>
        </div>

        <!-- Language Selection -->
        <div class="space-y-3">
          <label class="text-sm font-medium flex items-center gap-2">
            <Languages class="h-4 w-4" />
            {{ t("settings.appearance.language") }}
          </label>
          <div class="grid grid-cols-2 gap-3 sm:grid-cols-3">
            <Button
              v-for="lang in LOCALES"
              :key="lang.code"
              :variant="locale === lang.code ? 'default' : 'outline'"
              :class="
                cn(
                  'justify-start gap-2',
                  locale === lang.code && 'ring-2 ring-primary ring-offset-2'
                )
              "
              @click="handleLocaleChange(lang.code)"
            >
              <Check
                :class="[
                  'h-4 w-4',
                  locale === lang.code ? 'opacity-100' : 'opacity-0',
                ]"
              />
              {{ lang.nativeName }}
            </Button>
          </div>
        </div>
      </CardContent>
    </Card>

    <!-- About Section -->
    <Card>
      <CardHeader>
        <CardTitle class="flex items-center gap-2">
          <Info class="h-5 w-5" />
          {{ t("settings.about.title") }}
        </CardTitle>
      </CardHeader>
      <CardContent>
        <dl class="space-y-4">
          <div class="flex justify-between">
            <dt class="text-muted-foreground">
              {{ t("settings.about.version") }}
            </dt>
            <dd class="font-medium">1.0.0</dd>
          </div>
          <div class="flex justify-between">
            <dt class="text-muted-foreground">Vue</dt>
            <dd class="font-medium">3.4+</dd>
          </div>
          <div class="flex justify-between">
            <dt class="text-muted-foreground">Go Fiber</dt>
            <dd class="font-medium">2.52+</dd>
          </div>
          <div class="flex justify-between">
            <dt class="text-muted-foreground">TypeScript</dt>
            <dd class="font-medium">5.3+</dd>
          </div>
        </dl>
      </CardContent>
    </Card>
  </div>
</template>
