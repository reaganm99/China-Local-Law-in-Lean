import Std

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
淄博市人民代表大会常务委员会 · 索引公布日 2020-09-28，施行日 2020-09-28
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市户外广告设置和建筑物外立面保持整洁管理条例»

/- 原文
第六条　任何单位和个人对违反本条例的行为有权举报、投诉，城市管理主管部门和其他相关部门应当及时调查处理。
-/

/- 投诉举报与部门处理。单位或个人可以举报投诉违反条例的行为；主管部门和相关部门应及时调查处理 -/
def complaintHandlingDue (isUnit isPerson violation report complaint relevantDepartment : Bool) : Bool :=
  (isUnit || isPerson) && violation && (report || complaint) && relevantDepartment

theorem individualComplaintRequiresPromptHandling :
    complaintHandlingDue false true true false true true = true := by decide

example : complaintHandlingDue true false true true false true = true := by decide
example : complaintHandlingDue false true false false true true = false := by decide

/- 原文
第三十八条　违反本条例规定，区县城市管理主管部门责令设置人限期拆除户外广告设施或者牌匾，逾期不拆除的，依法强制拆除。
-/

/- 依法强制拆除的条件。区县城市管理主管部门责令设置人限期拆除违法户外广告设施或牌匾，逾期未拆除时依法强制拆除 -/
def removalEnforcementApplies (violation districtOrder outdoorAd signboard expired removed : Bool) : Bool :=
  violation && districtOrder && (outdoorAd || signboard) && expired && !removed

theorem overdueSignRemovalTriggersEnforcement :
    removalEnforcementApplies true true false true true false = true := by decide

example : removalEnforcementApplies true true true false true false = true := by decide
example : removalEnforcementApplies true true true false true true = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市户外广告设置和建筑物外立面保持整洁管理条例»
