import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《河北省乡村环境保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f1bf9db1096
原文节选
第八条（节选）　企业事业单位和其他生产经营者应当采取措施，防止、减少对乡村环境造成污染、破坏；
义务履行逐份记录核对
-/
def check_7b6cd4d00a7e_8 : Rule :=
  ⟨"企业事业单位和其他生产经营者", .duty, "采取措施，防止、减少对乡村环境造成污染、破坏"⟩
theorem rule_7b6cd4d00a7e_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_7b6cd4d00a7e_8 s allSeen xs = positive check_7b6cd4d00a7e_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7b6cd4d00a7e_8 x) ∧
    (review check_7b6cd4d00a7e_8 s allSeen xs = negative check_7b6cd4d00a7e_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7b6cd4d00a7e_8 xs = .no) :=
  ⟨positive_iff check_7b6cd4d00a7e_8 s allSeen xs, negative_iff check_7b6cd4d00a7e_8 s allSeen xs⟩
example : tests check_7b6cd4d00a7e_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
