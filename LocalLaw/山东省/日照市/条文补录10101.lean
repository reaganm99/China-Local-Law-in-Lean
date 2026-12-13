import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第二十八条（节选）　任何单位或者个人不得伪造、擅自制造日照绿茶防伪溯源专用标识，或者销售伪造、擅自制造的日照绿茶防伪溯源专用标识，或者为伪造、擅自制造日照绿茶防伪溯源专用标识提供便利条件或者其他帮助。
单项禁止记录核对
-/
def check_c8919a5c769c_28 : Rule :=
  ⟨"任何单位或者个人", ["不得伪造、擅自制造日照绿茶防伪溯源专用标识，或者销售伪造、擅自制造的日照绿茶防伪溯源专用标识，或者为伪造、擅自制造日照绿茶防伪溯源专用标识提供便利条件或者其他帮助"]⟩
theorem rule_c8919a5c769c_28 (e : Evidence) :
    (review check_c8919a5c769c_28 e = .noneOccurred ↔
      check_c8919a5c769c_28.prohibitions ≠ [] ∧ e.scope check_c8919a5c769c_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c8919a5c769c_28.prohibitions, e.occurred s = .no) ∧
    (review check_c8919a5c769c_28 e = .prohibitedSeen ↔
      check_c8919a5c769c_28.prohibitions ≠ [] ∧ e.scope check_c8919a5c769c_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c8919a5c769c_28.prohibitions, e.occurred s = .yes) :=
  outcomes check_c8919a5c769c_28 e
example : tests check_c8919a5c769c_28 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
