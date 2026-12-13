import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第十二条（节选）　经认定的无公害蔬菜生产基地，除国家和省级重点建设项目外，任何单位和个人均不得征用、占用或改变土地用途。
单项禁止记录核对
-/
def check_903d833d992e_12 : Rule :=
  ⟨"经认定的无公害蔬菜生产基地，除国家和省级重点建设项目外，任何单位和个人均", ["不得征用、占用或改变土地用途"]⟩
theorem rule_903d833d992e_12 (e : Evidence) :
    (review check_903d833d992e_12 e = .noneOccurred ↔
      check_903d833d992e_12.prohibitions ≠ [] ∧ e.scope check_903d833d992e_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_903d833d992e_12.prohibitions, e.occurred s = .no) ∧
    (review check_903d833d992e_12 e = .prohibitedSeen ↔
      check_903d833d992e_12.prohibitions ≠ [] ∧ e.scope check_903d833d992e_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_903d833d992e_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_903d833d992e_12 e
example : tests check_903d833d992e_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第二十五条（节选）　对依法进行的无公害蔬菜质量安全监督检查，经营者不得拒绝。
单项禁止记录核对
-/
def check_903d833d992e_25 : Rule :=
  ⟨"对依法进行的无公害蔬菜质量安全监督检查，经营者", ["不得拒绝"]⟩
theorem rule_903d833d992e_25 (e : Evidence) :
    (review check_903d833d992e_25 e = .noneOccurred ↔
      check_903d833d992e_25.prohibitions ≠ [] ∧ e.scope check_903d833d992e_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_903d833d992e_25.prohibitions, e.occurred s = .no) ∧
    (review check_903d833d992e_25 e = .prohibitedSeen ↔
      check_903d833d992e_25.prohibitions ≠ [] ∧ e.scope check_903d833d992e_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_903d833d992e_25.prohibitions, e.occurred s = .yes) :=
  outcomes check_903d833d992e_25 e
example : tests check_903d833d992e_25 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
