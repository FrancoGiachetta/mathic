#include "Dialect/Symbolic/IR/SymbolicTypes.h"
#include "mlir/IR/BuiltinTypes.h"

#include "Dialect/Symbolic/IR/SymbolicTypesInterfaces.cpp.inc"

namespace mlir
{
namespace symbolic
{

bool NaturalType::isSigned() const
{
    return false;
}

bool IntegerType::isSigned() const
{
    return true;
}

bool FloatType::isSigned() const
{
    return true;
}

bool ComplexType::isSigned() const
{
    return true;
}

} // namespace symbolic
} // namespace mlir
