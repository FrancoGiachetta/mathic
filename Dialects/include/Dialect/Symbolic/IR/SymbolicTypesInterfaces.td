#ifndef DIALECT_SYMBOLIC_TYPES_INTERFACES_
#define DIALECT_SYMBOLIC_TYPES_INTERFACES_

include "mlir/IR/OpBase.td"

def NumericTypeInterface : TypeInterface<"NumericTypeInterface">
{
    let cppNamespace = "::mlir::symbolic";
    let methods = [InterfaceMethod<"Gets the inner type", "::mlir::Type", "getInnerType", (ins),
                                   /*methodBody=*/"",
                                   /*defaultImplementation=*/"return $_type.getInnerType();">,
                   InterfaceMethod<"Returns whether the type is signed or not", "bool", "isSigned", (ins)>,
                   InterfaceMethod<"Verifies types' contraints", "::llvm::LogicalResult", "verifyValue",
                                   (ins "::llvm::function_ref<::mlir::InFlightDiagnostic()>":$emitError,
                                       "const ::llvm::APInt &":$value)>,
    ];
}

#endif // DIALECT_SYMBOLIC_TYPES_INTERFACES_
