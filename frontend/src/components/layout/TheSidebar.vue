<script setup lang="ts">
import { RouterLink, useRoute } from "vue-router";
import { useI18n } from "vue-i18n";
import {
  Home,
  Package,
  Settings,
  ChevronLeft,
  ChevronRight,
  X,
} from "lucide-vue-next";
import { useSidebarStore } from "@/stores";
import { cn } from "@/lib/utils";
import { Button } from "@/components/ui/button";
import { Tooltip } from "@/components/ui/tooltip";
import { TooltipProvider } from "reka-ui";

const { t } = useI18n();
const route = useRoute();
const sidebarStore = useSidebarStore();

const navItems = [
  { name: "nav.home", path: "/", icon: Home },
  { name: "nav.items", path: "/items", icon: Package },
  { name: "nav.settings", path: "/settings", icon: Settings },
];

const isActive = (path: string) => {
  if (path === "/") return route.path === "/";
  return route.path.startsWith(path);
};
</script>

<template>
  <TooltipProvider>
    <!-- Mobile overlay -->
    <div
      v-if="sidebarStore.isMobileOpen"
      class="fixed inset-0 z-40 bg-background/80 backdrop-blur-sm lg:hidden"
      @click="sidebarStore.closeMobile"
    />

    <!-- Sidebar -->
    <aside
      :class="
        cn(
          'fixed left-0 top-0 z-50 flex h-screen flex-col border-r bg-sidebar transition-all duration-300 lg:relative',
          sidebarStore.isCollapsed ? 'w-16' : 'w-64',
          sidebarStore.isMobileOpen
            ? 'translate-x-0'
            : '-translate-x-full lg:translate-x-0'
        )
      "
    >
      <!-- Header -->
      <div class="flex h-14 items-center border-b px-4">
        <div
          v-if="!sidebarStore.isCollapsed"
          class="flex items-center gap-2 font-semibold"
        >
          <div
            class="flex h-8 w-8 items-center justify-center rounded-lg bg-primary text-primary-foreground"
          >
            <Package class="h-4 w-4" />
          </div>
          <span class="text-sidebar-foreground">{{ t("app.name") }}</span>
        </div>

        <div v-else class="flex w-full justify-center">
          <div
            class="flex h-8 w-8 items-center justify-center rounded-lg bg-primary text-primary-foreground"
          >
            <Package class="h-4 w-4" />
          </div>
        </div>

        <!-- Mobile close button -->
        <Button
          variant="ghost"
          size="icon"
          class="ml-auto lg:hidden"
          @click="sidebarStore.closeMobile"
        >
          <X class="h-4 w-4" />
        </Button>
      </div>

      <!-- Navigation -->
      <nav class="flex-1 space-y-1 p-2">
        <template v-for="item in navItems" :key="item.path">
          <Tooltip
            v-if="sidebarStore.isCollapsed"
            side="right"
            :content="t(item.name)"
          >
            <RouterLink
              :to="item.path"
              :class="
                cn(
                  'flex items-center justify-center rounded-lg p-2 text-sidebar-foreground transition-colors hover:bg-sidebar-accent hover:text-sidebar-accent-foreground',
                  isActive(item.path) &&
                    'bg-sidebar-accent text-sidebar-primary'
                )
              "
              @click="sidebarStore.closeMobile"
            >
              <component :is="item.icon" class="h-5 w-5" />
            </RouterLink>
          </Tooltip>

          <RouterLink
            v-else
            :to="item.path"
            :class="
              cn(
                'flex items-center gap-3 rounded-lg px-3 py-2 text-sidebar-foreground transition-colors hover:bg-sidebar-accent hover:text-sidebar-accent-foreground',
                isActive(item.path) &&
                  'bg-sidebar-accent text-sidebar-primary font-medium'
              )
            "
            @click="sidebarStore.closeMobile"
          >
            <component :is="item.icon" class="h-5 w-5" />
            <span>{{ t(item.name) }}</span>
          </RouterLink>
        </template>
      </nav>

      <!-- Footer with collapse button -->
      <div class="border-t p-2">
        <Button
          variant="ghost"
          size="sm"
          :class="
            cn(
              'w-full justify-start gap-3 text-sidebar-foreground hover:bg-sidebar-accent hover:text-sidebar-accent-foreground',
              sidebarStore.isCollapsed && 'justify-center px-2'
            )
          "
          @click="sidebarStore.toggle"
        >
          <ChevronLeft v-if="!sidebarStore.isCollapsed" class="h-4 w-4" />
          <ChevronRight v-else class="h-4 w-4" />
          <span v-if="!sidebarStore.isCollapsed">{{
            t("sidebar.collapse")
          }}</span>
        </Button>
      </div>
    </aside>
  </TooltipProvider>
</template>
