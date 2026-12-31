#ifndef DIALECT_SYMBOLIC_TYPES_
#define DIALECT_SYMBOLIC_TYPES_

include "SymbolicDialect.td"
include "mlir/IR/AttrTypeBase.td"
include "mlir/IR/Interfaces.td"

def NumericTypeInterface : TypeInterface<"NumericTypeInterface">
{
    let cppNamespace = "::mlir::symbolic";
    let methods = [
        InterfaceMethod<[{Gets the inner type}],
                        "::mlir::Type",
                        "getInnerType",
                        (ins),
                        /*methodBody=*/"",
                        /*defaultImplementation=*/[{
                            return $_type.getInnerType();
                        }]>,
        InterfaceMethod<[{Returns whether the type is signed or not}],
                        "bool",
                        "isSigned",
                        (ins)>,
    ];
}

class Symbolic_Type<string name, string typeMnemonic, list<Trait> traits = []> : TypeDef<Symbolic_Dialect, name, traits>
{
    let mnemonic = typeMnemonic;
}

class Symbolic_NumericType<string name, string typeMnemonic, list<Trait> traits = []>
    : TypeDef<Symbolic_Dialect, name,
              !listconcat([DeclareTypeInterfaceMethods<NumericTypeInterface>], traits)>
{
    let mnemonic = typeMnemonic;
}

def Natural : ConfinedAttr<I32Attr, [IntPositive]>,
              Symbolic_NumericType<"Natural", "natural">
{
    let summary = "A natural number";
    let parameters = (ins "mlir::IntegerType" : $innerType);
    let assemblyFormat = "`<` $innerType `>`";
}

def Integer : Symbolic_NumericType<"Integer", "integer">
{
    let summary = "An integer number";
    let parameters = (ins "mlir::IntegerType" : $innerType);
    let assemblyFormat = "`<` $innerType `>`";
}

def Float : Symbolic_NumericType<"Float", "float">
{
    let summary = "An float number";
    let parameters = (ins "mlir::FloatType" : $innerType);
    let assemblyFormat = "`<` $innerType `>`";
}

def Complex : Symbolic_NumericType<"Complex", "complex">
{
    let summary = "A complex number";
    let parameters = (ins "mlir::ComplexType" : $innerType);
    let assemblyFormat = "`<` $innerType `>`";
}

def Numeric : AnyTypeOf<[ Natural, Integer, Float, Complex ]>;

def SymExpr : Symbolic_Type<"SymExpr", "expr">
{
    let summary = "A symbolic expression";
    let parameters = (ins Numeric : $innerType, "bool" : $isSigned);
    let assemblyFormat = "`<` $innerType `,` struct($isSigned) `>`";
}

#endif // DIALECT_SYMBOLIC_TYPES_
