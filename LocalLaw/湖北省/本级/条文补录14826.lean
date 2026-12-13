import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文节选
第三十五条（节选）　县级以上人民政府体育主管部门应当加强对社会体育指导员的管理、指导、监督，建立健全社会体育指导员注册、培训、退出机制和评价激励制度；
义务履行逐份记录核对
-/
def check_6b7b02789fb2_35 : Rule :=
  ⟨"县级以上人民政府体育主管部门", .duty, "加强对社会体育指导员的管理、指导、监督，建立健全社会体育指导员注册、培训、退出机制和评价激励制度"⟩
theorem rule_6b7b02789fb2_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_6b7b02789fb2_35 s allSeen xs = positive check_6b7b02789fb2_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6b7b02789fb2_35 x) ∧
    (review check_6b7b02789fb2_35 s allSeen xs = negative check_6b7b02789fb2_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6b7b02789fb2_35 xs = .no) :=
  ⟨positive_iff check_6b7b02789fb2_35 s allSeen xs, negative_iff check_6b7b02789fb2_35 s allSeen xs⟩
example : tests check_6b7b02789fb2_35 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
