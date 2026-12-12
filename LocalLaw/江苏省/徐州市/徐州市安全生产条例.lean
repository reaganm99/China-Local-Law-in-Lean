import Std

/- 《徐州市安全生产条例》
徐州市人民代表大会常务委员会 · 索引公布日 2024-12-09，施行日 2025-02-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市安全生产条例»

/- 原文
第十八条　生产经营单位应当按照有关规定对新进从业人员，离岗时间超过六个月重新上岗或者换岗的人员，从事采用新工艺、新技术、新材料、新设备工作的人员进行上岗前安全操作规程和安全操作技能的教育和培训，未经安全生产教育和培训合格的，不得安排上岗作业或者参与作业。
-/

/- 生产经营单位的上岗前培训。新进、离岗超过六个月后重新上岗、换岗或者采用四类新要素工作的人员，应接受上岗前培训。 -/
def needsPreWorkTraining (newWorker returning changedPost usesNewProcess usesNewTechnology
    usesNewMaterials usesNewEquipment : Bool) (monthsAway : Nat) : Bool :=
  newWorker || (returning && decide (6 < monthsAway)) || changedPost ||
    usesNewProcess || usesNewTechnology || usesNewMaterials || usesNewEquipment

theorem exactlySixMonthsAloneDoesNotTriggerTraining :
    needsPreWorkTraining false true false false false false false 6 = false := by decide

example : needsPreWorkTraining false true false false false false false 7 = true := by decide
example : needsPreWorkTraining false false false false false false false 7 = false := by decide

/- 原文
第四十三条　较大事故由市人民政府组织事故调查组进行调查，也可以授权或者委托有关部门组织事故调查组进行调查；
一般事故由事故发生地县（市、区）人民政府组织事故调查组进行调查，也可以授权或者委托有关部门组织事故调查组进行调查。其中未造成人员死亡、重伤的一般事故，事故发生地县（市、区）人民政府可以委托事故发生单位组织事故调查组进行调查。
事故调查组实行组长负责制。
-/

/- 一般事故调查的委托。县级人民政府可委托事故发生单位组织调查组的条件包括事故为一般事故，且未造成人员死亡或重伤。 -/
def mayDelegateToAccidentUnit (ordinaryAccident death seriousInjury : Bool) : Bool :=
  ordinaryAccident && !death && !seriousInjury

theorem seriousInjuryPrecludesDelegationToAccidentUnit
    (ordinaryAccident death : Bool) :
    mayDelegateToAccidentUnit ordinaryAccident death true = false := by
  cases ordinaryAccident <;> cases death <;> decide

example : mayDelegateToAccidentUnit true false false = true := by decide
example : mayDelegateToAccidentUnit true true false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市安全生产条例»
