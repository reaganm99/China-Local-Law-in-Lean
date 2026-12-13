import Std

/- 《铜仁市传统村落保护发展条例》
铜仁市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
-/

namespace LocalLaw.«贵州省».«铜仁市».«铜仁市传统村落保护发展条例»

/- 原文
第三条　传统村落保护发展坚持保护为先、利用为基、传承为本，科学规划、突出特色、兼顾发展，政府主导、村民自治、社会参与的原则，体现铸牢中华民族共同体意识的要求。
-/

/- 治理参与原则。核对政府主导、村民自治和社会参与 -/
def observesGovernancePrinciples (governmentLed autonomous participatory : Bool) : Bool :=
  governmentLed && autonomous && participatory

theorem withoutVillagerAutonomy (g p : Bool) :
    observesGovernancePrinciples g false p = false := by
  cases g <;> rfl

example : observesGovernancePrinciples true true true = true := rfl
example : observesGovernancePrinciples true true false = false := rfl

end LocalLaw.«贵州省».«铜仁市».«铜仁市传统村落保护发展条例»
