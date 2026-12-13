import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第三十条（节选）　教育部门应当按照当地人民政府有关规定及时通知幼儿园、中小学校、中等职业学校采取停课措施；
义务履行逐份记录核对
-/
def check_5f9258328499_30 : Rule :=
  ⟨"教育部门", .duty, "按照当地人民政府有关规定及时通知幼儿园、中小学校、中等职业学校采取停课措施"⟩
theorem rule_5f9258328499_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_5f9258328499_30 s allSeen xs = positive check_5f9258328499_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5f9258328499_30 x) ∧
    (review check_5f9258328499_30 s allSeen xs = negative check_5f9258328499_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5f9258328499_30 xs = .no) :=
  ⟨positive_iff check_5f9258328499_30 s allSeen xs, negative_iff check_5f9258328499_30 s allSeen xs⟩
example : tests check_5f9258328499_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
