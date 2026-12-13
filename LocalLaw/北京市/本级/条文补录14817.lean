import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第十三条（节选）　学生父母或者其他监护人应当依法履行监护责任，加强对学生的安全教育；
义务履行逐份记录核对
-/
def check_d83eea7a6cd1_13 : Rule :=
  ⟨"学生父母或者其他监护人", .duty, "依法履行监护责任，加强对学生的安全教育"⟩
theorem rule_d83eea7a6cd1_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_d83eea7a6cd1_13 s allSeen xs = positive check_d83eea7a6cd1_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d83eea7a6cd1_13 x) ∧
    (review check_d83eea7a6cd1_13 s allSeen xs = negative check_d83eea7a6cd1_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d83eea7a6cd1_13 xs = .no) :=
  ⟨positive_iff check_d83eea7a6cd1_13 s allSeen xs, negative_iff check_d83eea7a6cd1_13 s allSeen xs⟩
example : tests check_d83eea7a6cd1_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
