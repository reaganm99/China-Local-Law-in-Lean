import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
原文节选
第四十六条（节选）　市人民政府可以根据本条例制定城市管理的具体实施办法。
可选行为逐份记录核对
-/
def check_66e083786c55_46 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定城市管理的具体实施办法"⟩
theorem rule_66e083786c55_46 (s allSeen : Fact) (xs : List Entry) :
    (review check_66e083786c55_46 s allSeen xs = positive check_66e083786c55_46.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_66e083786c55_46 x) ∧
    (review check_66e083786c55_46 s allSeen xs = negative check_66e083786c55_46.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_66e083786c55_46 xs = .no) :=
  ⟨positive_iff check_66e083786c55_46 s allSeen xs, negative_iff check_66e083786c55_46 s allSeen xs⟩
example : tests check_66e083786c55_46 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
