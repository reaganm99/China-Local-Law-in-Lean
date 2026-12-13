import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第三十三条（节选）　各类学校和干部培训机构应当将红色资源所承载的革命历史、苏区精神融入教育教学环节，并可视情况设立现场教学点。
义务履行逐份记录核对
-/
def check_dc5c40e35aa3_33 : Rule :=
  ⟨"各类学校和干部培训机构", .duty, "将红色资源所承载的革命历史、苏区精神融入教育教学环节，并可视情况设立现场教学点"⟩
theorem rule_dc5c40e35aa3_33 (s allSeen : Fact) (xs : List Entry) :
    (review check_dc5c40e35aa3_33 s allSeen xs = positive check_dc5c40e35aa3_33.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_dc5c40e35aa3_33 x) ∧
    (review check_dc5c40e35aa3_33 s allSeen xs = negative check_dc5c40e35aa3_33.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_dc5c40e35aa3_33 xs = .no) :=
  ⟨positive_iff check_dc5c40e35aa3_33 s allSeen xs, negative_iff check_dc5c40e35aa3_33 s allSeen xs⟩
example : tests check_dc5c40e35aa3_33 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
