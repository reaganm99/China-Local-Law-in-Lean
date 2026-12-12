import Std

/- 《宁夏回族自治区国土空间规划条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区国土空间规划条例»

/- 原文
第十六条　国土空间规划报送审批前，组织编制机关应当将规划草案予以公告，并采取论证会、听证会或者其他方式征求专家和公众的意见。公告时间不得少于三十日。
国土空间规划组织编制机关应当在国土空间规划批准后三十日内将国土空间规划向社会公布。法律、行政法规规定不得公开的内容除外。
-/

/- 国土空间规划审批前征求意见和批准后公布。报批前公告规划草案并征求专家和公众意见，公告至少三十日。批准后三十日内向社会公布可公开内容。 -/
def planningPublicationComplies
    (draftAnnounced expertOpinionsSolicited publicOpinionsSolicited : Bool)
    (draftNoticeDays : Nat) (publicationDayForDisclosableContent : Option Nat) : Bool :=
  draftAnnounced && expertOpinionsSolicited && publicOpinionsSolicited &&
    decide (30 ≤ draftNoticeDays) &&
    match publicationDayForDisclosableContent with
    | some day => decide (day ≤ 30)
    | none => false

theorem planningPublication_compliesAtThirtyDays :
    planningPublicationComplies true true true 30 (some 30) = true := by decide

example : planningPublicationComplies true true true 31 (some 29) = true := by decide
example : planningPublicationComplies true true true 29 (some 30) = false := by decide
example : planningPublicationComplies true true true 30 (some 31) = false := by decide

/- 原文
第五十三条　建设工程竣工验收前，建设单位或者个人应当向设区的市、县（市、区）人民政府自然资源主管部门申请规划核实。设区的市、县（市、区）人民政府自然资源主管部门应当自受理申请之日起十日内对建设工程是否符合规划许可内容进行核实。
未经核实或者经核实不符合规划许可内容的，建设单位或者个人不得组织竣工验收。
-/

/- 工程竣工验收前的规划核实。主管部门应在受理后十日内核实是否符合规划许可。未经核实或者核实不符合许可内容的，建设单位或者个人不得组织竣工验收。 -/
def planningVerificationTimely (daysSinceAcceptance : Nat) : Bool :=
  decide (daysSinceAcceptance ≤ 10)

def completionAcceptanceProhibited (verificationResult : Option Bool) : Bool :=
  verificationResult != some true

theorem completionAcceptanceProhibited_withoutConformingVerification
    (result : Option Bool) (h : result ≠ some true) :
    completionAcceptanceProhibited result = true := by
  cases result with
  | none => decide
  | some conforms =>
    cases conforms with
    | false => decide
    | true => exact False.elim (h rfl)

example : completionAcceptanceProhibited none = true := by decide
example : completionAcceptanceProhibited (some true) = false := by decide
example : planningVerificationTimely 10 = true := by decide
example : planningVerificationTimely 11 = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区国土空间规划条例»
