import Std

/- 《广西壮族自治区保护公民举报条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2010-09-29
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857cfed1720
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区保护公民举报条例»

/- 原文
第四条　受理举报机关接到公民以真实单位、姓名的举报后，应在十五日内答复举报人。属于本机关受理范围的举报，应告知举报人予以处理；不属于本机关受理范围的举报，应转有关机关处理，并告知举报人。
-/

/- 实名举报的答复与转办。受理举报机关接到以真实单位、姓名提出的举报后，应于十五日内答复。属本机关受理范围的，告知举报人予以处理；否则转有关机关处理并告知举报人。 -/
def namedReportResponse (realUnit realName withinScope : Bool) (days : Nat)
    (notifyHandling referred notifyReferral : Bool) : Prop :=
  realUnit = true ∧ realName = true →
    days ≤ 15 ∧
      (if withinScope then notifyHandling = true
       else referred = true ∧ notifyReferral = true)

theorem named_report_outside_scope (days : Nat) (notifyHandling referred notifyReferral : Bool) :
    namedReportResponse true true false days notifyHandling referred notifyReferral ↔
      days ≤ 15 ∧ referred = true ∧ notifyReferral = true := by
  simp [namedReportResponse]

example : namedReportResponse true true false 15 false true true := by
  unfold namedReportResponse
  decide

example : ¬ namedReportResponse true true false 15 false true false := by
  unfold namedReportResponse
  decide

/- 原文
第六条　受理举报机关的工作人员与被举报人有利害关系，可能影响案件正确处理的，应当回避。
-/

/- 工作人员回避。受理举报机关工作人员与被举报人有利害关系，且可能影响案件正确处理时应回避。 -/
def reportStaffMustRecuse (hasInterest mayAffectHandling : Bool) : Bool :=
  hasInterest && mayAffectHandling

theorem recusal_requires_possible_impact (hasInterest : Bool) :
    reportStaffMustRecuse hasInterest false = false := by
  cases hasInterest <;> rfl

example : reportStaffMustRecuse true true = true := by decide

example : reportStaffMustRecuse false true = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区保护公民举报条例»
