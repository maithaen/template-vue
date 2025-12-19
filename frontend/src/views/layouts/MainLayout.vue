<script setup lang="ts">
import { RouterView } from "vue-router";
import { TheSidebar, TheHeader } from "@/components/layout";
import { useSidebarStore } from "@/stores";
import { cn } from "@/lib/utils";

const sidebarStore = useSidebarStore();
</script>

<template>
  <div class="flex min-h-screen bg-background">
    <!-- Sidebar -->
    <TheSidebar />

    <!-- Main content -->
    <div
      :class="
        cn(
          'flex flex-1 flex-col transition-all duration-300',
          sidebarStore.isCollapsed ? 'lg:ml-0' : 'lg:ml-0'
        )
      "
    >
      <!-- Header -->
      <TheHeader />

      <!-- Page content -->
      <main class="flex-1 overflow-auto p-4 lg:p-6">
        <RouterView />
      </main>
    </div>
  </div>
</template>
