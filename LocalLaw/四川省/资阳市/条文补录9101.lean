import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《资阳市村级河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9e426d651d3
原文节选
第九条（节选）　乡、镇人民政府或者街道办事处应当根据县级人民政府的规定，与村级河湖长约定具体职责、工作条件、经费保障、激励措施以及未履行职责应承担的责任等事项。
义务履行逐份记录核对
-/
def check_5ac08cec1af6_9 : Rule :=
  ⟨"乡、镇人民政府或者街道办事处", .duty, "根据县级人民政府的规定，与村级河湖长约定具体职责、工作条件、经费保障、激励措施以及未履行职责应承担的责任等事项"⟩
theorem rule_5ac08cec1af6_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_5ac08cec1af6_9 s allSeen xs = positive check_5ac08cec1af6_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5ac08cec1af6_9 x) ∧
    (review check_5ac08cec1af6_9 s allSeen xs = negative check_5ac08cec1af6_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5ac08cec1af6_9 xs = .no) :=
  ⟨positive_iff check_5ac08cec1af6_9 s allSeen xs, negative_iff check_5ac08cec1af6_9 s allSeen xs⟩
example : tests check_5ac08cec1af6_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
