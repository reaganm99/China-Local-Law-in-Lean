import Std

/- 《无锡市排水管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市排水管理条例»

/- 原文
第二十二条　核发排水许可证应当具备下列条件：
（一）污水排放口的设置符合排水规划的要求。
（二）排入公共排水设施的水质符合国家、行业和省有关标准的规定。
（三）已按照规定建设相应的污水管网和预处理设施。
（四）已按照规定在排放口设置便于采样和水量计量的专用检测井和计量设备；实行排污许可重点管理的排水户已安装主要水污染排放自动监测设备。
（五）法律、法规规定的其他条件。
-/

/- 排水许可证核发条件。核发须符合规划、水质、管网与预处理、检测井与计量设备及其他法定条件，重点管理排水户另须安装规定的自动监测设备。 -/
def Article22PermitConditions
    (outletMeetsPlan waterMeetsStandards sewerAndPretreatmentBuilt
      samplingWellAndMeterInstalled keyPermitManagement automaticMonitorInstalled
      otherLegalConditionsMet : Bool) : Bool :=
  outletMeetsPlan && waterMeetsStandards && sewerAndPretreatmentBuilt &&
    samplingWellAndMeterInstalled && (!keyPermitManagement || automaticMonitorInstalled) &&
    otherLegalConditionsMet

theorem automaticMonitorRequiredForKeyPermitApplicant (keyPermitManagement : Bool) :
    Article22PermitConditions true true true true keyPermitManagement false true =
      !keyPermitManagement := by
  cases keyPermitManagement <;> rfl

example : Article22PermitConditions true true true true true true true = true := by rfl
example : Article22PermitConditions true true true true true false true = false := by rfl
example : Article22PermitConditions true true true false false false true = false := by rfl

/- 原文
第二十五条　因建设施工需要向公共排水设施临时排放污水的，排水许可证的有效期由排水行政主管部门根据排水状况具体确定，最长不得超过施工期限。
-/

/- 施工临时排水许可有效期。因施工向公共排水设施临时排放污水时，主管部门根据排水状况确定许可证有效期，最长为施工期限。 -/
def Article25TemporaryPermitPeriod
    (determinedByDrainageAuthorityBasedOnConditions : Bool)
    (permitPeriod constructionPeriod : Nat) : Bool :=
  determinedByDrainageAuthorityBasedOnConditions && decide (permitPeriod ≤ constructionPeriod)

theorem temporaryPermitMayMatchConstructionPeriod (constructionPeriod : Nat) :
    Article25TemporaryPermitPeriod true constructionPeriod constructionPeriod = true := by
  simp [Article25TemporaryPermitPeriod]

example : Article25TemporaryPermitPeriod true 4 4 = true := by rfl
example : Article25TemporaryPermitPeriod true 5 4 = false := by rfl
example : Article25TemporaryPermitPeriod false 3 4 = false := by rfl

end LocalLaw.«江苏省».«无锡市».«无锡市排水管理条例»
