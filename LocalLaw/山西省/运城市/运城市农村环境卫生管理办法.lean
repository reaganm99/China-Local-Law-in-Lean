import Std

/- 《运城市农村环境卫生管理办法》
运城市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-07
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
-/

namespace LocalLaw.«山西省».«运城市».«运城市农村环境卫生管理办法»

/- 原文
第三条　农村环境卫生管理应当坚持政府主导、村民参与、因地制宜、注重长效的原则，逐步实现农村环境卫生管理的规范化、精细化和长效化。
-/

/- 农村环境卫生管理的原则。列举政府主导、村民参与、因地制宜、注重长效四项原则。 -/
def managementPrinciples (governmentLead villagersParticipate localAdaptation longTermFocus : Bool) : Bool :=
  governmentLead && villagersParticipate && localAdaptation && longTermFocus

theorem managementPrinciplesRequireParticipation (governmentLead localAdaptation longTermFocus : Bool) :
    managementPrinciples governmentLead false localAdaptation longTermFocus = false := by
  cases governmentLead <;> rfl

example : managementPrinciples true true true true = true := by decide
example : managementPrinciples true true false true = false := by decide

/- 原文
第十四条　农村生活垃圾不得丢弃、扬撒、倾倒和堆放在以下区域：
（一）公路路面、公路用地范围内和桥梁、涵洞两侧；
（二）铁路线路安全保护区；
（三）沟渠、池塘、河流、湖泊和水库等水体；
（四）林带、绿地和绿篱等公共区域；
（五）其他非指定的地点。
-/

/- 农村生活垃圾的禁止行为及地点。列举四种垃圾处置行为和禁止地点，并以其他非指定地点兜底。 -/
inductive RuralWasteAction where
  | discard | scatter | dump | pile | collect

def ruralWasteForbidden (action : RuralWasteAction) (listedLocation designated : Bool) : Bool :=
  match action with
  | .discard | .scatter | .dump | .pile => listedLocation || !designated
  | .collect => false

theorem listedSitesProhibitDumping (designated : Bool) :
    ruralWasteForbidden .dump true designated = true := by
  rfl

example : ruralWasteForbidden .pile false false = true := by decide
example : ruralWasteForbidden .scatter false true = false := by decide

end LocalLaw.«山西省».«运城市».«运城市农村环境卫生管理办法»


/- 《运城市农村环境卫生管理办法》
运城市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-07
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
-/

namespace LocalLaw.«山西省».«运城市».«运城市农村环境卫生管理办法».Extra26

/- 原文
第二十六条　县（市、区）人民政府自然资源主管部门将农村生活垃圾处理、公共厕所和农村污水处理等设施建设用地纳入土地利用总体规划、村庄规划和乡镇总体规划。
-/

/- 全文。县市区自然资源主管部门应将所列农村设施用地纳入土地利用总体规划、村庄规划和乡镇总体规划。 -/
def ruralLandPlanRequirement26 (countyLevelNaturalResources facilityLand wasteTreatment publicToilet wastewater : Bool) : Bool := countyLevelNaturalResources && facilityLand && (wasteTreatment || publicToilet || wastewater)
theorem ruralLandPlanRequirement26Positive : ruralLandPlanRequirement26 true true false true false = true := rfl
example : ruralLandPlanRequirement26 true true false true false = true := rfl
example : ruralLandPlanRequirement26 false true true false true = false := rfl

end LocalLaw.«山西省».«运城市».«运城市农村环境卫生管理办法».Extra26
