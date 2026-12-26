SHELL := /bin/bash

ifndef PS5_PAYLOAD_SDK
$(error PS5_PAYLOAD_SDK is undefined)
endif

include $(PS5_PAYLOAD_SDK)/toolchain/prospero.mk

ELF := AIO-Activator.elf

CFLAGS := -std=gnu11 -DPS5 -O2 -Wall -Wextra -Werror \
          -Wno-unused-parameter -ffunction-sections -fdata-sections \
          -Iinclude

LDFLAGS := -Wl,--gc-sections
LDADD := -lSceUserService -lSceRegMgr -lSceSystemService -lkernel

SRCS := src/main.c \
        src/account_activator.c \
        src/notification.c

OBJS := $(SRCS:.c=.o)

HDRS := $(wildcard include/*.h)

.PHONY: all clean

all: $(ELF)

$(ELF): $(OBJS)
	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $(OBJS) $(LDADD)
	$(PS5_PAYLOAD_SDK)/bin/prospero-strip --strip-all $@

%.o: %.c $(HDRS)
	$(CC) $(CFLAGS) -c -o $@ $<

clean:
	rm -f $(ELF) $(OBJS)
