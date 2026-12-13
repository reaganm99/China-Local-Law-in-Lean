import Std

/- 《郑州市矿产资源管理条例》
郑州市人民代表大会常务委员会 · 索引公布日 2020-08-05，施行日 2020-08-05
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市矿产资源管理条例»

/- 原文
第三十七条　原料主要靠收购的矿产品加工企业，对符合入选品位和生产工艺要求的矿石，均应收购，避免浪费矿产资源。
-/

/- 矿产品加工企业符合条件矿石的收购义务。主要靠收购原料的企业，对符合入选品位及生产工艺要求矿石均应收购 -/
def orePurchaseResourceDuty (mineralProcessor mainlyPurchasesRawMaterial meetsOreGrade meetsProductionRequirements : Bool) : Bool :=
  mineralProcessor && mainlyPurchasesRawMaterial && meetsOreGrade && meetsProductionRequirements

theorem orePurchaseResourceDutyBoundary :
    orePurchaseResourceDuty true true true true = true ∧ orePurchaseResourceDuty true true true false = false := by decide

example : orePurchaseResourceDuty true true true true = true := by decide
example : orePurchaseResourceDuty true true true false = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市矿产资源管理条例»
