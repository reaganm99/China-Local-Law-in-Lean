import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《鸡西市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143a0c8531379
原文节选
第四条（节选）　市、县（市、区）、乡（镇）人民政府应当坚持以教育引导、源头治理、疏堵结合等方式，抵制违背公序良俗祭祀行为，引导和规范城乡居民文明祭祀。
义务履行逐份记录核对
-/
def check_9d5192c0df9d_4 : Rule :=
  ⟨"市、县（市、区）、乡（镇）人民政府", .duty, "坚持以教育引导、源头治理、疏堵结合等方式，抵制违背公序良俗祭祀行为，引导和规范城乡居民文明祭祀"⟩
theorem rule_9d5192c0df9d_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_9d5192c0df9d_4 s allSeen xs = positive check_9d5192c0df9d_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9d5192c0df9d_4 x) ∧
    (review check_9d5192c0df9d_4 s allSeen xs = negative check_9d5192c0df9d_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9d5192c0df9d_4 xs = .no) :=
  ⟨positive_iff check_9d5192c0df9d_4 s allSeen xs, negative_iff check_9d5192c0df9d_4 s allSeen xs⟩
example : tests check_9d5192c0df9d_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
