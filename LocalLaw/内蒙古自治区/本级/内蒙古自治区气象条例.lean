import Std

/- 《内蒙古自治区气象条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2024-03-26，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区气象条例»

/- 原文
第二十六条　外国的组织或者个人经批准在自治区行政区域内单独或者与国内有关单位、个人合作进行气象探测，获得的气象资料必须报自治区气象主管机构，提供者享有使用权。
-/

/- 境外主体气象资料报送。外国组织或个人获批在自治区内开展气象探测，所获资料须报自治区气象主管机构。 -/
def foreignSurveyReportingDue (foreignActor approved insideRegion obtainedData : Bool) : Bool :=
  foreignActor && approved && insideRegion && obtainedData

theorem foreignSurveyWithoutDataDoesNotTriggerReporting (foreignActor approved insideRegion : Bool) :
    foreignSurveyReportingDue foreignActor approved insideRegion false = false := by
  simp [foreignSurveyReportingDue]

example : foreignSurveyReportingDue true true true true = true := by decide
example : foreignSurveyReportingDue true true false true = false := by decide

/- 原文
第三十条　经自治区技术监督部门授权的气象计量检定单位承担指定区域内气象计量器具的定期检定工作。
禁止使用未经检定、检定不合格或者超过检定有效期的气象计量器具。
-/

/- 气象计量器具使用。未经检定、检定不合格或超出有效期的气象计量器具禁止使用。 -/
def meteorologicalInstrumentUseProhibited (verified passed withinValidity : Bool) : Bool :=
  !verified || !passed || !withinValidity

theorem expiredMeteorologicalInstrumentProhibited (verified passed : Bool) :
    meteorologicalInstrumentUseProhibited verified passed false = true := by
  simp [meteorologicalInstrumentUseProhibited]

example : meteorologicalInstrumentUseProhibited true true true = false := by decide
example : meteorologicalInstrumentUseProhibited true false true = true := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区气象条例»
