# SPDX-License-Identifier: GPL-2.0-only
#
# Compiler flags for the single translation unit.
# Included from kernel/Kbuild.

CFLAGS_core/init.o += $(call cc-option, -Wno-declaration-after-statement)
CFLAGS_core/init.o += $(call cc-option, -Wno-implicit-function-declaration)
CFLAGS_core/init.o += $(call cc-option, -Wno-missing-prototypes)
CFLAGS_core/init.o += $(call cc-option, -Wno-strict-prototypes)
CFLAGS_core/init.o += $(call cc-option, -Wno-int-conversion)
CFLAGS_core/init.o += $(call cc-option, -Wno-int-to-pointer-cast)
CFLAGS_core/init.o += $(call cc-option, -Wno-pointer-to-int-cast)
CFLAGS_core/init.o += $(call cc-option, -Wno-unused-variable)
CFLAGS_core/init.o += $(call cc-option, -Wno-unused-function)
CFLAGS_core/init.o += $(call cc-option, -Wno-unused-label)
CFLAGS_core/init.o += $(call cc-option, -Wno-format)
CFLAGS_core/init.o += $(call cc-option, -Wno-macro-redefined)
CFLAGS_core/init.o += $(call cc-option, -Wno-incompatible-pointer-types-discards-qualifiers)
CFLAGS_core/init.o += $(call cc-option, -Wno-discarded-qualifiers)
CFLAGS_core/init.o += $(call cc-option, -Wno-deprecated-octal-literals)
CFLAGS_core/init.o += $(call cc-option, -Wno-constant-logical-operand)
CFLAGS_core/init.o += $(call cc-option, -Wno-alloca)

CFLAGS_REMOVE_core/init.o += -Werror
CFLAGS_core/init.o += $(call cc-option, -Wframe-larger-than=1024)
CFLAGS_REMOVE_core/init.o += -fno-builtin

ifeq ($(CONFIG_CC_OPTIMIZE_FOR_SIZE),y)
CFLAGS_REMOVE_core/init.o += -Oz
CFLAGS_REMOVE_core/init.o += -Os
CFLAGS_core/init.o += -O2
endif

CFLAGS_core/init.o += $(call cc-option, -std=gnu11)
CFLAGS_core/init.o += $(call cc-option, -std=gnu17)
CFLAGS_core/init.o += $(call cc-option, -std=gnu23)
CFLAGS_core/init.o += $(call cc-option, -std=gnu2y)

ifeq ($(CONFIG_ARM64),y)
CFLAGS_core/init.o += $(call cc-option, -mno-outline-atomics)
endif

ifneq ($(CONFIG_KSU_DEBUG),y)
CFLAGS_core/init.o += -g0 -fno-unwind-tables -fno-asynchronous-unwind-tables -fomit-frame-pointer
CFLAGS_core/init.o += $(call cc-option, -momit-leaf-frame-pointer)
CFLAGS_REMOVE_core/init.o += $(CC_FLAGS_FTRACE)
CFLAGS_REMOVE_core/init.o += -pg
CFLAGS_REMOVE_core/init.o += -ftrivial-auto-var-init=pattern
CFLAGS_REMOVE_core/init.o += -ftrivial-auto-var-init=zero
CFLAGS_REMOVE_core/init.o += -enable-trivial-auto-var-init-zero-knowing-it-will-be-removed-from-clang
CFLAGS_core/init.o += -fno-stack-protector -fno-stack-check
CFLAGS_REMOVE_core/init.o += -fsanitize=shadow-call-stack
endif
