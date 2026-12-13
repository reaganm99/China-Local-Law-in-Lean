import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《四平市农田水网条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601636452174a
原文节选
第八条（节选）　村民应当按照决定出资或者投劳；
义务履行逐份记录核对
-/
def check_ce6e5b1b7f3e_8 : Rule :=
  ⟨"村民", .duty, "按照决定出资或者投劳"⟩
theorem rule_ce6e5b1b7f3e_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_ce6e5b1b7f3e_8 s allSeen xs = positive check_ce6e5b1b7f3e_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ce6e5b1b7f3e_8 x) ∧
    (review check_ce6e5b1b7f3e_8 s allSeen xs = negative check_ce6e5b1b7f3e_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ce6e5b1b7f3e_8 xs = .no) :=
  ⟨positive_iff check_ce6e5b1b7f3e_8 s allSeen xs, negative_iff check_ce6e5b1b7f3e_8 s allSeen xs⟩
example : tests check_ce6e5b1b7f3e_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
