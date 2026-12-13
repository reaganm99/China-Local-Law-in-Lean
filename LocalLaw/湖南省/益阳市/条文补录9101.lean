import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第二十四条（节选）　县（市、区）、乡镇人民政府应当通过政府网站、政务大厅公开农村村民住房建设的申请条件、申请资料目录、申请受理机关、审批机关、审批权限、审批程序、审批时限以及农村村民住房建设年度用地计划，并定期公布审批情况。
义务履行逐份记录核对
-/
def check_22518f8f11f9_24 : Rule :=
  ⟨"县（市、区）、乡镇人民政府", .duty, "通过政府网站、政务大厅公开农村村民住房建设的申请条件、申请资料目录、申请受理机关、审批机关、审批权限、审批程序、审批时限以及农村村民住房建设年度用地计划，并定期公布审批情况"⟩
theorem rule_22518f8f11f9_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_22518f8f11f9_24 s allSeen xs = positive check_22518f8f11f9_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_22518f8f11f9_24 x) ∧
    (review check_22518f8f11f9_24 s allSeen xs = negative check_22518f8f11f9_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_22518f8f11f9_24 xs = .no) :=
  ⟨positive_iff check_22518f8f11f9_24 s allSeen xs, negative_iff check_22518f8f11f9_24 s allSeen xs⟩
example : tests check_22518f8f11f9_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
