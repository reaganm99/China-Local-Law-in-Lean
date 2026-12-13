import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《黄南藏族自治州同仁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f076a8c1970fc
原文节选
第二十六条（节选）　州、市人民政府应当支持历史文化名城与文化旅游融合发展，支持热贡艺术、黄南藏戏、热贡六月会、保安花儿会、保安社火、隆务清真老八盘等非物质文化遗产传承和利用；
义务履行逐份记录核对
-/
def check_a2c899b65792_26 : Rule :=
  ⟨"州、市人民政府", .duty, "支持历史文化名城与文化旅游融合发展，支持热贡艺术、黄南藏戏、热贡六月会、保安花儿会、保安社火、隆务清真老八盘等非物质文化遗产传承和利用"⟩
theorem rule_a2c899b65792_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_a2c899b65792_26 s allSeen xs = positive check_a2c899b65792_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a2c899b65792_26 x) ∧
    (review check_a2c899b65792_26 s allSeen xs = negative check_a2c899b65792_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a2c899b65792_26 xs = .no) :=
  ⟨positive_iff check_a2c899b65792_26 s allSeen xs, negative_iff check_a2c899b65792_26 s allSeen xs⟩
example : tests check_a2c899b65792_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
