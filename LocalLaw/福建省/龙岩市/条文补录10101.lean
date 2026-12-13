import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第二十七条（节选）　民办中小学校、幼儿园建设用地为教育用地，未经依法批准不得改变用地性质。
单项禁止记录核对
-/
def check_7629b2acbbe3_27 : Rule :=
  ⟨"民办中小学校、幼儿园建设用地为教育用地，未经依法批准", ["不得改变用地性质"]⟩
theorem rule_7629b2acbbe3_27 (e : Evidence) :
    (review check_7629b2acbbe3_27 e = .noneOccurred ↔
      check_7629b2acbbe3_27.prohibitions ≠ [] ∧ e.scope check_7629b2acbbe3_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7629b2acbbe3_27.prohibitions, e.occurred s = .no) ∧
    (review check_7629b2acbbe3_27 e = .prohibitedSeen ↔
      check_7629b2acbbe3_27.prohibitions ≠ [] ∧ e.scope check_7629b2acbbe3_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7629b2acbbe3_27.prohibitions, e.occurred s = .yes) :=
  outcomes check_7629b2acbbe3_27 e
example : tests check_7629b2acbbe3_27 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第二十条（节选）　因街巷空间限制无法实行雨污分流的，雨污合流排入城市污水收集系统，不得直接排入河道。
单项禁止记录核对
-/
def check_2a2e8e301f15_20 : Rule :=
  ⟨"因街巷空间限制无法实行雨污分流的，雨污合流排入城市污水收集系统，", ["不得直接排入河道"]⟩
theorem rule_2a2e8e301f15_20 (e : Evidence) :
    (review check_2a2e8e301f15_20 e = .noneOccurred ↔
      check_2a2e8e301f15_20.prohibitions ≠ [] ∧ e.scope check_2a2e8e301f15_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2a2e8e301f15_20.prohibitions, e.occurred s = .no) ∧
    (review check_2a2e8e301f15_20 e = .prohibitedSeen ↔
      check_2a2e8e301f15_20.prohibitions ≠ [] ∧ e.scope check_2a2e8e301f15_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2a2e8e301f15_20.prohibitions, e.occurred s = .yes) :=
  outcomes check_2a2e8e301f15_20 e
example : tests check_2a2e8e301f15_20 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
