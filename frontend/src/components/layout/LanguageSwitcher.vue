<script setup lang="ts">
import { useI18n } from "vue-i18n";
import { Languages, Check } from "lucide-vue-next";
import { LOCALES, setLocale, type Locale } from "@/lib/i18n";
import { Button } from "@/components/ui/button";
import {
  DropdownMenu,
  DropdownMenuItem,
  DropdownMenuLabel,
  DropdownMenuSeparator,
} from "@/components/ui/dropdown-menu";

const { t, locale } = useI18n();

const handleLocaleChange = (newLocale: Locale) => {
  setLocale(newLocale);
};
</script>

<template>
  <DropdownMenu>
    <template #trigger>
      <Button variant="ghost" size="icon">
        <Languages class="h-5 w-5" />
        <span class="sr-only">{{ t("language.select") }}</span>
      </Button>
    </template>

    <DropdownMenuLabel>{{ t("language.select") }}</DropdownMenuLabel>
    <DropdownMenuSeparator />

    <DropdownMenuItem
      v-for="lang in LOCALES"
      :key="lang.code"
      @select="handleLocaleChange(lang.code)"
    >
      <Check
        :class="[
          'mr-2 h-4 w-4',
          locale === lang.code ? 'opacity-100' : 'opacity-0',
        ]"
      />
      <span>{{ lang.nativeName }}</span>
    </DropdownMenuItem>
  </DropdownMenu>
</template>
