import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《陕西省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851e698119f
原文节选
第四十八条（节选）　行业组织、消费者组织、职工价格监督组织、居民委员会、村民委员会等组织和个人，有权对价格行为进行社会监督。
权利行使逐份记录核对
-/
def check_1a4f310e09fc_48 : Rule :=
  ⟨"行业组织、消费者组织、职工价格监督组织、居民委员会、村民委员会等组织和个人", .right, "对价格行为进行社会监督"⟩
theorem rule_1a4f310e09fc_48 (s allSeen : Fact) (xs : List Entry) :
    (review check_1a4f310e09fc_48 s allSeen xs = positive check_1a4f310e09fc_48.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1a4f310e09fc_48 x) ∧
    (review check_1a4f310e09fc_48 s allSeen xs = negative check_1a4f310e09fc_48.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1a4f310e09fc_48 xs = .no) :=
  ⟨positive_iff check_1a4f310e09fc_48 s allSeen xs, negative_iff check_1a4f310e09fc_48 s allSeen xs⟩
example : tests check_1a4f310e09fc_48 =
    [.outside, .pending, .exercised, .exercised, .notExercised, .pending, .pending, .notExercised, .pending,
     .notExercised, .pending, .pending, .exercised, .exercised, .notExercised] := by rfl

end LocalLaw.Supplement
