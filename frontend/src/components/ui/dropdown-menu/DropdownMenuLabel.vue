<script setup lang="ts">
import { DropdownMenuLabel as RekaDropdownMenuLabel } from "reka-ui";
import { cn } from "@/lib/utils";

defineProps<{
  inset?: boolean;
}>();
</script>

<template>
  <RekaDropdownMenuLabel
    :class="cn('px-2 py-1.5 text-sm font-semibold', inset && 'pl-8')"
  >
    <slot />
  </RekaDropdownMenuLabel>
</template>
