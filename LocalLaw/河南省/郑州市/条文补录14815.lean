import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文节选
第五条（节选）　城市街道办事处以及居（村）民委员会，应当在居（村）民中开展依法养犬、文明养犬的宣传教育。
义务履行逐份记录核对
-/
def check_09c82f26625d_5 : Rule :=
  ⟨"城市街道办事处以及居（村）民委员会", .duty, "在居（村）民中开展依法养犬、文明养犬的宣传教育"⟩
theorem rule_09c82f26625d_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_09c82f26625d_5 s allSeen xs = positive check_09c82f26625d_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_09c82f26625d_5 x) ∧
    (review check_09c82f26625d_5 s allSeen xs = negative check_09c82f26625d_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_09c82f26625d_5 xs = .no) :=
  ⟨positive_iff check_09c82f26625d_5 s allSeen xs, negative_iff check_09c82f26625d_5 s allSeen xs⟩
example : tests check_09c82f26625d_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
