#pragma once

#include <mlir/Dialect/Arith/IR/Arith.h>
#include <mlir/Dialect/Func/IR/FuncOps.h>
#include <mlir/Pass/Pass.h>

namespace mlir
{
namespace symbolic
{
#define GEN_PASS_DECL
#include "Dialect/Symbolic/Conversions/SymbolicToArith/SymbolicToArith.h.inc"

#define GEN_PASS_REGISTRATION
#include "Dialect/Symbolic/Conversions//SymbolicToArith/SymbolicToArith.h.inc"

#define BINARY_OP_CONVERTER(SYM_OP, ARITH_OP)                                                                          \
    struct Convert##SYM_OP : public OpConversionPattern<symbolic::SYM_OP##Op>                                          \
    {                                                                                                                  \
        using OpConversionPattern::OpConversionPattern;                                                                \
                                                                                                                       \
        llvm::LogicalResult matchAndRewrite(symbolic::SYM_OP##Op op, OpAdaptor adaptor,                                \
                                            ConversionPatternRewriter &rewriter) const override                        \
        {                                                                                                              \
            auto newOp = arith::ARITH_OP::create(rewriter, op.getLoc(), adaptor.getLhs(), adaptor.getRhs());           \
            rewriter.replaceOp(op.getOperation(), newOp);                                                              \
            return llvm::success();                                                                                    \
        }                                                                                                              \
    };

#define SIGNEDNESS_BINARY_OP_CONVERTER(SYM_OP, SIGNED_ARITH_OP, UNSIGNED_ARITH_OP)                                     \
    struct Convert##SYM_OP : public OpConversionPattern<symbolic::SYM_OP##Op>                                          \
    {                                                                                                                  \
        using OpConversionPattern::OpConversionPattern;                                                                \
                                                                                                                       \
        llvm::LogicalResult matchAndRewrite(symbolic::SYM_OP##Op op, OpAdaptor adaptor,                                \
                                            ConversionPatternRewriter &rewriter) const override                        \
        {                                                                                                              \
            SymExprType exprTy = llvm::cast<SymExprType>(op.getType());                                                \
            NumericTypeInterface numericTy = llvm::cast<NumericTypeInterface>(exprTy.getInnerType());                  \
                                                                                                                       \
            if (numericTy.isSigned())                                                                                  \
                rewriter.replaceOp(op.getOperation(), arith::SIGNED_ARITH_OP::create(                                  \
                                                          rewriter, op.getLoc(), adaptor.getLhs(), adaptor.getRhs())); \
            else                                                                                                       \
                rewriter.replaceOp(op.getOperation(), arith::UNSIGNED_ARITH_OP::create(                                \
                                                          rewriter, op.getLoc(), adaptor.getLhs(), adaptor.getRhs())); \
            return llvm::success();                                                                                    \
        }                                                                                                              \
    };
} // namespace symbolic
} // namespace mlir
