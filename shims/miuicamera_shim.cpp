/*
 * SPDX-FileCopyrightText: 2026 The LineageOS Project
 * SPDX-License-Identifier: Apache-2.0
 */

#include <stdint.h>

void _ZN7android18BnProducerListener16onBufferDetachedEi(void* thisptr, int slot) {
    (void)thisptr;
    (void)slot;
}

int _ZNK7android14CameraMetadata11getVendorIdEPm(const void* thisptr, uint64_t* id) {
    (void)thisptr;
    if (id != nullptr) {
        *id = UINT64_MAX;
    }
    return 0;
}
