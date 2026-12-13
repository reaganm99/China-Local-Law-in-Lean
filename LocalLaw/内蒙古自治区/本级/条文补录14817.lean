import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第十九条（节选）　旗县级以上人民政府应当采取措施壮大县域经济，发展优势特色产业，增强县域经济实力；
义务履行逐份记录核对
-/
def check_c79355125bd7_19 : Rule :=
  ⟨"旗县级以上人民政府", .duty, "采取措施壮大县域经济，发展优势特色产业，增强县域经济实力"⟩
theorem rule_c79355125bd7_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_c79355125bd7_19 s allSeen xs = positive check_c79355125bd7_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c79355125bd7_19 x) ∧
    (review check_c79355125bd7_19 s allSeen xs = negative check_c79355125bd7_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c79355125bd7_19 xs = .no) :=
  ⟨positive_iff check_c79355125bd7_19 s allSeen xs, negative_iff check_c79355125bd7_19 s allSeen xs⟩
example : tests check_c79355125bd7_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
