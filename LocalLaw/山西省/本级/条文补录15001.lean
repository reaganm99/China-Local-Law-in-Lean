import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第二十一条（节选）　森林公园核心景观区和城郊森林公园内，除必要的保护和辅助设施外，不得建设住宿、餐饮、购物、娱乐等永久性设施。
单项禁止记录核对
-/
def check_11f5a6be7026_21 : Rule :=
  ⟨"森林公园核心景观区和城郊森林公园内，除必要的保护和辅助设施外，", ["不得建设住宿、餐饮、购物、娱乐等永久性设施"]⟩
theorem rule_11f5a6be7026_21 (e : Evidence) :
    (review check_11f5a6be7026_21 e = .noneOccurred ↔
      check_11f5a6be7026_21.prohibitions ≠ [] ∧ e.scope check_11f5a6be7026_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_11f5a6be7026_21.prohibitions, e.occurred s = .no) ∧
    (review check_11f5a6be7026_21 e = .prohibitedSeen ↔
      check_11f5a6be7026_21.prohibitions ≠ [] ∧ e.scope check_11f5a6be7026_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_11f5a6be7026_21.prohibitions, e.occurred s = .yes) :=
  outcomes check_11f5a6be7026_21 e
example : tests check_11f5a6be7026_21 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
