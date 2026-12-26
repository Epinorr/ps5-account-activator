#pragma once

#include <stddef.h>
#include <stdint.h>

/* Each local account slot (1..16) is this far apart in the registry. */
#define REG_SLOT_STRIDE 0x10000

int32_t sceRegMgrGetStr(uint32_t key, char *value, size_t size);
int32_t sceRegMgrGetInt(uint32_t key, int32_t *value);
int32_t sceRegMgrGetBin(uint32_t key, void *value, size_t size);
int32_t sceRegMgrSetStr(uint32_t key, const char *value, size_t size);
int32_t sceRegMgrSetInt(uint32_t key, int32_t value);
int32_t sceRegMgrSetBin(uint32_t key, const void *value, size_t size);
