import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第十四条（节选）　属于私人、家庭的单项统计调查资料，未经本人同意，不得泄露。
单项禁止记录核对
-/
def check_411e0661be46_14 : Rule :=
  ⟨"属于私人、家庭的单项统计调查资料，未经本人同意，", ["不得泄露"]⟩
theorem rule_411e0661be46_14 (e : Evidence) :
    (review check_411e0661be46_14 e = .noneOccurred ↔
      check_411e0661be46_14.prohibitions ≠ [] ∧ e.scope check_411e0661be46_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_411e0661be46_14.prohibitions, e.occurred s = .no) ∧
    (review check_411e0661be46_14 e = .prohibitedSeen ↔
      check_411e0661be46_14.prohibitions ≠ [] ∧ e.scope check_411e0661be46_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_411e0661be46_14.prohibitions, e.occurred s = .yes) :=
  outcomes check_411e0661be46_14 e
example : tests check_411e0661be46_14 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第二十八条（节选）　互联网上网服务营业场所、营业性歌舞娱乐场所以及其他法律、法规规定未成年人不宜进入的场所，不得接待未成年人。
单项禁止记录核对
-/
def check_6ebf0ceac28a_28 : Rule :=
  ⟨"互联网上网服务营业场所、营业性歌舞娱乐场所以及其他法律、法规规定未成年人不宜进入的场所，", ["不得接待未成年人"]⟩
theorem rule_6ebf0ceac28a_28 (e : Evidence) :
    (review check_6ebf0ceac28a_28 e = .noneOccurred ↔
      check_6ebf0ceac28a_28.prohibitions ≠ [] ∧ e.scope check_6ebf0ceac28a_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6ebf0ceac28a_28.prohibitions, e.occurred s = .no) ∧
    (review check_6ebf0ceac28a_28 e = .prohibitedSeen ↔
      check_6ebf0ceac28a_28.prohibitions ≠ [] ∧ e.scope check_6ebf0ceac28a_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6ebf0ceac28a_28.prohibitions, e.occurred s = .yes) :=
  outcomes check_6ebf0ceac28a_28 e
example : tests check_6ebf0ceac28a_28 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
