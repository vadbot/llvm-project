; RUN: llc -mtriple=sbpf-solana-solana -o - %s | FileCheck %s
; RUN: llc -mtriple=sbf-solana-solana -o - %s | FileCheck %s
;
; Solana sBPF is a little-endian eBPF dialect. The "sbf" spelling is a legacy
; alias for the same target. It shares the BPF backend and ELF machine type
; with Linux eBPF.

target triple = "sbpf-solana-solana"

define i64 @add(i64 %a, i64 %b) {
; CHECK-LABEL: add:
; CHECK: r0 = r1
; CHECK: r0 += r2
; CHECK: exit
  %sum = add i64 %a, %b
  ret i64 %sum
}
