<script setup lang="ts">
import { RouterView } from "vue-router";
import { useColorMode } from "@vueuse/core";
import { watchEffect } from "vue";

// Initialize color mode
const mode = useColorMode({
  attribute: "class",
  modes: {
    light: "light",
    dark: "dark",
  },
});

// Apply dark class to html element
watchEffect(() => {
  const html = document.documentElement;
  if (mode.value === "dark") {
    html.classList.add("dark");
  } else {
    html.classList.remove("dark");
  }
});
</script>

<template>
  <RouterView />
</template>
