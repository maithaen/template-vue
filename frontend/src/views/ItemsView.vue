<script setup lang="ts">
import { onMounted, ref } from "vue";
import { useI18n } from "vue-i18n";
import {
  Plus,
  Search,
  MoreHorizontal,
  Pencil,
  Trash2,
  Package,
} from "lucide-vue-next";
import { useItemStore, type Item } from "@/stores";
import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Badge } from "@/components/ui/badge";
import {
  DropdownMenu,
  DropdownMenuItem,
  DropdownMenuSeparator,
} from "@/components/ui/dropdown-menu";

const { t } = useI18n();
const itemStore = useItemStore();

const searchQuery = ref("");
const isDialogOpen = ref(false);
const editingItem = ref<Item | null>(null);

onMounted(() => {
  itemStore.fetchItems();
});

const handleSearch = () => {
  itemStore.setSearch(searchQuery.value);
};

const handleDelete = async (id: string) => {
  if (confirm(t("items.confirmDelete"))) {
    await itemStore.deleteItem(id);
  }
};

const getStatusVariant = (status: string) => {
  switch (status) {
    case "active":
      return "success";
    case "inactive":
      return "secondary";
    case "pending":
      return "warning";
    default:
      return "default";
  }
};

const formatDate = (dateString: string) => {
  return new Date(dateString).toLocaleDateString();
};
</script>

<template>
  <div class="space-y-6">
    <!-- Header -->
    <div
      class="flex flex-col gap-4 sm:flex-row sm:items-center sm:justify-between"
    >
      <div>
        <h1 class="text-3xl font-bold">{{ t("items.title") }}</h1>
        <p class="text-muted-foreground">{{ t("items.subtitle") }}</p>
      </div>

      <Button @click="isDialogOpen = true">
        <Plus class="mr-2 h-4 w-4" />
        {{ t("items.add") }}
      </Button>
    </div>

    <!-- Search & Filters -->
    <Card>
      <CardContent class="p-4">
        <div class="flex flex-col gap-4 sm:flex-row">
          <div class="relative flex-1">
            <Search
              class="absolute left-3 top-1/2 h-4 w-4 -translate-y-1/2 text-muted-foreground"
            />
            <Input
              v-model="searchQuery"
              :placeholder="t('items.search')"
              class="pl-10"
              @keyup.enter="handleSearch"
            />
          </div>
          <Button variant="secondary" @click="handleSearch">
            {{ t("common.search") }}
          </Button>
        </div>
      </CardContent>
    </Card>

    <!-- Items List -->
    <div
      v-if="itemStore.isLoading"
      class="flex items-center justify-center py-12"
    >
      <div
        class="h-8 w-8 animate-spin rounded-full border-4 border-primary border-t-transparent"
      />
    </div>

    <div v-else-if="itemStore.isEmpty" class="text-center py-12">
      <Package class="mx-auto h-12 w-12 text-muted-foreground" />
      <h3 class="mt-4 text-lg font-semibold">{{ t("items.empty") }}</h3>
      <p class="text-muted-foreground">{{ t("items.emptyDescription") }}</p>
      <Button class="mt-4" @click="isDialogOpen = true">
        <Plus class="mr-2 h-4 w-4" />
        {{ t("items.add") }}
      </Button>
    </div>

    <div v-else class="grid gap-4">
      <Card
        v-for="item in itemStore.items"
        :key="item.id"
        class="transition-all duration-200 hover:shadow-md"
      >
        <CardHeader
          class="flex flex-row items-start justify-between space-y-0 pb-2"
        >
          <div class="space-y-1">
            <CardTitle class="text-lg">{{ item.name }}</CardTitle>
            <CardDescription>{{ item.description || "—" }}</CardDescription>
          </div>

          <div class="flex items-center gap-2">
            <Badge :variant="getStatusVariant(item.status)">
              {{ t(`items.status.${item.status}`) }}
            </Badge>

            <DropdownMenu>
              <template #trigger>
                <Button variant="ghost" size="icon">
                  <MoreHorizontal class="h-4 w-4" />
                </Button>
              </template>

              <DropdownMenuItem
                @select="
                  editingItem = item;
                  isDialogOpen = true;
                "
              >
                <Pencil class="mr-2 h-4 w-4" />
                {{ t("items.edit") }}
              </DropdownMenuItem>
              <DropdownMenuSeparator />
              <DropdownMenuItem @select="handleDelete(item.id)">
                <Trash2 class="mr-2 h-4 w-4 text-destructive" />
                <span class="text-destructive">{{ t("items.delete") }}</span>
              </DropdownMenuItem>
            </DropdownMenu>
          </div>
        </CardHeader>

        <CardContent>
          <div class="flex gap-4 text-sm text-muted-foreground">
            <span>Created: {{ formatDate(item.createdAt) }}</span>
            <span>Updated: {{ formatDate(item.updatedAt) }}</span>
          </div>
        </CardContent>
      </Card>
    </div>

    <!-- Pagination -->
    <div v-if="itemStore.totalPages > 1" class="flex justify-center gap-2">
      <Button
        variant="outline"
        :disabled="itemStore.page <= 1"
        @click="itemStore.fetchItems(itemStore.page - 1)"
      >
        Previous
      </Button>
      <span class="flex items-center px-4">
        {{ itemStore.page }} / {{ itemStore.totalPages }}
      </span>
      <Button
        variant="outline"
        :disabled="itemStore.page >= itemStore.totalPages"
        @click="itemStore.fetchItems(itemStore.page + 1)"
      >
        Next
      </Button>
    </div>
  </div>
</template>
