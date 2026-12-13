import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《天水市武山旋鼓舞保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ae7ed4328f1
原文节选
第六条（节选）　市、武山县人民政府及其相关部门应当通过报刊、广播、电视、互联网等新闻媒体，加强对武山旋鼓舞保护传承工作的宣传，提升社会公众的保护意识。
义务履行逐份记录核对
-/
def check_d69c52f8a0f0_6 : Rule :=
  ⟨"市、武山县人民政府及其相关部门", .duty, "通过报刊、广播、电视、互联网等新闻媒体，加强对武山旋鼓舞保护传承工作的宣传，提升社会公众的保护意识"⟩
theorem rule_d69c52f8a0f0_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_d69c52f8a0f0_6 s allSeen xs = positive check_d69c52f8a0f0_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d69c52f8a0f0_6 x) ∧
    (review check_d69c52f8a0f0_6 s allSeen xs = negative check_d69c52f8a0f0_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d69c52f8a0f0_6 xs = .no) :=
  ⟨positive_iff check_d69c52f8a0f0_6 s allSeen xs, negative_iff check_d69c52f8a0f0_6 s allSeen xs⟩
example : tests check_d69c52f8a0f0_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
