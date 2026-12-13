import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第四十条（节选）　市、县级市（区）、镇人民政府应当鼓励、支持单位和个人采用出资、捐资、捐赠、设立基金、提供技术服务或者以建筑物、构筑物出租、入股等方式参与历史文化名城名镇保护利用。
义务履行逐份记录核对
-/
def check_906544868dc1_40 : Rule :=
  ⟨"市、县级市（区）、镇人民政府", .duty, "鼓励、支持单位和个人采用出资、捐资、捐赠、设立基金、提供技术服务或者以建筑物、构筑物出租、入股等方式参与历史文化名城名镇保护利用"⟩
theorem rule_906544868dc1_40 (s allSeen : Fact) (xs : List Entry) :
    (review check_906544868dc1_40 s allSeen xs = positive check_906544868dc1_40.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_906544868dc1_40 x) ∧
    (review check_906544868dc1_40 s allSeen xs = negative check_906544868dc1_40.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_906544868dc1_40 xs = .no) :=
  ⟨positive_iff check_906544868dc1_40 s allSeen xs, negative_iff check_906544868dc1_40 s allSeen xs⟩
example : tests check_906544868dc1_40 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第十九条（节选）　林业行政主管部门应当为农村绿化建设提供技术指导和服务。
义务履行逐份记录核对
-/
def check_737f61e9ffd7_19 : Rule :=
  ⟨"林业行政主管部门", .duty, "为农村绿化建设提供技术指导和服务"⟩
theorem rule_737f61e9ffd7_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_737f61e9ffd7_19 s allSeen xs = positive check_737f61e9ffd7_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_737f61e9ffd7_19 x) ∧
    (review check_737f61e9ffd7_19 s allSeen xs = negative check_737f61e9ffd7_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_737f61e9ffd7_19 xs = .no) :=
  ⟨positive_iff check_737f61e9ffd7_19 s allSeen xs, negative_iff check_737f61e9ffd7_19 s allSeen xs⟩
example : tests check_737f61e9ffd7_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
