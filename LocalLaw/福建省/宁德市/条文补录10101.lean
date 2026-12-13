import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《宁德市霍童溪流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19ba8cf7a4f0c
原文节选
第二十三条（节选）　在流域饮用水水源保护区和干流、一级支流沿岸一重山范围内，禁止开采矿产，禁止种植会引起土壤退化、污染地表水的速生树种。
并列禁止记录核对
-/
def check_7d4f54d272e5_23 : Rule :=
  ⟨"在流域饮用水水源保护区和干流、一级支流沿岸一重山范围内，", ["禁止开采矿产", "禁止种植会引起土壤退化、污染地表水的速生树种"]⟩
theorem rule_7d4f54d272e5_23 (e : Evidence) :
    (review check_7d4f54d272e5_23 e = .noneOccurred ↔
      check_7d4f54d272e5_23.prohibitions ≠ [] ∧ e.scope check_7d4f54d272e5_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7d4f54d272e5_23.prohibitions, e.occurred s = .no) ∧
    (review check_7d4f54d272e5_23 e = .prohibitedSeen ↔
      check_7d4f54d272e5_23.prohibitions ≠ [] ∧ e.scope check_7d4f54d272e5_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7d4f54d272e5_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_7d4f54d272e5_23 e
example : tests check_7d4f54d272e5_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement
