import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第二十七条（节选）　占用住宅小区共有的道路或者其他场地用于停放汽车的车位，属于业主共有，不得出售、附赠。
单项禁止记录核对
-/
def check_fc821af5943a_27 : Rule :=
  ⟨"占用住宅小区共有的道路或者其他场地用于停放汽车的车位，属于业主共有，", ["不得出售、附赠"]⟩
theorem rule_fc821af5943a_27 (e : Evidence) :
    (review check_fc821af5943a_27 e = .noneOccurred ↔
      check_fc821af5943a_27.prohibitions ≠ [] ∧ e.scope check_fc821af5943a_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fc821af5943a_27.prohibitions, e.occurred s = .no) ∧
    (review check_fc821af5943a_27 e = .prohibitedSeen ↔
      check_fc821af5943a_27.prohibitions ≠ [] ∧ e.scope check_fc821af5943a_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fc821af5943a_27.prohibitions, e.occurred s = .yes) :=
  outcomes check_fc821af5943a_27 e
example : tests check_fc821af5943a_27 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《亳州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4a2d452e75
原文节选
第六条（节选）　住宅电梯使用单位是电梯使用安全的责任主体，对电梯安全使用负责，住宅电梯未明确使用单位的，不得投入使用。
单项禁止记录核对
-/
def check_d66c86b18850_6 : Rule :=
  ⟨"住宅电梯使用单位是电梯使用安全的责任主体，对电梯安全使用负责，住宅电梯未明确使用单位的，", ["不得投入使用"]⟩
theorem rule_d66c86b18850_6 (e : Evidence) :
    (review check_d66c86b18850_6 e = .noneOccurred ↔
      check_d66c86b18850_6.prohibitions ≠ [] ∧ e.scope check_d66c86b18850_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d66c86b18850_6.prohibitions, e.occurred s = .no) ∧
    (review check_d66c86b18850_6 e = .prohibitedSeen ↔
      check_d66c86b18850_6.prohibitions ≠ [] ∧ e.scope check_d66c86b18850_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d66c86b18850_6.prohibitions, e.occurred s = .yes) :=
  outcomes check_d66c86b18850_6 e
example : tests check_d66c86b18850_6 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
