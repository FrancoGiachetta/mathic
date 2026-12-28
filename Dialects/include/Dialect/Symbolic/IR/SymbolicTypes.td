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

def NumberType : AnyTypeOf<[ NaturalType, IntegerType, FloatType, ComplexType ]>;

def NaturalType : ConfinedAttr<I32Attr, [IntPositive]>, Symblic_Type<"Natural", "natural">
{
    let summary = "A natural number";
    let parameters = (ins "mlir::IntegerType" : $innerType);
    let assemblyFormat = "`<` $innerType `>`";
}

def IntegerType : Symblic_Type<"Integer", "integer">
{
    let summary = "An integer number";
    let parameters = (ins "mlir::IntegerType" : $innerType);
    let assemblyFormat = "`<` $innerType `>`";
}

def FloatType : Symblic_Type<"Float", "float">
{
    let summary = "An float number";
    let parameters = (ins "mlir::FloatType" : $innerType);
    let assemblyFormat = "`<` $innerType `>`";
}

def ComplexType : Symblic_Type<"Complex", "complex">
{
    let summary = "A complex number";
    let parameters = (ins "mlir::ComplexType" : $innerType);
    let assemblyFormat = "`<` $innerType `>`";
}

#endif // DIALECT_SYMBOLIC_TYPES_
