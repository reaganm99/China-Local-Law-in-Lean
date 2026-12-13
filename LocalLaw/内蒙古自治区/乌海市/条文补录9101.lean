import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文节选
第十九条（节选）　业主大会应当代表和维护物业管理区域内全体业主在物业管理活动中的合法权益。
义务履行逐份记录核对
-/
def check_c3302dcfc62a_19 : Rule :=
  ⟨"业主大会", .duty, "代表和维护物业管理区域内全体业主在物业管理活动中的合法权益"⟩
theorem rule_c3302dcfc62a_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_c3302dcfc62a_19 s allSeen xs = positive check_c3302dcfc62a_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c3302dcfc62a_19 x) ∧
    (review check_c3302dcfc62a_19 s allSeen xs = negative check_c3302dcfc62a_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c3302dcfc62a_19 xs = .no) :=
  ⟨positive_iff check_c3302dcfc62a_19 s allSeen xs, negative_iff check_c3302dcfc62a_19 s allSeen xs⟩
example : tests check_c3302dcfc62a_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
