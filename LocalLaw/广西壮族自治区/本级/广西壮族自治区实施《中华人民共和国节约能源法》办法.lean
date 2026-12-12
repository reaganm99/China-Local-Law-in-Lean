import Std

/- 《广西壮族自治区实施《中华人民共和国节约能源法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2018-09-30，施行日 2018-09-30
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb1523d80632a
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国节约能源法》办法»

/- 原文
第十条　固定资产投资项目节能审查意见是项目开工建设、竣工验收和运营管理的重要依据。政府投资项目，建设单位应当在报送项目可行性研究报告前取得节能审查机关出具的节能审查意见；企业投资项目，建设单位应当在开工建设前取得节能审查机关出具的节能审查意见。
-/

/- 固定资产投资项目节能审查。政府投资项目在报送可行性研究报告前取得节能审查意见，企业投资项目在开工前取得。 -/
inductive Investor where
  | government
  | enterprise

def energyReviewTimely (investor : Investor) (beforeReport beforeWork : Bool) : Bool :=
  match investor with
  | .government => beforeReport
  | .enterprise => beforeWork

theorem energyReview_deadlineByInvestor (beforeReport beforeWork : Bool) :
    energyReviewTimely .government beforeReport beforeWork = beforeReport ∧
    energyReviewTimely .enterprise beforeReport beforeWork = beforeWork := ⟨rfl, rfl⟩

example : energyReviewTimely .government false true = false := rfl
example : energyReviewTimely .enterprise false true = true := rfl

/- 原文
第三十四条　用能单位阻碍或者拒绝接受节能监督检查的，由县级以上人民政府有关节能监督管理部门按照职权予以警告，责令限期改正；逾期不改正的，可以处五千元以上五万元以下罚款。
-/

/- 逾期不改正阻碍或拒绝接受节能监督检查。经责令限期改正后逾期不改正，可处五千元以上五万元以下罚款。 -/
def inspectionFineAllowed (obstructed refused correctionOrdered overdueUncorrected : Bool)
    (yuan : Nat) : Prop :=
  (obstructed = true ∨ refused = true) ∧ correctionOrdered = true ∧
    overdueUncorrected = true ∧ 5000 ≤ yuan ∧ yuan ≤ 50000

theorem inspectionFine_amountRange (yuan : Nat) :
    inspectionFineAllowed true false true true yuan ↔ 5000 ≤ yuan ∧ yuan ≤ 50000 := by
  simp [inspectionFineAllowed]

example : inspectionFineAllowed false true true true 5000 := by
  unfold inspectionFineAllowed
  decide

example : inspectionFineAllowed true false true true 50000 := by
  unfold inspectionFineAllowed
  decide

example : ¬ inspectionFineAllowed true false true true 50001 := by
  unfold inspectionFineAllowed
  decide

example : ¬ inspectionFineAllowed true false true false 5000 := by
  unfold inspectionFineAllowed
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国节约能源法》办法»
