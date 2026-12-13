import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第三十七条（节选）　市人大常委会应当将办理代表建议、批评和意见的综合情况报告印发下一次市人民代表大会会议。
义务履行逐份记录核对
-/
def check_f8b6c7fc22d6_37 : Rule :=
  ⟨"市人大常委会", .duty, "将办理代表建议、批评和意见的综合情况报告印发下一次市人民代表大会会议"⟩
theorem rule_f8b6c7fc22d6_37 (s allSeen : Fact) (xs : List Entry) :
    (review check_f8b6c7fc22d6_37 s allSeen xs = positive check_f8b6c7fc22d6_37.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f8b6c7fc22d6_37 x) ∧
    (review check_f8b6c7fc22d6_37 s allSeen xs = negative check_f8b6c7fc22d6_37.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f8b6c7fc22d6_37 xs = .no) :=
  ⟨positive_iff check_f8b6c7fc22d6_37 s allSeen xs, negative_iff check_f8b6c7fc22d6_37 s allSeen xs⟩
example : tests check_f8b6c7fc22d6_37 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《厦门市归侨侨眷权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
原文节选
第二条（节选）　政府相关部门应当密切配合，依照各自职能保障归侨、侨眷的合法权益。
义务履行逐份记录核对
-/
def check_7d9ddf058f06_2 : Rule :=
  ⟨"政府相关部门", .duty, "密切配合，依照各自职能保障归侨、侨眷的合法权益"⟩
theorem rule_7d9ddf058f06_2 (s allSeen : Fact) (xs : List Entry) :
    (review check_7d9ddf058f06_2 s allSeen xs = positive check_7d9ddf058f06_2.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7d9ddf058f06_2 x) ∧
    (review check_7d9ddf058f06_2 s allSeen xs = negative check_7d9ddf058f06_2.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7d9ddf058f06_2 xs = .no) :=
  ⟨positive_iff check_7d9ddf058f06_2 s allSeen xs, negative_iff check_7d9ddf058f06_2 s allSeen xs⟩
example : tests check_7d9ddf058f06_2 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
