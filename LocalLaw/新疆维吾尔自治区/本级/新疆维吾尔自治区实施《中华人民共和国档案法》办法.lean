import Std

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2024-12-02，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国档案法》办法»

/- 原文
第四条　各级人民政府应当加强档案工作，把档案事业纳入本地区国民经济和社会发展规划，将档案事业发展经费列入财政预算，健全相关工作体系，完善考核评价机制，协调解决档案工作中的重大问题，推动档案信息化建设。
-/

/- 人民政府的规划与预算义务。各级人民政府应将档案事业纳入本地区国民经济和社会发展规划，并将档案事业发展经费列入财政预算。 -/
def archivePlanningAndBudget (includedInDevelopmentPlan includedInFiscalBudget : Bool) : Bool :=
  includedInDevelopmentPlan && includedInFiscalBudget

theorem archivePlanningRequiresBudget :
    archivePlanningAndBudget true false = false := rfl

example : archivePlanningAndBudget true true = true := by decide
example : archivePlanningAndBudget false true = false := by decide

/- 原文
第二十一条　机关、团体、企业事业单位和其他组织，应当依法向有关档案馆移交档案。电子档案自形成之日起五年内向有关档案馆移交。
-/

/- 电子档案移交期限及接收方。电子档案自形成之日起五年内向有关档案馆移交。比较实际移交日期与五年期限届满日期。 -/
def electronicArchiveTransfer (relevantArchive : Bool) (transferDate deadline : Nat) : Prop :=
  relevantArchive = true ∧ transferDate ≤ deadline

theorem lateElectronicTransferFails (relevantArchive : Bool) (transferDate deadline : Nat)
    (late : deadline < transferDate) :
    ¬ electronicArchiveTransfer relevantArchive transferDate deadline := by
  intro transfer
  exact (Nat.not_le_of_gt late) transfer.2

example : electronicArchiveTransfer true 100 100 := by
  unfold electronicArchiveTransfer
  decide

example : ¬ electronicArchiveTransfer false 99 100 := by
  unfold electronicArchiveTransfer
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国档案法》办法»
