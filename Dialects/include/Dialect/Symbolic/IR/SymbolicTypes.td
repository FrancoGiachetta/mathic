#ifndef DIALECT_SYMBOLIC_TYPES_
#define DIALECT_SYMBOLIC_TYPES_

include "SymbolicDialect.td"
include "SymbolicTypesInterfaces.td"
include "mlir/IR/AttrTypeBase.td"
include "mlir/IR/Interfaces.td"

class Symbolic_Type<string name, string typeMnemonic, list<Trait> traits = []> : TypeDef<Symbolic_Dialect, name, traits>
{
    let mnemonic = typeMnemonic;
}

class Symbolic_NumericType<string name, string typeMnemonic, list<Trait> traits = []>
    : TypeDef<Symbolic_Dialect, name, !listconcat([DeclareTypeInterfaceMethods<NumericTypeInterface>], traits)>
{
    let mnemonic = typeMnemonic;
}

def Natural : Symbolic_NumericType<"Natural", "natural">
{
    let summary = "A natural number";
    let parameters = (ins "mlir::IntegerType":$innerType);
    let assemblyFormat = "`<` $innerType `>`";
}

def Integer : Symbolic_NumericType<"Integer", "integer">
{
    let summary = "An integer number";
    let parameters = (ins "mlir::IntegerType":$innerType);
    let assemblyFormat = "`<` $innerType `>`";
}

def Float : Symbolic_NumericType<"Float", "float">
{
    let summary = "An float number";
    let parameters = (ins "mlir::FloatType":$innerType);
    let assemblyFormat = "`<` $innerType `>`";
}

def Complex : Symbolic_NumericType<"Complex", "complex">
{
    let summary = "A complex number";
    let parameters = (ins "mlir::ComplexType":$innerType);
    let assemblyFormat = "`<` $innerType `>`";
}

def Numeric : AnyTypeOf<[Natural, Integer, Float, Complex]>;

def SymExpr : Symbolic_Type<"SymExpr", "expr">
{
    let summary = "A symbolic expression";
    let parameters = (ins Numeric:$innerType);
    let assemblyFormat = "`<` $innerType `>`";
}

#endif // DIALECT_SYMBOLIC_TYPES_
