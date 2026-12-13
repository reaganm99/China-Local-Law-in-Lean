import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第二十七条（节选）　农业农村主管部门和其他有关部门，应当采取措施指导农业生产，防止农业面源污染影响浑江流域水环境。
义务履行逐份记录核对
-/
def check_d69535dbb2d1_27 : Rule :=
  ⟨"农业农村主管部门和其他有关部门", .duty, "采取措施指导农业生产，防止农业面源污染影响浑江流域水环境"⟩
theorem rule_d69535dbb2d1_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_d69535dbb2d1_27 s allSeen xs = positive check_d69535dbb2d1_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d69535dbb2d1_27 x) ∧
    (review check_d69535dbb2d1_27 s allSeen xs = negative check_d69535dbb2d1_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d69535dbb2d1_27 xs = .no) :=
  ⟨positive_iff check_d69535dbb2d1_27 s allSeen xs, negative_iff check_d69535dbb2d1_27 s allSeen xs⟩
example : tests check_d69535dbb2d1_27 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
