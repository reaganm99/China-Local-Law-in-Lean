import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文节选
第二十八条（节选）　农村垃圾处置设施、场所的运行管理单位应当按照有关规定、技术标准处置垃圾。
义务履行逐份记录核对
-/
def check_224267fe70b0_28 : Rule :=
  ⟨"农村垃圾处置设施、场所的运行管理单位", .duty, "按照有关规定、技术标准处置垃圾"⟩
theorem rule_224267fe70b0_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_224267fe70b0_28 s allSeen xs = positive check_224267fe70b0_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_224267fe70b0_28 x) ∧
    (review check_224267fe70b0_28 s allSeen xs = negative check_224267fe70b0_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_224267fe70b0_28 xs = .no) :=
  ⟨positive_iff check_224267fe70b0_28 s allSeen xs, negative_iff check_224267fe70b0_28 s allSeen xs⟩
example : tests check_224267fe70b0_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
