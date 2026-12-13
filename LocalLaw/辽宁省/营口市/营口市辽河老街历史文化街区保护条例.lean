import Std

/- 《营口市辽河老街历史文化街区保护条例》
营口市人民代表大会常务委员会 · 索引公布日 2020-12-16，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa
-/

namespace LocalLaw.«辽宁省».«营口市».«营口市辽河老街历史文化街区保护条例»

/- 原文
第三十条　辽河老街历史文化街区核心保护范围内的消防设施、消防通道，应当按照有关的消防技术标准和规范设置，并保持消防通道畅通。确因保护历史文化街区的需要，无法按照标准和规范设置的，由市应急管理部门会同市住房和城乡建设部门制订相应的防火安全保障方案，由应急管理部门监督方案的实施。
-/

/- 核心保护范围内消防设施和消防通道设置的例外程序。确因保护街区需要而无法依规范设置时，由市应急管理部门会同市住房和城乡建设部门制订方案，应急管理部门监督实施。 -/
def exceptionalFireProcedure (inCore unableDueToProtection jointPlan oversight : Bool) : Prop :=
  inCore = true → unableDueToProtection = true → jointPlan = true ∧ oversight = true

theorem exceptionRequiresJointPlanAndOversight
    (inCore unableDueToProtection jointPlan oversight : Bool)
    (h : exceptionalFireProcedure inCore unableDueToProtection jointPlan oversight)
    (hc : inCore = true) (hp : unableDueToProtection = true) :
    jointPlan = true ∧ oversight = true :=
  h hc hp

example : exceptionalFireProcedure true true true true := by
  unfold exceptionalFireProcedure
  decide

example : ¬ exceptionalFireProcedure true true true false := by
  unfold exceptionalFireProcedure
  decide

end LocalLaw.«辽宁省».«营口市».«营口市辽河老街历史文化街区保护条例»
