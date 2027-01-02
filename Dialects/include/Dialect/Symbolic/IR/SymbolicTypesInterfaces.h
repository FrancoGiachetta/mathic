#pragma once

#include <mlir/IR/Value.h>

namespace mlir
{
namespace symbolic
{

#define TYPE_VERIFY_VALUE(TYPE, CONDITION)                                                                             \
    llvm::LogicalResult TYPE##Type::verifyValue(llvm::function_ref<::mlir::InFlightDiagnostic()> emitError,            \
                                                const llvm::APInt &value) const                                        \
    {                                                                                                                  \
        return CONDITION ? failure() : success();                                                                      \
    }

} // namespace symbolic
} // namespace mlir

#include "Dialect/Symbolic/IR/SymbolicTypesInterfaces.h.inc"
