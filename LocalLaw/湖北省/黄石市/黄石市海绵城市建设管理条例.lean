import Std

/- 《黄石市海绵城市建设管理条例》
黄石市人民代表大会常务委员会 · 索引公布日 2024-06-26，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
-/

namespace LocalLaw.«湖北省».«黄石市».«黄石市海绵城市建设管理条例»

/- 原文
第三十三条　建设、设计、施工、监理、施工图审查机构等单位违反本条例的行为，按照相关规定记入本市建筑市场信用监管系统。
-/

/- 条文所列及纳入相关规定的单位。单位违反本条例的行为，按照相关规定记入本市建筑市场信用监管系统。 -/
def triggersConstructionCreditRecording
    (coveredEntity violatesOrdinance applicableRules : Bool) : Bool :=
  coveredEntity && violatesOrdinance && applicableRules

theorem noOrdinanceViolationDoesNotTriggerRecording
    (coveredEntity applicableRules : Bool) :
    triggersConstructionCreditRecording coveredEntity false applicableRules = false := by
  simp [triggersConstructionCreditRecording]

example : triggersConstructionCreditRecording true true true = true := by decide
example : triggersConstructionCreditRecording true false true = false := by decide

end LocalLaw.«湖北省».«黄石市».«黄石市海绵城市建设管理条例»
