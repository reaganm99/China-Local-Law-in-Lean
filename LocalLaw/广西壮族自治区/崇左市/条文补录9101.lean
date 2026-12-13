import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《崇左市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190529262330ba4
原文节选
第三条（节选）　市、县级人民政府政务服务机构应当整合部门单设的办事窗口，执行当场办结、一次办结、限时办结，实现一窗受理、综合服务。
义务履行逐份记录核对
-/
def check_cca7a7a95ac1_3 : Rule :=
  ⟨"市、县级人民政府政务服务机构", .duty, "整合部门单设的办事窗口，执行当场办结、一次办结、限时办结，实现一窗受理、综合服务"⟩
theorem rule_cca7a7a95ac1_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_cca7a7a95ac1_3 s allSeen xs = positive check_cca7a7a95ac1_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cca7a7a95ac1_3 x) ∧
    (review check_cca7a7a95ac1_3 s allSeen xs = negative check_cca7a7a95ac1_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cca7a7a95ac1_3 xs = .no) :=
  ⟨positive_iff check_cca7a7a95ac1_3 s allSeen xs, negative_iff check_cca7a7a95ac1_3 s allSeen xs⟩
example : tests check_cca7a7a95ac1_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
