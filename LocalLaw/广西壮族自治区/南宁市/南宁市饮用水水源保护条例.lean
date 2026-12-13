import Std

/- 《南宁市饮用水水源保护条例》
南宁市人民代表大会常务委员会 · 索引公布日 2014-06-16
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128431eb00297
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市饮用水水源保护条例»

/- 原文
第十二条　根据饮用水水源保护的要求，以保护区内的水质能满足相应标准为前提，划定饮用水水源保护区和饮用水备用水源保护区。
饮用水水源保护区划分为一级保护区、二级保护区，必要时在二级保护区外划定准保护区。
-/

/- 保护区划定的水质前提和饮用水水源保护区分级。两类保护区以满足相应水质标准为前提，饮用水水源一级、二级保护区以外的准保护区在必要时划定，且位于二级保护区之外 -/
inductive WaterProtectionZone where
  | primary | secondary | reserveSource | quasi

def meetsDelineationConditions (zone : WaterProtectionZone)
    (meetsStandard necessary outsideSecondary : Bool) : Bool :=
  meetsStandard &&
    match zone with
    | .quasi => necessary && outsideSecondary
    | .primary | .secondary | .reserveSource => true

theorem quasiZoneRequiresNecessity (outsideSecondary : Bool) :
    meetsDelineationConditions .quasi true false outsideSecondary = false := rfl

example : meetsDelineationConditions .quasi true true true = true := rfl
example : meetsDelineationConditions .quasi true true false = false := rfl
example : meetsDelineationConditions .reserveSource false true true = false := rfl

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市饮用水水源保护条例»
