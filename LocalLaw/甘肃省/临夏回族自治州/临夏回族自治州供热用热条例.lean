import Std

/- 《临夏回族自治州供热用热条例》
临夏回族自治州人民代表大会常务委员会 · 索引公布日 2024-04-19，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
-/

namespace LocalLaw.«甘肃省».«临夏回族自治州».«临夏回族自治州供热用热条例»

/- 原文
第十条　供热工程竣工验收时，建设单位应当事先七日内告知供热单位，供热单位全程参与。验收合格的，建设单位应当在验收合格之日起十五日内到县（市）人民政府住房和城乡建设行政主管部门备案并提供供热工程档案资料。
未经验收或者验收不合格的供热用热工程和设施，不得投入使用。
-/

/- 竣工验收合格后的备案。以验收合格后经过的天数表示备案时限，且备案时提供工程档案资料。 -/
def acceptedProjectFilingCompliant (daysSinceAcceptance : Nat)
    (filedWithCountyHousingAuthority suppliedProjectArchives : Bool) : Bool :=
  decide (daysSinceAcceptance ≤ 15) &&
    filedWithCountyHousingAuthority && suppliedProjectArchives

theorem acceptedProjectFilingRequirements (days : Nat) (filed archives : Bool) :
    acceptedProjectFilingCompliant days filed archives = true ↔
      days ≤ 15 ∧ filed = true ∧ archives = true := by
  simp [acceptedProjectFilingCompliant, Bool.and_eq_true, and_assoc]

example : acceptedProjectFilingCompliant 15 true true = true := by decide
example : acceptedProjectFilingCompliant 16 true true = false := by decide
example : acceptedProjectFilingCompliant 15 true false = false := by decide

/- 原文
第十九条　热用户变更用热面积及其他用热事项的，应当到供热单位办理变更手续并签订变更合同。
在不影响其他热用户正常采暖和共用供热设施安全运行的前提下，热用户要求暂停供热的，应当在当年的10月1日前向供热单位提出申请，供热单位不得拒绝申请。分户控制的热用户，由供热单位关闭入户阀门。未分户控制的，在采取有效拆装措施后，供热单位予以办理手续。
办理停热的热用户应当在供热期开始前向供热单位交纳用热费用百分之二十的供热设施基础热用费。
-/

/- 暂停供热申请。将申请日期与当年十月一日比较，并分别核对其他用户正常采暖和共用设施安全运行。 -/
def heatingSuspensionMandatoryAcceptance
    (beforeOctoberFirst otherUsersHeatingUnaffected sharedFacilitiesSafe : Bool) : Bool :=
  beforeOctoberFirst && otherUsersHeatingUnaffected && sharedFacilitiesSafe

theorem heatingSuspensionCannotBeRefused (early unaffected safe : Bool) :
    heatingSuspensionMandatoryAcceptance early unaffected safe = true ↔
      early = true ∧ unaffected = true ∧ safe = true := by
  simp [heatingSuspensionMandatoryAcceptance, Bool.and_eq_true, and_assoc]

example : heatingSuspensionMandatoryAcceptance true true true = true := by decide
example : heatingSuspensionMandatoryAcceptance false true true = false := by decide
example : heatingSuspensionMandatoryAcceptance true true false = false := by decide

end LocalLaw.«甘肃省».«临夏回族自治州».«临夏回族自治州供热用热条例»
