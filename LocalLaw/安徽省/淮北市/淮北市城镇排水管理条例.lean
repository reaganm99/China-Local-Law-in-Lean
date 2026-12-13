import Std

/- 《淮北市城镇排水管理条例》
淮北市人民代表大会常务委员会 · 索引公布日 2023-11-22，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
-/

namespace LocalLaw.«安徽省».«淮北市».«淮北市城镇排水管理条例»

/- 原文
第三十三条　城镇排水主管部门依法对排水管理工作进行监督检查，对发现的涉及排水相关违法行为，按照相对集中行政处罚权有关规定移交城市管理行政执法部门查处。
-/

/- 排水违法发现后的移交。城镇排水主管部门依法开展监督检查，发现涉及排水的违法行为时，按照相对集中行政处罚权有关规定移交城市管理行政执法部门查处。 -/
inductive DrainageReferralRecipient where
  | cityManagementEnforcement
  deriving DecidableEq

def drainageReferral (foundDrainageViolation applicableRules : Bool) :
    Option DrainageReferralRecipient :=
  if foundDrainageViolation && applicableRules then some .cityManagementEnforcement else none

theorem detectedDrainageViolationGoesToCityEnforcement :
    drainageReferral true true = some .cityManagementEnforcement := by decide

example : drainageReferral false true = none := by decide
example : drainageReferral true false = none := by decide

end LocalLaw.«安徽省».«淮北市».«淮北市城镇排水管理条例»
