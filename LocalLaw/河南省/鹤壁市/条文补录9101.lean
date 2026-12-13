import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
原文节选
第十七条（节选）　财政、发展改革等部门应当对政府性基金、涉企行政事业性收费、涉企保证金以及政府定价的经营服务性收费，实行目录清单管理并向社会公开。
义务履行逐份记录核对
-/
def check_ca5b4197d59e_17 : Rule :=
  ⟨"财政、发展改革等部门", .duty, "对政府性基金、涉企行政事业性收费、涉企保证金以及政府定价的经营服务性收费，实行目录清单管理并向社会公开"⟩
theorem rule_ca5b4197d59e_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_ca5b4197d59e_17 s allSeen xs = positive check_ca5b4197d59e_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ca5b4197d59e_17 x) ∧
    (review check_ca5b4197d59e_17 s allSeen xs = negative check_ca5b4197d59e_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ca5b4197d59e_17 xs = .no) :=
  ⟨positive_iff check_ca5b4197d59e_17 s allSeen xs, negative_iff check_ca5b4197d59e_17 s allSeen xs⟩
example : tests check_ca5b4197d59e_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
