// RUN: %clang_cc1 -triple xtensa -target-feature +windowed -O2 -emit-llvm -o - %s | FileCheck %s

#include <stdint.h>

struct ver_t {
  uint16_t major;
  uint8_t minor;
  uint8_t hotfix;
};

struct pair_t {
  uint32_t a;
  uint32_t b;
};

struct empty_t {};

typedef struct ver_t (*ver_fn_t)(void);
typedef struct pair_t (*pair_fn_t)(struct pair_t);

// CHECK-LABEL: define{{.*}} i32 @call_ver(
// CHECK-NOT: sret
// CHECK: call i32 %
// CHECK: and i32 %{{.*}}, 16711680
uint32_t call_ver(ver_fn_t fn) {
  struct ver_t v = fn();
  return ((uint32_t)v.minor) << 16;
}

// CHECK-LABEL: define{{.*}} [2 x i32] @call_pair(ptr{{.*}} %fn, [2 x i32] %p.coerce)
// CHECK-NOT: sret
// CHECK: call [2 x i32] %
struct pair_t call_pair(pair_fn_t fn, struct pair_t p) {
  return fn(p);
}

// CHECK-LABEL: define{{.*}} void @ret_empty(
struct empty_t ret_empty(void) {
  struct empty_t e = {};
  return e;
}
