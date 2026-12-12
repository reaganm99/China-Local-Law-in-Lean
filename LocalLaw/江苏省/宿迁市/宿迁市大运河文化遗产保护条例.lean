import Std

/- 《宿迁市大运河文化遗产保护条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2023-12-12，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市大运河文化遗产保护条例»

/- 原文
第十条　大运河文化遗产保护名录应当包括文化遗产名称、类别、保护范围、保护措施、传承和利用方式、保护责任人以及相关禁止性行为等。
市文化广电和旅游（文物）部门应当会同自然资源和规划、水利、工业和信息化、住房和城乡建设等部门以及大运河文化遗产所在地县（区）人民政府，定期组织普查、编制和修订保护名录，经市人民政府批准后向社会公布。
-/

/- 保护名录公布的批准程序。大运河文化遗产保护名录应经市人民政府批准后向社会公布。 -/
def catalogReleaseOrder (municipalApprovalAt : Option Nat) (releaseAt : Nat) : Bool :=
  match municipalApprovalAt with
  | some approvalAt => decide (approvalAt < releaseAt)
  | none => false

theorem catalogReleaseAfterMunicipalApproval (approvalAt releaseAt : Nat) :
    catalogReleaseOrder (some approvalAt) releaseAt = true ↔ approvalAt < releaseAt := by
  simp [catalogReleaseOrder]

example : catalogReleaseOrder (some 1) 2 = true := by decide
example : catalogReleaseOrder (some 2) 2 = false := by decide
example : catalogReleaseOrder none 2 = false := by decide

/- 原文
第十二条　本市实行大运河文化遗产保护专家咨询论证制度。大运河文化遗产宿迁段沿线县（区）人民政府及其有关部门在制定保护规划、审批文物保护方案、进行工程建设，或者决定其他涉及大运河文化遗产的重大事项前，应当征求专家意见。
-/

/- 征求专家意见的适用情形。沿线县（区）政府及有关部门办理保护规划制定、文物保护方案审批、工程建设或其他涉及大运河文化遗产的重大事项前须征求专家意见。 -/
inductive HeritageMatter where
  | protectionPlan
  | monumentProtectionApproval
  | construction
  | other (major relatesToHeritage : Bool)

def expertConsultationRequired (coveredAuthority : Bool) (matter : HeritageMatter) : Bool :=
  coveredAuthority && (match matter with
    | .protectionPlan | .monumentProtectionApproval | .construction => true
    | .other major relatesToHeritage => major && relatesToHeritage)

theorem otherMatterTriggersExpertConsultation (coveredAuthority major relates : Bool) :
    expertConsultationRequired coveredAuthority (.other major relates) = true ↔
      coveredAuthority = true ∧ major = true ∧ relates = true := by
  simp [expertConsultationRequired]

example : expertConsultationRequired true .construction = true := by decide
example : expertConsultationRequired true (.other true true) = true := by decide
example : expertConsultationRequired true (.other true false) = false := by decide
example : expertConsultationRequired false .protectionPlan = false := by decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市大运河文化遗产保护条例»
