import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
原文节选
第十一条（节选）　通过施工现场的车辆应遵守施工现场秩序，服从施工现场管理人员的指挥，不得损坏施工路面及其设施。
单项禁止记录核对
-/
def check_6a80de6dc6a8_11 : Rule :=
  ⟨"通过施工现场的车辆应遵守施工现场秩序，服从施工现场管理人员的指挥，", ["不得损坏施工路面及其设施"]⟩
theorem rule_6a80de6dc6a8_11 (e : Evidence) :
    (review check_6a80de6dc6a8_11 e = .noneOccurred ↔
      check_6a80de6dc6a8_11.prohibitions ≠ [] ∧ e.scope check_6a80de6dc6a8_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6a80de6dc6a8_11.prohibitions, e.occurred s = .no) ∧
    (review check_6a80de6dc6a8_11 e = .prohibitedSeen ↔
      check_6a80de6dc6a8_11.prohibitions ≠ [] ∧ e.scope check_6a80de6dc6a8_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6a80de6dc6a8_11.prohibitions, e.occurred s = .yes) :=
  outcomes check_6a80de6dc6a8_11 e
example : tests check_6a80de6dc6a8_11 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第二十三条（节选）　自动驾驶汽车道路测试主体开展道路测试活动，不得搭载与测试无关的人员或者货物。
单项禁止记录核对
-/
def check_4f34282a3343_23 : Rule :=
  ⟨"自动驾驶汽车道路测试主体开展道路测试活动，", ["不得搭载与测试无关的人员或者货物"]⟩
theorem rule_4f34282a3343_23 (e : Evidence) :
    (review check_4f34282a3343_23 e = .noneOccurred ↔
      check_4f34282a3343_23.prohibitions ≠ [] ∧ e.scope check_4f34282a3343_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4f34282a3343_23.prohibitions, e.occurred s = .no) ∧
    (review check_4f34282a3343_23 e = .prohibitedSeen ↔
      check_4f34282a3343_23.prohibitions ≠ [] ∧ e.scope check_4f34282a3343_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4f34282a3343_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_4f34282a3343_23 e
example : tests check_4f34282a3343_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
