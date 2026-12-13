import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文节选
第九条（节选）　凿井施工单位不得承揽未取得取水审批文件的凿井工程。
禁止行为逐份记录核对
-/
def check_cbef9b900c60_9 : Rule :=
  ⟨"凿井施工单位", .ban, "承揽未取得取水审批文件的凿井工程"⟩
theorem rule_cbef9b900c60_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_cbef9b900c60_9 s allSeen xs = positive check_cbef9b900c60_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_cbef9b900c60_9 x) ∧
    (review check_cbef9b900c60_9 s allSeen xs = negative check_cbef9b900c60_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_cbef9b900c60_9 xs = .no) :=
  ⟨positive_iff check_cbef9b900c60_9 s allSeen xs, negative_iff check_cbef9b900c60_9 s allSeen xs⟩
example : tests check_cbef9b900c60_9 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
原文节选
第三十八条（节选）　县级人民政府可以依据本条例制定具体实施办法。
可选行为逐份记录核对
-/
def check_61063d1d4b35_38 : Rule :=
  ⟨"县级人民政府", .permission, "依据本条例制定具体实施办法"⟩
theorem rule_61063d1d4b35_38 (s allSeen : Fact) (xs : List Entry) :
    (review check_61063d1d4b35_38 s allSeen xs = positive check_61063d1d4b35_38.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_61063d1d4b35_38 x) ∧
    (review check_61063d1d4b35_38 s allSeen xs = negative check_61063d1d4b35_38.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_61063d1d4b35_38 xs = .no) :=
  ⟨positive_iff check_61063d1d4b35_38 s allSeen xs, negative_iff check_61063d1d4b35_38 s allSeen xs⟩
example : tests check_61063d1d4b35_38 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
