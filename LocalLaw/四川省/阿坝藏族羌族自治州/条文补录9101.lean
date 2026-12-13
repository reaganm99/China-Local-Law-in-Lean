import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《阿坝藏族羌族自治州藏语言文字条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656b1486e60834
原文节选
第十条（节选）　具备条件的中等职业学校、高等院校可以开设藏语言文字专业以及用藏语言文字授课的相关专业学科。
可选行为逐份记录核对
-/
def check_13bff76714e9_10 : Rule :=
  ⟨"具备条件的中等职业学校、高等院校", .permission, "开设藏语言文字专业以及用藏语言文字授课的相关专业学科"⟩
theorem rule_13bff76714e9_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_13bff76714e9_10 s allSeen xs = positive check_13bff76714e9_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_13bff76714e9_10 x) ∧
    (review check_13bff76714e9_10 s allSeen xs = negative check_13bff76714e9_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_13bff76714e9_10 xs = .no) :=
  ⟨positive_iff check_13bff76714e9_10 s allSeen xs, negative_iff check_13bff76714e9_10 s allSeen xs⟩
example : tests check_13bff76714e9_10 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
