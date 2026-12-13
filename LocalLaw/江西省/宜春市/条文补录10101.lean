import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《宜春市四方井水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019556d0c3c7394f
原文节选
第十五条（节选）　四方井水库饮用水水源保护范围内禁止在经营活动中使用含磷洗涤用品，鼓励居民使用无磷洗涤用品。
单项禁止记录核对
-/
def check_8c1344660cc4_15 : Rule :=
  ⟨"四方井水库饮用水水源保护范围内", ["禁止在经营活动中使用含磷洗涤用品，鼓励居民使用无磷洗涤用品"]⟩
theorem rule_8c1344660cc4_15 (e : Evidence) :
    (review check_8c1344660cc4_15 e = .noneOccurred ↔
      check_8c1344660cc4_15.prohibitions ≠ [] ∧ e.scope check_8c1344660cc4_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8c1344660cc4_15.prohibitions, e.occurred s = .no) ∧
    (review check_8c1344660cc4_15 e = .prohibitedSeen ↔
      check_8c1344660cc4_15.prohibitions ≠ [] ∧ e.scope check_8c1344660cc4_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8c1344660cc4_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_8c1344660cc4_15 e
example : tests check_8c1344660cc4_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《宜春市温汤地热水资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9
原文节选
第十二条（节选）　在开采井保护区、采补平衡井保护区内，除第十一条规定外，禁止私采地下水，以及未经论证进行建筑桩基础施工和地下钻探施工。
单项禁止记录核对
-/
def check_5d64c4002b64_12 : Rule :=
  ⟨"在开采井保护区、采补平衡井保护区内，除第十一条规定外，", ["禁止私采地下水，以及未经论证进行建筑桩基础施工和地下钻探施工"]⟩
theorem rule_5d64c4002b64_12 (e : Evidence) :
    (review check_5d64c4002b64_12 e = .noneOccurred ↔
      check_5d64c4002b64_12.prohibitions ≠ [] ∧ e.scope check_5d64c4002b64_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5d64c4002b64_12.prohibitions, e.occurred s = .no) ∧
    (review check_5d64c4002b64_12 e = .prohibitedSeen ↔
      check_5d64c4002b64_12.prohibitions ≠ [] ∧ e.scope check_5d64c4002b64_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5d64c4002b64_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_5d64c4002b64_12 e
example : tests check_5d64c4002b64_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
