// RUN: dialect-driver --symbolic-extract-eval %s | FileCheck %s

module {
  // CHECK:      func.func private @__eval_op_
  // CHECK-SAME: (%arg0: i32) -> !symbolic.expr<!symbolic.integer<i32>, isSigned = true> {
  // CHECK-NEXT:   %0 = symbolic.mul %arg0, %arg0 : (i32, i32) -> !symbolic.expr<!symbolic.integer<i32>, isSigned = true>
  // CHECK-NEXT:   %1 = symbolic.mul %0, %arg0 : (!symbolic.expr<!symbolic.integer<i32>, isSigned = true>, i32) -> !symbolic.expr<!symbolic.integer<i32>, isSigned = true>
  // CHECK-NEXT:   return %1 : !symbolic.expr<!symbolic.integer<i32>, isSigned = true>
  // CHECK-NEXT: }

  // CHECK-LABEL: func @test_basic_extract
  func.func @test_basic_extract(%x_val: i32) -> !symbolic.integer<i32> {
    %x = symbolic.sym "x" : !symbolic.expr<!symbolic.integer<i32>, isSigned = true>
    %xx = symbolic.mul %x, %x : (!symbolic.expr<!symbolic.integer<i32>, isSigned = true>, !symbolic.expr<!symbolic.integer<i32>, isSigned = true>) -> !symbolic.expr<!symbolic.integer<i32>, isSigned = true>
    %r = symbolic.mul %xx, %x : (!symbolic.expr<!symbolic.integer<i32>, isSigned = true>, !symbolic.expr<!symbolic.integer<i32>, isSigned = true>) -> !symbolic.expr<!symbolic.integer<i32>, isSigned = true>
    // CHECK: call @__eval_op_
    %res = symbolic.eval %r, ["x"], %x_val : (!symbolic.expr<!symbolic.integer<i32>, isSigned = true>, i32) -> !symbolic.integer<i32>
    return %res : !symbolic.integer<i32>
  }

  // CHECK-LABEL: func @test_dedup
  func.func @test_dedup(%a: i32, %b: i32, %c: i32) -> (!symbolic.integer<i32>, !symbolic.integer<i32>, !symbolic.integer<i32>) {
    %x = symbolic.sym "x" : !symbolic.expr<!symbolic.integer<i32>, isSigned = true>
    %xx = symbolic.mul %x, %x : (!symbolic.expr<!symbolic.integer<i32>, isSigned = true>, !symbolic.expr<!symbolic.integer<i32>, isSigned = true>) -> !symbolic.expr<!symbolic.integer<i32>, isSigned = true>
    // CHECK: call @__eval_op_
    %r1 = symbolic.eval %xx, ["x"], %a : (!symbolic.expr<!symbolic.integer<i32>, isSigned = true>, i32) -> !symbolic.integer<i32>
    // CHECK: call @__eval_op_
    %r2 = symbolic.eval %xx, ["x"], %b : (!symbolic.expr<!symbolic.integer<i32>, isSigned = true>, i32) -> !symbolic.integer<i32>
    // CHECK: call @__eval_op_
    %r3 = symbolic.eval %xx, ["x"], %c : (!symbolic.expr<!symbolic.integer<i32>, isSigned = true>, i32) -> !symbolic.integer<i32>
    return %r1, %r2, %r3 : !symbolic.integer<i32>, !symbolic.integer<i32>, !symbolic.integer<i32>
  }
}
