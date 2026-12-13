import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第十二条（节选）　非国有文物保护单位的所有人或者使用人，应当遵守国家有关文物保护的法律、法规，接受县级以上地方人民政府文物行政主管部门的指导和监督。
义务履行逐份记录核对
-/
def check_a0463a945a8f_12 : Rule :=
  ⟨"非国有文物保护单位的所有人或者使用人", .duty, "遵守国家有关文物保护的法律、法规，接受县级以上地方人民政府文物行政主管部门的指导和监督"⟩
theorem rule_a0463a945a8f_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_a0463a945a8f_12 s allSeen xs = positive check_a0463a945a8f_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a0463a945a8f_12 x) ∧
    (review check_a0463a945a8f_12 s allSeen xs = negative check_a0463a945a8f_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a0463a945a8f_12 xs = .no) :=
  ⟨positive_iff check_a0463a945a8f_12 s allSeen xs, negative_iff check_a0463a945a8f_12 s allSeen xs⟩
example : tests check_a0463a945a8f_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
