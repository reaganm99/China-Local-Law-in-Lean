import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第二十条（节选）　港口经营人、船舶修造企业、引航机构应当将船舶进出港、靠离泊、锚泊、试航、引航等动态计划提前报告海事管理机构。
义务履行逐份记录核对
-/
def check_7d936bc43c44_20 : Rule :=
  ⟨"港口经营人、船舶修造企业、引航机构", .duty, "将船舶进出港、靠离泊、锚泊、试航、引航等动态计划提前报告海事管理机构"⟩
theorem rule_7d936bc43c44_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_7d936bc43c44_20 s allSeen xs = positive check_7d936bc43c44_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7d936bc43c44_20 x) ∧
    (review check_7d936bc43c44_20 s allSeen xs = negative check_7d936bc43c44_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7d936bc43c44_20 xs = .no) :=
  ⟨positive_iff check_7d936bc43c44_20 s allSeen xs, negative_iff check_7d936bc43c44_20 s allSeen xs⟩
example : tests check_7d936bc43c44_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
