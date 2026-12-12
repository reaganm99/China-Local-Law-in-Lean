import Std

/- 《宁夏回族自治区矿产资源管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2025-09-29，施行日 2025-09-29
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区矿产资源管理条例»

/- 原文
第十九条　县级以上人民政府自然资源主管部门在审批发证后，应当将有关资料报上级自然资源主管部门备案。
-/

/- 审批发证后的逐级备案。县级以上人民政府自然资源主管部门审批发证后，将有关资料报上级自然资源主管部门备案。 -/
def superiorFilingDue (countyOrAbove approved issued : Bool) : Bool :=
  countyOrAbove && approved && issued

theorem filingRequiresApprovalAndIssuance (countyOrAbove approved : Bool) :
    superiorFilingDue countyOrAbove approved false = false := by
  simp [superiorFilingDue]

example : superiorFilingDue true true true = true := by decide
example : superiorFilingDue true true false = false := by decide
example : superiorFilingDue false true true = false := by decide

/- 原文
第三十四条　上级自然资源主管部门对下级自然资源主管部门的违法或者不适当行政管理行为，有权予以撤销。对下级自然资源主管部门应当给予探矿权人、采矿权人行政处罚而不给予行政处罚的，有权责令改正。
-/

/- 行政处罚遗漏的监督。下级自然资源主管部门应当给予探矿权人或采矿权人行政处罚而未给予的，上级自然资源主管部门有权责令改正。 -/
def mayOrderPenaltyCorrection (isRightsHolder penaltyRequired penaltyIssued : Bool) : Bool :=
  isRightsHolder && penaltyRequired && !penaltyIssued

theorem issuedPenaltyRemovesOmission (isRightsHolder penaltyRequired : Bool) :
    mayOrderPenaltyCorrection isRightsHolder penaltyRequired true = false := by
  simp [mayOrderPenaltyCorrection]

example : mayOrderPenaltyCorrection true true false = true := by decide
example : mayOrderPenaltyCorrection true true true = false := by decide
example : mayOrderPenaltyCorrection true false false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区矿产资源管理条例»
