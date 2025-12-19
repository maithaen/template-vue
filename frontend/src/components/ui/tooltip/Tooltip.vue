<script setup lang="ts">
import {
  TooltipRoot,
  TooltipTrigger,
  TooltipPortal,
  TooltipContent,
} from "reka-ui";
import { cn } from "@/lib/utils";

defineProps<{
  side?: "top" | "right" | "bottom" | "left";
  content?: string;
}>();
</script>

<template>
  <TooltipRoot :delay-duration="200">
    <TooltipTrigger as-child>
      <slot />
    </TooltipTrigger>

    <TooltipPortal>
      <TooltipContent
        :side="side ?? 'top'"
        :side-offset="4"
        :class="
          cn(
            'z-50 overflow-hidden rounded-md bg-primary px-3 py-1.5 text-xs text-primary-foreground animate-in fade-in-0 zoom-in-95 data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=closed]:zoom-out-95 data-[side=bottom]:slide-in-from-top-2 data-[side=left]:slide-in-from-right-2 data-[side=right]:slide-in-from-left-2 data-[side=top]:slide-in-from-bottom-2'
          )
        "
      >
        {{ content }}
        <slot name="content" />
      </TooltipContent>
    </TooltipPortal>
  </TooltipRoot>
</template>
