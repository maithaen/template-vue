<script setup lang="ts">
import { DropdownMenuSeparator as RekaDropdownMenuSeparator } from "reka-ui";
import { cn } from "@/lib/utils";
</script>

<template>
  <RekaDropdownMenuSeparator :class="cn('-mx-1 my-1 h-px bg-muted')" />
</template>
