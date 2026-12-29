# RUN: llvm-mc %s -triple=xtensa -mcpu=nxp_imx_adsp -show-encoding | FileCheck %s
# RUN: llvm-mc %s -triple=xtensa -mcpu=nxp_imx8m_adsp -show-encoding | FileCheck %s
# RUN: llvm-mc %s -triple=xtensa -mcpu=nxp_imx8ulp_adsp -show-encoding | FileCheck %s
# RUN: llvm-mc %s -triple=xtensa -mcpu=nxp_rt600_adsp -show-encoding | FileCheck %s
# RUN: llvm-mc %s -triple=xtensa -mcpu=nxp_rt700_hifi4 -show-encoding | FileCheck %s
# RUN: llvm-mc %s -triple=xtensa -mcpu=mtk_mt8195_adsp -show-encoding | FileCheck %s
# RUN: llvm-mc %s -triple=xtensa -mcpu=mtk_mt8365_adsp -show-encoding | FileCheck %s

# The HiFi4 cores with the VFPU option encode the scalar FP operands in another
# order than the standard FP option. The bytes are from the GNU assembler of
# each core.

# CHECK: encoding: [0x30,0x42,0x0a]
	add.s	f2, f3, f4
# CHECK: encoding: [0x30,0x42,0x1a]
	sub.s	f2, f3, f4
# CHECK: encoding: [0x30,0x42,0x2a]
	mul.s	f2, f3, f4
# CHECK: encoding: [0x30,0x42,0x4a]
	madd.s	f2, f3, f4
# CHECK: encoding: [0x30,0x42,0x5a]
	msub.s	f2, f3, f4
# CHECK: encoding: [0x30,0x24,0x4b]
	olt.s	b2, f3, f4
