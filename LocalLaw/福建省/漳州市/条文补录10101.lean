import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《漳州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
原文节选
第十五条（节选）　海绵城市建设内容纳入竣工验收范围，未经验收或者验收不合格的建设项目，不得交付使用。
单项禁止记录核对
-/
def check_643663e2c9d1_15 : Rule :=
  ⟨"海绵城市建设内容纳入竣工验收范围，未经验收或者验收不合格的建设项目，", ["不得交付使用"]⟩
theorem rule_643663e2c9d1_15 (e : Evidence) :
    (review check_643663e2c9d1_15 e = .noneOccurred ↔
      check_643663e2c9d1_15.prohibitions ≠ [] ∧ e.scope check_643663e2c9d1_15.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_643663e2c9d1_15.prohibitions, e.occurred s = .no) ∧
    (review check_643663e2c9d1_15 e = .prohibitedSeen ↔
      check_643663e2c9d1_15.prohibitions ≠ [] ∧ e.scope check_643663e2c9d1_15.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_643663e2c9d1_15.prohibitions, e.occurred s = .yes) :=
  outcomes check_643663e2c9d1_15 e
example : tests check_643663e2c9d1_15 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
