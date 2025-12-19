<script setup lang="ts">
import { useI18n } from "vue-i18n";
import { RouterLink } from "vue-router";
import {
  ArrowRight,
  Code2,
  Database,
  Globe,
  Moon,
  Container,
  Zap,
} from "lucide-vue-next";
import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";
import { Button } from "@/components/ui/button";

const { t } = useI18n();

const features = [
  { icon: Code2, key: "frontend", color: "text-green-500" },
  { icon: Zap, key: "backend", color: "text-blue-500" },
  { icon: Database, key: "database", color: "text-emerald-500" },
  { icon: Globe, key: "i18n", color: "text-purple-500" },
  { icon: Moon, key: "theme", color: "text-orange-500" },
  { icon: Container, key: "docker", color: "text-cyan-500" },
];
</script>

<template>
  <div class="space-y-8">
    <!-- Hero Section -->
    <div
      class="relative overflow-hidden rounded-2xl bg-gradient-to-br from-primary/20 via-primary/10 to-background p-8 lg:p-12"
    >
      <div
        class="absolute inset-0 bg-grid-white/10 [mask-image:linear-gradient(0deg,transparent,white)]"
      />

      <div class="relative space-y-4">
        <h1 class="text-4xl font-bold tracking-tight lg:text-5xl">
          {{ t("home.title") }}
        </h1>
        <p class="text-xl text-muted-foreground lg:text-2xl">
          {{ t("home.subtitle") }}
        </p>
        <p class="max-w-2xl text-muted-foreground">
          {{ t("home.description") }}
        </p>

        <div class="flex flex-wrap gap-3 pt-4">
          <Button as-child size="lg">
            <RouterLink to="/items">
              {{ t("home.viewItems") }}
              <ArrowRight class="ml-2 h-4 w-4" />
            </RouterLink>
          </Button>
          <Button variant="outline" size="lg" as-child>
            <a
              href="https://github.com/example/template-vue"
              target="_blank"
              rel="noopener"
            >
              {{ t("home.getStarted") }}
            </a>
          </Button>
        </div>
      </div>
    </div>

    <!-- Features Section -->
    <div class="space-y-4">
      <h2 class="text-2xl font-bold">{{ t("home.features.title") }}</h2>

      <div class="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
        <Card
          v-for="feature in features"
          :key="feature.key"
          class="group transition-all duration-300 hover:shadow-lg hover:shadow-primary/5"
        >
          <CardHeader class="flex flex-row items-center gap-4 space-y-0 pb-2">
            <div
              :class="[
                'flex h-12 w-12 items-center justify-center rounded-lg bg-muted transition-colors group-hover:bg-primary/10',
                feature.color,
              ]"
            >
              <component :is="feature.icon" class="h-6 w-6" />
            </div>
            <CardTitle class="text-lg">
              {{ t(`home.features.${feature.key}`) }}
            </CardTitle>
          </CardHeader>
          <CardContent>
            <CardDescription>
              <!-- Feature descriptions could be added here -->
            </CardDescription>
          </CardContent>
        </Card>
      </div>
    </div>

    <!-- Stats Section -->
    <div class="grid gap-4 sm:grid-cols-3">
      <Card class="text-center">
        <CardHeader class="pb-2">
          <CardDescription>Vue Version</CardDescription>
          <CardTitle class="text-3xl font-bold">3.4+</CardTitle>
        </CardHeader>
      </Card>

      <Card class="text-center">
        <CardHeader class="pb-2">
          <CardDescription>Go Version</CardDescription>
          <CardTitle class="text-3xl font-bold">1.21+</CardTitle>
        </CardHeader>
      </Card>

      <Card class="text-center">
        <CardHeader class="pb-2">
          <CardDescription>TypeScript</CardDescription>
          <CardTitle class="text-3xl font-bold">5.3+</CardTitle>
        </CardHeader>
      </Card>
    </div>
  </div>
</template>
