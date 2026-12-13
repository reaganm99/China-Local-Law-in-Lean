import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《钦州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e
原文节选
第十条（节选）　考评单位、责任单位应当依据绩效考评任务、重大公众权益、本行政区域发展目标、重大决策、地方特色以及部门职责等设置年度绩效目标。
义务履行逐份记录核对
-/
def check_92d9d18e5196_10 : Rule :=
  ⟨"考评单位、责任单位", .duty, "依据绩效考评任务、重大公众权益、本行政区域发展目标、重大决策、地方特色以及部门职责等设置年度绩效目标"⟩
theorem rule_92d9d18e5196_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_92d9d18e5196_10 s allSeen xs = positive check_92d9d18e5196_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_92d9d18e5196_10 x) ∧
    (review check_92d9d18e5196_10 s allSeen xs = negative check_92d9d18e5196_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_92d9d18e5196_10 xs = .no) :=
  ⟨positive_iff check_92d9d18e5196_10 s allSeen xs, negative_iff check_92d9d18e5196_10 s allSeen xs⟩
example : tests check_92d9d18e5196_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
