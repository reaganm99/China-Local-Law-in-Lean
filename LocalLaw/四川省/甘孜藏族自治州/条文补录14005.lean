import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《甘孜藏族自治州饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b8fcba0337b
原文节选
第二十四条（节选）　饮用水水源二级保护区、准保护区内的禁止行为，按照《中华人民共和国水污染防治法》、《四川省饮用水水源保护管理条例》等法律、法规的规定执行。
单项禁止记录核对
-/
def check_723ccc214c44_24 : Rule :=
  ⟨"饮用水水源二级保护区、准保护区内的", ["禁止行为，按照《中华人民共和国水污染防治法》、《四川省饮用水水源保护管理条例》等法律、法规的规定执行"]⟩
theorem rule_723ccc214c44_24 (e : Evidence) :
    (review check_723ccc214c44_24 e = .noneOccurred ↔
      check_723ccc214c44_24.prohibitions ≠ [] ∧ e.scope check_723ccc214c44_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_723ccc214c44_24.prohibitions, e.occurred s = .no) ∧
    (review check_723ccc214c44_24 e = .prohibitedSeen ↔
      check_723ccc214c44_24.prohibitions ≠ [] ∧ e.scope check_723ccc214c44_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_723ccc214c44_24.prohibitions, e.occurred s = .yes) :=
  outcomes check_723ccc214c44_24 e
example : tests check_723ccc214c44_24 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
