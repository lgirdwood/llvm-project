; RUN: llc -mtriple=xtensa -mcpu=intel_tgl_adsp -verify-machineinstrs < %s | FileCheck %s
; RUN: llc -mtriple=xtensa -mcpu=intel_ace30_ptl -verify-machineinstrs < %s | FileCheck %s

declare { ptr, <1 x i64> } @llvm.xtensa.ae.la64.pp(ptr)
declare { <2 x i32>, <1 x i64>, ptr } @llvm.xtensa.ae.la32x2.ip(<1 x i64>, ptr)
declare <1 x i64> @llvm.xtensa.ae.zalign64()
declare { <1 x i64>, ptr } @llvm.xtensa.ae.sa32x2.ip(<2 x i32>, <1 x i64>, ptr)
declare void @llvm.xtensa.ae.sa64pos.fp(<1 x i64>, ptr)

define void @test_valign_copy(ptr %src, ptr %dst) nounwind {
; CHECK-LABEL: test_valign_copy:
; CHECK: ae_la64.pp u{{[0-3]}},
; CHECK: ae_zalign64 u{{[0-3]}}
; CHECK: ae_la32x2.ip {{aed[0-9]+}}, u{{[0-3]}},
; CHECK: ae_sa32x2.ip {{aed[0-9]+}}, u{{[0-3]}},
; CHECK: ae_sa64pos.fp u{{[0-3]}},
  %la = call { ptr, <1 x i64> } @llvm.xtensa.ae.la64.pp(ptr %src)
  %p1 = extractvalue { ptr, <1 x i64> } %la, 0
  %ua = extractvalue { ptr, <1 x i64> } %la, 1
  %ub0 = call <1 x i64> @llvm.xtensa.ae.zalign64()
  %ld = call { <2 x i32>, <1 x i64>, ptr } @llvm.xtensa.ae.la32x2.ip(<1 x i64> %ua, ptr %p1)
  %val = extractvalue { <2 x i32>, <1 x i64>, ptr } %ld, 0
  %st = call { <1 x i64>, ptr } @llvm.xtensa.ae.sa32x2.ip(<2 x i32> %val, <1 x i64> %ub0, ptr %dst)
  %ub1 = extractvalue { <1 x i64>, ptr } %st, 0
  %q1 = extractvalue { <1 x i64>, ptr } %st, 1
  call void @llvm.xtensa.ae.sa64pos.fp(<1 x i64> %ub1, ptr %q1)
  ret void
}
