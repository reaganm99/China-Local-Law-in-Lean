import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第四十四条（节选）　市人民政府可以根据实际情况制定本条例的实施细则。
可选行为逐份记录核对
-/
def check_fc9e81568cf3_44 : Rule :=
  ⟨"市人民政府", .permission, "根据实际情况制定本条例的实施细则"⟩
theorem rule_fc9e81568cf3_44 (s allSeen : Fact) (xs : List Entry) :
    (review check_fc9e81568cf3_44 s allSeen xs = positive check_fc9e81568cf3_44.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fc9e81568cf3_44 x) ∧
    (review check_fc9e81568cf3_44 s allSeen xs = negative check_fc9e81568cf3_44.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fc9e81568cf3_44 xs = .no) :=
  ⟨positive_iff check_fc9e81568cf3_44 s allSeen xs, negative_iff check_fc9e81568cf3_44 s allSeen xs⟩
example : tests check_fc9e81568cf3_44 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
