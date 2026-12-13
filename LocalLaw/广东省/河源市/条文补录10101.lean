import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文节选
第二十七条（节选）　在承办科学研究、科学普及、文化交流和宣传教育等活动的过程中不得调换、损毁和丢失恐龙化石。
单项禁止记录核对
-/
def check_ba3344b437b2_27 : Rule :=
  ⟨"在承办科学研究、科学普及、文化交流和宣传教育等活动的过程中", ["不得调换、损毁和丢失恐龙化石"]⟩
theorem rule_ba3344b437b2_27 (e : Evidence) :
    (review check_ba3344b437b2_27 e = .noneOccurred ↔
      check_ba3344b437b2_27.prohibitions ≠ [] ∧ e.scope check_ba3344b437b2_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ba3344b437b2_27.prohibitions, e.occurred s = .no) ∧
    (review check_ba3344b437b2_27 e = .prohibitedSeen ↔
      check_ba3344b437b2_27.prohibitions ≠ [] ∧ e.scope check_ba3344b437b2_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ba3344b437b2_27.prohibitions, e.occurred s = .yes) :=
  outcomes check_ba3344b437b2_27 e
example : tests check_ba3344b437b2_27 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
