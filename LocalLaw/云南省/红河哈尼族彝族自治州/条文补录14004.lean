import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第二十五条（节选）　三海水域内禁止使用燃油机动船舶。
单项禁止记录核对
-/
def check_edd8197f25fa_25 : Rule :=
  ⟨"三海水域内", ["禁止使用燃油机动船舶"]⟩
theorem rule_edd8197f25fa_25 (e : Evidence) :
    (review check_edd8197f25fa_25 e = .noneOccurred ↔
      check_edd8197f25fa_25.prohibitions ≠ [] ∧ e.scope check_edd8197f25fa_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_edd8197f25fa_25.prohibitions, e.occurred s = .no) ∧
    (review check_edd8197f25fa_25 e = .prohibitedSeen ↔
      check_edd8197f25fa_25.prohibitions ≠ [] ∧ e.scope check_edd8197f25fa_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_edd8197f25fa_25.prohibitions, e.occurred s = .yes) :=
  outcomes check_edd8197f25fa_25 e
example : tests check_edd8197f25fa_25 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
