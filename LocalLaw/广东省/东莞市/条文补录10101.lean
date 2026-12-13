import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文节选
第十条（节选）　零散工业废水的收集、储存设施不得存在滴、漏、渗、溢现象，不得与生活用水、雨水或者其它液体的收集、储存设施相连通。
并列禁止记录核对
-/
def check_5075cc15ef91_10 : Rule :=
  ⟨"零散工业废水的收集、储存设施", ["不得存在滴、漏、渗、溢现象", "不得与生活用水、雨水或者其它液体的收集、储存设施相连通"]⟩
theorem rule_5075cc15ef91_10 (e : Evidence) :
    (review check_5075cc15ef91_10 e = .noneOccurred ↔
      check_5075cc15ef91_10.prohibitions ≠ [] ∧ e.scope check_5075cc15ef91_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5075cc15ef91_10.prohibitions, e.occurred s = .no) ∧
    (review check_5075cc15ef91_10 e = .prohibitedSeen ↔
      check_5075cc15ef91_10.prohibitions ≠ [] ∧ e.scope check_5075cc15ef91_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5075cc15ef91_10.prohibitions, e.occurred s = .yes) :=
  outcomes check_5075cc15ef91_10 e
example : tests check_5075cc15ef91_10 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
