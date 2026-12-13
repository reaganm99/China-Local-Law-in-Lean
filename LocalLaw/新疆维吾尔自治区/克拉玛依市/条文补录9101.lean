import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《克拉玛依市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818aceb18065ff
原文节选
第十条（节选）　市、区发展和改革部门应当以自然人公民身份证号码、法人及非法人组织统一社会信用代码为标识，记录信用主体的公共信用信息。
义务履行逐份记录核对
-/
def check_7d8aeb5944ad_10 : Rule :=
  ⟨"市、区发展和改革部门", .duty, "以自然人公民身份证号码、法人及非法人组织统一社会信用代码为标识，记录信用主体的公共信用信息"⟩
theorem rule_7d8aeb5944ad_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_7d8aeb5944ad_10 s allSeen xs = positive check_7d8aeb5944ad_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7d8aeb5944ad_10 x) ∧
    (review check_7d8aeb5944ad_10 s allSeen xs = negative check_7d8aeb5944ad_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7d8aeb5944ad_10 xs = .no) :=
  ⟨positive_iff check_7d8aeb5944ad_10 s allSeen xs, negative_iff check_7d8aeb5944ad_10 s allSeen xs⟩
example : tests check_7d8aeb5944ad_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
