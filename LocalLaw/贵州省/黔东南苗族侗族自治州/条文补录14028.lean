import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第三十六条（节选）　有关人民政府必须采取有效措施削减水污染物排放量，直至出界断面水质达标。
义务履行逐份记录核对
-/
def check_5a1b3fc336a1_36 : Rule :=
  ⟨"有关人民政府", .duty, "采取有效措施削减水污染物排放量，直至出界断面水质达标"⟩
theorem rule_5a1b3fc336a1_36 (s allSeen : Fact) (xs : List Entry) :
    (review check_5a1b3fc336a1_36 s allSeen xs = positive check_5a1b3fc336a1_36.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5a1b3fc336a1_36 x) ∧
    (review check_5a1b3fc336a1_36 s allSeen xs = negative check_5a1b3fc336a1_36.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5a1b3fc336a1_36 xs = .no) :=
  ⟨positive_iff check_5a1b3fc336a1_36 s allSeen xs, negative_iff check_5a1b3fc336a1_36 s allSeen xs⟩
example : tests check_5a1b3fc336a1_36 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
