import Std

/- 《通化市浑江流域水环境保护条例》
通化市人民代表大会常务委员会 · 索引公布日 2021-06-02，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
-/

namespace LocalLaw.«吉林省».«通化市».«通化市浑江流域水环境保护条例»

/- 原文
第二十五条　市、县两级人民政府应当对农村污水处理设施统筹规划、建设和管理，逐步扩大污水收集管网覆盖面，推进农村污水集中处理。
城镇污水管网能够延伸到农村区域的，应当接入城镇污水管网，进行集中处理。
鼓励和支持采用人工湿地、生态沟渠、生物滤池等污水净化和生态治理措施，对未接入城镇污水管网的农村污水进行收集和处理。
-/

/- 第二款所规定的农村污水接管和集中处理。城镇污水管网能够延伸到农村区域时，农村污水应当接入该管网并进行集中处理。 -/
def ruralNetworkRequirement (canExtend connected centrallyTreated : Bool) : Prop :=
  canExtend = true → connected = true ∧ centrallyTreated = true

theorem extendable_network_requires_central_treatment
    (canExtend connected centrallyTreated : Bool)
    (extensionPossible : canExtend = true) (untreated : centrallyTreated = false) :
    ¬ ruralNetworkRequirement canExtend connected centrallyTreated := by
  intro compliant
  have treated := (compliant extensionPossible).2
  rw [untreated] at treated
  contradiction

example : ruralNetworkRequirement true true true := by
  intro _
  exact ⟨rfl, rfl⟩

example : ¬ ruralNetworkRequirement true true false := by
  exact extendable_network_requires_central_treatment true true false rfl rfl

example : ruralNetworkRequirement false false false := by
  intro impossible
  contradiction

end LocalLaw.«吉林省».«通化市».«通化市浑江流域水环境保护条例»
