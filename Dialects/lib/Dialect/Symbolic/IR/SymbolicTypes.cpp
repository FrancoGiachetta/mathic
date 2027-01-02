#include "Dialect/Symbolic/IR/SymbolicTypes.h"
#include "Dialect/Symbolic/IR/SymbolicTypesInterfaces.h"
#include "mlir/IR/BuiltinTypes.h"
#include "mlir/Support/LLVM.h"
#include "llvm/Support/LogicalResult.h"

namespace mlir
{
namespace symbolic
{
#include "Dialect/Symbolic/IR/SymbolicTypesInterfaces.cpp.inc"

// ----------------------------------------- //
// Natural Type
// ----------------------------------------- //

TYPE_VERIFY_VALUE(Natural, value.isNegative() || value.isZero())

bool NaturalType::isSigned() const
{
    return false;
}

// ----------------------------------------- //
// Integer Type
// ----------------------------------------- //

TYPE_VERIFY_VALUE(Integer, false)

bool IntegerType::isSigned() const
{
    return true;
}

// ----------------------------------------- //
// Float Type
// ----------------------------------------- //

TYPE_VERIFY_VALUE(Float, false)

bool FloatType::isSigned() const
{
    return true;
}

// ----------------------------------------- //
// Complex Type
// ----------------------------------------- //

TYPE_VERIFY_VALUE(Complex, false)

bool ComplexType::isSigned() const
{
    return true;
}

} // namespace symbolic
} // namespace mlir
