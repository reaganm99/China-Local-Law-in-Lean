import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《临汾市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899bdb04785a6d
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当保障海绵城市建设资金投入，统筹安排海绵城市建设资金；
义务履行逐份记录核对
-/
def check_8fd637efd0d6_22 : Rule :=
  ⟨"市、县（市、区）人民政府", .duty, "保障海绵城市建设资金投入，统筹安排海绵城市建设资金"⟩
theorem rule_8fd637efd0d6_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_8fd637efd0d6_22 s allSeen xs = positive check_8fd637efd0d6_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8fd637efd0d6_22 x) ∧
    (review check_8fd637efd0d6_22 s allSeen xs = negative check_8fd637efd0d6_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8fd637efd0d6_22 xs = .no) :=
  ⟨positive_iff check_8fd637efd0d6_22 s allSeen xs, negative_iff check_8fd637efd0d6_22 s allSeen xs⟩
example : tests check_8fd637efd0d6_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
