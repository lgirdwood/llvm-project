; RUN: llc -mtriple=xtensa -mcpu=intel_tgl_adsp -fp-contract=fast -verify-machineinstrs < %s | FileCheck %s --check-prefix=TGL
; RUN: llc -mtriple=xtensa -mcpu=intel_ace30_ptl -fp-contract=fast -verify-machineinstrs < %s | FileCheck %s --check-prefix=PTL
; RUN: llc -mtriple=xtensa -mcpu=intel_ace15_adsp -fp-contract=fast -verify-machineinstrs < %s | FileCheck %s --check-prefix=ACE15

declare float @llvm.sqrt.f32(float)

define float @test_fdiv(float %a, float %b) nounwind {
; TGL-LABEL: test_fdiv:
; TGL-NOT: __divsf3
; TGL: recip0.s
; TGL: divn.s
; PTL-LABEL: test_fdiv:
; PTL-NOT: __divsf3
; PTL: recip0.s
; PTL: divn.s
; ACE15-LABEL: test_fdiv:
; ACE15-NOT: __divsf3
; ACE15: recip0.s
; ACE15: divn.s
  %r = fdiv float %a, %b
  ret float %r
}

define float @test_fsqrt(float %a) nounwind {
; TGL-LABEL: test_fsqrt:
; TGL: rsqrt0.s
; TGL: sqrt0.s
; PTL-LABEL: test_fsqrt:
; PTL-NOT: sqrtf
; PTL: rsqrt0.s
; PTL: sqrt0.s
; ACE15-LABEL: test_fsqrt:
; ACE15-NOT: sqrtf
; ACE15: rsqrt0.s
; ACE15: sqrt0.s
  %r = call float @llvm.sqrt.f32(float %a)
  ret float %r
}

define float @test_fmsub(float %a, float %b, float %c, float %d) nounwind {
; TGL-LABEL: test_fmsub:
; TGL: msub.s
; PTL-LABEL: test_fmsub:
; PTL: msub.s
  %x = fadd float %a, %d
  %m = fmul contract float %x, %b
  %r = fsub contract float %c, %m
  ret float %r
}

define float @test_fp_load_store(ptr %p, float %v) nounwind {
; TGL-LABEL: test_fp_load_store:
; TGL: lsi
; TGL: ssi
; PTL-LABEL: test_fp_load_store:
; PTL-NOT: lsi
; PTL-NOT: ssi
; PTL: l32i.n
; PTL: wfr
; PTL: s32i.n
  %x = load float, ptr %p, align 4
  %s = fadd float %x, %v
  store float %s, ptr %p, align 4
  ret float %s
}

define <4 x float> @test_v4f32_insert_add(ptr %p, float %x) nounwind {
; TGL-LABEL: test_v4f32_insert_add:
; PTL-LABEL: test_v4f32_insert_add:
; ACE15-LABEL: test_v4f32_insert_add:
  %v0 = load <4 x float>, ptr %p, align 16
  %v1 = insertelement <4 x float> %v0, float %x, i32 2
  %v2 = fadd <4 x float> %v1, <float 1.0, float 2.0, float 3.0, float 4.0>
  ret <4 x float> %v2
}

define <2 x float> @test_v2f32_load_store(ptr %p, ptr %q) nounwind {
; TGL-LABEL: test_v2f32_load_store:
; PTL-LABEL: test_v2f32_load_store:
; ACE15-LABEL: test_v2f32_load_store:
  %v = load <2 x float>, ptr %p, align 8
  store <2 x float> %v, ptr %q, align 8
  ret <2 x float> %v
}
