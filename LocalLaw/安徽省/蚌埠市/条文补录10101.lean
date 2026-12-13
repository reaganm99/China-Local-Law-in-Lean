import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《蚌埠市城市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce63b5847f2
原文节选
第十二条（节选）　按照国土空间规划确定的生活垃圾处理设施用地，未经法定程序，任何单位和个人不得擅自占用或者改变其用途。
单项禁止记录核对
-/
def check_d3ef94b8b963_12 : Rule :=
  ⟨"按照国土空间规划确定的生活垃圾处理设施用地，未经法定程序，任何单位和个人", ["不得擅自占用或者改变其用途"]⟩
theorem rule_d3ef94b8b963_12 (e : Evidence) :
    (review check_d3ef94b8b963_12 e = .noneOccurred ↔
      check_d3ef94b8b963_12.prohibitions ≠ [] ∧ e.scope check_d3ef94b8b963_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d3ef94b8b963_12.prohibitions, e.occurred s = .no) ∧
    (review check_d3ef94b8b963_12 e = .prohibitedSeen ↔
      check_d3ef94b8b963_12.prohibitions ≠ [] ∧ e.scope check_d3ef94b8b963_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d3ef94b8b963_12.prohibitions, e.occurred s = .yes) :=
  outcomes check_d3ef94b8b963_12 e
example : tests check_d3ef94b8b963_12 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
