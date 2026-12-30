// RUN: dialect-driver --symbolic-to-arith %s | FileCheck %s

// CHECK-LABEL: func.func private @test_mul
// CHECK-SAME: (%arg0: i32) -> i32 {
// CHECK-NEXT:   %0 = arith.muli %arg0, %arg0 : i32
// CHECK-NEXT:   return %0 : i32

func.func private @test_mul(%arg0: i32) -> !symbolic.expr<!symbolic.integer<i32>, isSigned = true> {
  %0 = symbolic.sym "x" : !symbolic.expr<!symbolic.integer<i32>, isSigned = true>
  %1 = symbolic.mul %0, %0 : (!symbolic.expr<!symbolic.integer<i32>, isSigned = true>, !symbolic.expr<!symbolic.integer<i32>, isSigned = true>) -> !symbolic.expr<!symbolic.integer<i32>, isSigned = true>
  return %1 : !symbolic.expr<!symbolic.integer<i32>, isSigned = true>
}
