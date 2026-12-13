import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第五十条（节选）　法制委员会、有关的专门委员会和常务委员会工作机构、办事机构，应当根据法规草案的内容，向相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会和有关机关、组织及专家发函征求意见。
义务履行逐份记录核对
-/
def check_7ec78885903d_50 : Rule :=
  ⟨"法制委员会、有关的专门委员会和常务委员会工作机构、办事机构", .duty, "根据法规草案的内容，向相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会和有关机关、组织及专家发函征求意见"⟩
theorem rule_7ec78885903d_50 (s allSeen : Fact) (xs : List Entry) :
    (review check_7ec78885903d_50 s allSeen xs = positive check_7ec78885903d_50.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7ec78885903d_50 x) ∧
    (review check_7ec78885903d_50 s allSeen xs = negative check_7ec78885903d_50.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7ec78885903d_50 xs = .no) :=
  ⟨positive_iff check_7ec78885903d_50 s allSeen xs, negative_iff check_7ec78885903d_50 s allSeen xs⟩
example : tests check_7ec78885903d_50 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
