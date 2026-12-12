import Std

/- 《江苏省乡村振兴促进条例》
江苏省人民代表大会常务委员会 · 索引公布日 2022-11-25，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
-/

namespace LocalLaw.«江苏省».«本级».«江苏省乡村振兴促进条例»

/- 原文
第六十六条　县级以上地方人民政府应当建立城乡一体的常住人口社区化管理体制，促进在城镇稳定就业和生活的农民在城镇自愿落户，不得以退出土地承包经营权、宅基地使用权和集体收益分配权等作为农民进城落户的条件。
-/

/- 农民进城落户的权益保障。不得将退出条文列出的三类权益作为进城落户条件。 -/
def listedSettlementConditionsAllowed
    (requiresContractRightSurrender requiresHomesteadRightSurrender
      requiresCollectiveIncomeRightSurrender : Bool) : Bool :=
  !(requiresContractRightSurrender || requiresHomesteadRightSurrender ||
    requiresCollectiveIncomeRightSurrender)

theorem homestead_surrender_condition_prohibited :
    listedSettlementConditionsAllowed false true false = false := by
  decide

example : listedSettlementConditionsAllowed false false false = true := by decide
example : listedSettlementConditionsAllowed false false true = false := by decide

/- 原文
第七十八条　在符合国土空间规划和用途管制的前提下，农村集体经济组织经法定程序可以将废弃的集体公益性建设用地、依法收回的闲置宅基地转变为集体经营性建设用地，依法通过出让、出租等方式由单位或者个人使用。
-/

/- 集体经营性建设用地转换。农村集体经济组织转换条文所列用地，须符合国土空间规划和用途管制，并履行法定程序。 -/
inductive RuralConversionLand where
  | abandonedCollectivePublicWelfareConstruction
  | lawfullyRecoveredIdleHomestead
  | other

def listedLandConversionAllowed (land : RuralConversionLand)
    (spatialPlanCompliant useControlCompliant statutoryProcedure : Bool) : Bool :=
  match land with
  | .abandonedCollectivePublicWelfareConstruction
  | .lawfullyRecoveredIdleHomestead =>
    spatialPlanCompliant && useControlCompliant && statutoryProcedure
  | .other => false

theorem conversion_requires_statutory_procedure (land : RuralConversionLand) :
    listedLandConversionAllowed land true true false = false := by
  cases land <;> decide

example : listedLandConversionAllowed .lawfullyRecoveredIdleHomestead true true true = true := by
  decide
example : listedLandConversionAllowed .abandonedCollectivePublicWelfareConstruction
    true false true = false := by decide
example : listedLandConversionAllowed .other true true true = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省乡村振兴促进条例»
