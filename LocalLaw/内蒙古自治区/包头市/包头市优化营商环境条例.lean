import Std

/- 《包头市优化营商环境条例》
包头市人民代表大会常务委员会 · 索引公布日 2026-06-01，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市优化营商环境条例»

/- 原文
第二十六条　市、旗县区人民政府应当推动“高效办成一件事”，拓展适用领域和范围，将需要多个部门办理或者跨层级办理，关联性强、办理量大、办理时间相对集中的多个政务服务事项一窗受理、集成办理。
-/

/- 政务服务集成办理。多个事项需多部门或跨层级办理，且关联性强、办理量大、办理时间相对集中。 -/
def eligibleForIntegratedService
    (multiAgency crossLevel closelyRelated highVolume clusteredTiming : Bool) : Bool :=
  (multiAgency || crossLevel) && closelyRelated && highVolume && clusteredTiming

theorem crossLevelQualifies (multiAgency : Bool) :
    eligibleForIntegratedService multiAgency true true true true = true := by
  cases multiAgency <;> decide

example : eligibleForIntegratedService true false true true true = true := by decide
example : eligibleForIntegratedService true true false true true = false := by decide

/- 原文
第二十九条　市、旗县区人民政府有关部门应当根据法定权责编制告知承诺和容缺受理事项清单，明确告知承诺和容缺受理的具体内容、要求以及违反承诺应当承担的法律责任，并向社会公布。
-/

/- 告知承诺和容缺受理事项清单。有关部门应依法定权责编制事项清单，明确具体内容、要求和违诺法律责任，并向社会公布。 -/
def checklistDutyFulfilled
    (withinAuthority contentsSpecified requirementsSpecified liabilitySpecified published : Bool) : Bool :=
  withinAuthority && contentsSpecified && requirementsSpecified && liabilitySpecified && published

theorem publicationRequired (withinAuthority contentsSpecified requirementsSpecified liabilitySpecified : Bool) :
    checklistDutyFulfilled withinAuthority contentsSpecified requirementsSpecified liabilitySpecified false = false := by
  simp [checklistDutyFulfilled]

example : checklistDutyFulfilled true true true true true = true := by decide
example : checklistDutyFulfilled true true true false true = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市优化营商环境条例»
