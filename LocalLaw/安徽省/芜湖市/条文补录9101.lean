import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
原文节选
第三十九条（节选）　市人民政府可以依照本条例制定实施办法。
可选行为逐份记录核对
-/
def check_6c5f913967a1_39 : Rule :=
  ⟨"市人民政府", .permission, "依照本条例制定实施办法"⟩
theorem rule_6c5f913967a1_39 (s allSeen : Fact) (xs : List Entry) :
    (review check_6c5f913967a1_39 s allSeen xs = positive check_6c5f913967a1_39.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6c5f913967a1_39 x) ∧
    (review check_6c5f913967a1_39 s allSeen xs = negative check_6c5f913967a1_39.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6c5f913967a1_39 xs = .no) :=
  ⟨positive_iff check_6c5f913967a1_39 s allSeen xs, negative_iff check_6c5f913967a1_39 s allSeen xs⟩
example : tests check_6c5f913967a1_39 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
