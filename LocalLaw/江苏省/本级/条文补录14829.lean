import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《江苏省企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931
原文节选
第十四条（节选）　地方各级人民政府和有关部门应当通过减免行政事业性收费等方式鼓励和支持企业进行技术改造；
义务履行逐份记录核对
-/
def check_7dea78ae7455_14 : Rule :=
  ⟨"地方各级人民政府和有关部门", .duty, "通过减免行政事业性收费等方式鼓励和支持企业进行技术改造"⟩
theorem rule_7dea78ae7455_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_7dea78ae7455_14 s allSeen xs = positive check_7dea78ae7455_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7dea78ae7455_14 x) ∧
    (review check_7dea78ae7455_14 s allSeen xs = negative check_7dea78ae7455_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7dea78ae7455_14 xs = .no) :=
  ⟨positive_iff check_7dea78ae7455_14 s allSeen xs, negative_iff check_7dea78ae7455_14 s allSeen xs⟩
example : tests check_7dea78ae7455_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
