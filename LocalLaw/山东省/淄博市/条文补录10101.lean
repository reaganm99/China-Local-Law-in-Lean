import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《淄博市人民防空工程建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f334d23321
原文节选
第二十七条（节选）　经划拨的人防工程用地，未经批准，不得改作他用。
单项禁止记录核对
-/
def check_be37a6e5850b_27 : Rule :=
  ⟨"经划拨的人防工程用地，未经批准，", ["不得改作他用"]⟩
theorem rule_be37a6e5850b_27 (e : Evidence) :
    (review check_be37a6e5850b_27 e = .noneOccurred ↔
      check_be37a6e5850b_27.prohibitions ≠ [] ∧ e.scope check_be37a6e5850b_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_be37a6e5850b_27.prohibitions, e.occurred s = .no) ∧
    (review check_be37a6e5850b_27 e = .prohibitedSeen ↔
      check_be37a6e5850b_27.prohibitions ≠ [] ∧ e.scope check_be37a6e5850b_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_be37a6e5850b_27.prohibitions, e.occurred s = .yes) :=
  outcomes check_be37a6e5850b_27 e
example : tests check_be37a6e5850b_27 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第二十八条（节选）　任何单位和个人不得利用信息系统从事危害国家安全，以及损害国家、集体利益和公民合法权益的活动，不得危害信息系统的安全。
并列禁止记录核对
-/
def check_a29dac7b1305_28 : Rule :=
  ⟨"任何单位和个人", ["不得利用信息系统从事危害国家安全，以及损害国家、集体利益和公民合法权益的活动", "不得危害信息系统的安全"]⟩
theorem rule_a29dac7b1305_28 (e : Evidence) :
    (review check_a29dac7b1305_28 e = .noneOccurred ↔
      check_a29dac7b1305_28.prohibitions ≠ [] ∧ e.scope check_a29dac7b1305_28.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a29dac7b1305_28.prohibitions, e.occurred s = .no) ∧
    (review check_a29dac7b1305_28 e = .prohibitedSeen ↔
      check_a29dac7b1305_28.prohibitions ≠ [] ∧ e.scope check_a29dac7b1305_28.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a29dac7b1305_28.prohibitions, e.occurred s = .yes) :=
  outcomes check_a29dac7b1305_28 e
example : tests check_a29dac7b1305_28 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第十六条（节选）　林地使用权流转时,不得将林地改为非林地。
单项禁止记录核对
-/
def check_4eb250060ce2_16 : Rule :=
  ⟨"林地使用权流转时,", ["不得将林地改为非林地"]⟩
theorem rule_4eb250060ce2_16 (e : Evidence) :
    (review check_4eb250060ce2_16 e = .noneOccurred ↔
      check_4eb250060ce2_16.prohibitions ≠ [] ∧ e.scope check_4eb250060ce2_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4eb250060ce2_16.prohibitions, e.occurred s = .no) ∧
    (review check_4eb250060ce2_16 e = .prohibitedSeen ↔
      check_4eb250060ce2_16.prohibitions ≠ [] ∧ e.scope check_4eb250060ce2_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4eb250060ce2_16.prohibitions, e.occurred s = .yes) :=
  outcomes check_4eb250060ce2_16 e
example : tests check_4eb250060ce2_16 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
