import Std

/- 《晋城市村庄规划建设条例》
晋城市人民代表大会常务委员会 · 索引公布日 2019-12-06，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市村庄规划建设条例»

/- 原文
第十条　村庄规划的规划期限一般为十五年，自规划批准之日起计算。
-/

/- 普通规划期限。通常期限为十五年，自规划批准时起算 -/
def ordinaryPlanElapsed (approvalYear observationYear : Nat) : Bool :=
  decide (approvalYear + 15 ≤ observationYear)

theorem ordinaryPlanMaturesAtFifteen (approvalYear : Nat) :
    ordinaryPlanElapsed approvalYear (approvalYear + 15) = true := by
  simp [ordinaryPlanElapsed]

example : ordinaryPlanElapsed 2020 2035 = true := by decide
example : ordinaryPlanElapsed 2020 2034 = false := by decide

/- 原文
第二十九条　鼓励和支持各类金融机构创新服务模式，为农业农村发展提供金融支持。
-/

/- 金融服务鼓励。鼓励各类金融机构创新服务模式以支持农业农村发展 -/
def withinRuralFinanceEncouragement
    (financialInstitution innovativeService supportsAgriculturalAndRuralDevelopment : Bool) :
    Bool :=
  financialInstitution && innovativeService && supportsAgriculturalAndRuralDevelopment

theorem innovativeRuralFinanceEncouraged :
    withinRuralFinanceEncouragement true true true = true := by decide

example : withinRuralFinanceEncouragement true true true = true := by decide
example : withinRuralFinanceEncouragement true false true = false := by decide
example : withinRuralFinanceEncouragement true true false = false := by decide

end LocalLaw.«山西省».«晋城市».«晋城市村庄规划建设条例»
