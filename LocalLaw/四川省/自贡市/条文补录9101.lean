import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第十三条（节选）　建设工程勘察、设计单位应当在施工前向建设、施工、工程监理单位说明建设工程勘察设计意图，并及时解决施工过程中出现的工程勘察、设计技术问题，参与工程验收。
义务履行逐份记录核对
-/
def check_873902405857_13 : Rule :=
  ⟨"建设工程勘察、设计单位", .duty, "在施工前向建设、施工、工程监理单位说明建设工程勘察设计意图，并及时解决施工过程中出现的工程勘察、设计技术问题，参与工程验收"⟩
theorem rule_873902405857_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_873902405857_13 s allSeen xs = positive check_873902405857_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_873902405857_13 x) ∧
    (review check_873902405857_13 s allSeen xs = negative check_873902405857_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_873902405857_13 xs = .no) :=
  ⟨positive_iff check_873902405857_13 s allSeen xs, negative_iff check_873902405857_13 s allSeen xs⟩
example : tests check_873902405857_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
