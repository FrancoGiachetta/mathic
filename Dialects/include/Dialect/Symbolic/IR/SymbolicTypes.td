#ifndef DIALECT_SYMBOLIC_TYPES_
#define DIALECT_SYMBOLIC_TYPES_

include "SymbolicDialect.td"
include "mlir/IR/AttrTypeBase.td"

class Symbolic_Type<string name, string typeMnemonic, list<Trait> traits = []>
    : TypeDef<Symbolic_Dialect, name, traits>
{
    let mnemonic = typeMnemonic;
}

def SymExpr : Symbolic_Type<"SymExpr", "expr">
{
    let summary = "A symbolic expression";
    let parameters = (ins "mlir::IntegerType" : $innerType, "bool" : $isSigned);
    let assemblyFormat = "`<` $innerType `,` struct($isSigned) `>`";
}

def Natural : ConfinedAttr<I32Attr, [IntPositive]>, Symbolic_Type<"Natural", "natural">
{
    let summary = "A natural number";
    let parameters = (ins "mlir::IntegerType" : $innerType);
    let assemblyFormat = "`<` $innerType `>`";
}

def Integer : Symbolic_Type<"Integer", "integer">
{
    let summary = "An integer number";
    let parameters = (ins "mlir::IntegerType" : $innerType);
    let assemblyFormat = "`<` $innerType `>`";
}

def Float : Symbolic_Type<"Float", "float">
{
    let summary = "An float number";
    let parameters = (ins "mlir::FloatType" : $innerType);
    let assemblyFormat = "`<` $innerType `>`";
}

def Complex : Symbolic_Type<"Complex", "complex">
{
    let summary = "A complex number";
    let parameters = (ins "mlir::ComplexType" : $innerType);
    let assemblyFormat = "`<` $innerType `>`";
}

def Numeric : AnyTypeOf<[ Natural, Integer, Float, Complex ]>;

#endif // DIALECT_SYMBOLIC_TYPES_
