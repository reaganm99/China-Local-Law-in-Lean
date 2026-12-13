import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文节选
第二十一条（节选）　在石窟保护范围和建设控制地带内不得新设新建宗教活动场所。
单项禁止记录核对
-/
def check_8a715ae5fc2c_21 : Rule :=
  ⟨"在石窟保护范围和建设控制地带内", ["不得新设新建宗教活动场所"]⟩
theorem rule_8a715ae5fc2c_21 (e : Evidence) :
    (review check_8a715ae5fc2c_21 e = .noneOccurred ↔
      check_8a715ae5fc2c_21.prohibitions ≠ [] ∧ e.scope check_8a715ae5fc2c_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8a715ae5fc2c_21.prohibitions, e.occurred s = .no) ∧
    (review check_8a715ae5fc2c_21 e = .prohibitedSeen ↔
      check_8a715ae5fc2c_21.prohibitions ≠ [] ∧ e.scope check_8a715ae5fc2c_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8a715ae5fc2c_21.prohibitions, e.occurred s = .yes) :=
  outcomes check_8a715ae5fc2c_21 e
example : tests check_8a715ae5fc2c_21 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
