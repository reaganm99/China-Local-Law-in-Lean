import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第七十九条（节选）　常务委员会法制工作机构应当在规定的期限内将主任会议决定报省人民代表大会法制委员会、有关的专门委员会和法制工作机构。
义务履行逐份记录核对
-/
def check_2655412843ea_79 : Rule :=
  ⟨"常务委员会法制工作机构", .duty, "在规定的期限内将主任会议决定报省人民代表大会法制委员会、有关的专门委员会和法制工作机构"⟩
theorem rule_2655412843ea_79 (s allSeen : Fact) (xs : List Entry) :
    (review check_2655412843ea_79 s allSeen xs = positive check_2655412843ea_79.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2655412843ea_79 x) ∧
    (review check_2655412843ea_79 s allSeen xs = negative check_2655412843ea_79.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2655412843ea_79 xs = .no) :=
  ⟨positive_iff check_2655412843ea_79 s allSeen xs, negative_iff check_2655412843ea_79 s allSeen xs⟩
example : tests check_2655412843ea_79 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第十八条（节选）　市、县（区）、乡（镇）人民政府和街道办事处应当建立和优化大气污染防治网格化监督管理制度。
义务履行逐份记录核对
-/
def check_ded606e038a1_18 : Rule :=
  ⟨"市、县（区）、乡（镇）人民政府和街道办事处", .duty, "建立和优化大气污染防治网格化监督管理制度"⟩
theorem rule_ded606e038a1_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_ded606e038a1_18 s allSeen xs = positive check_ded606e038a1_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ded606e038a1_18 x) ∧
    (review check_ded606e038a1_18 s allSeen xs = negative check_ded606e038a1_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ded606e038a1_18 xs = .no) :=
  ⟨positive_iff check_ded606e038a1_18 s allSeen xs, negative_iff check_ded606e038a1_18 s allSeen xs⟩
example : tests check_ded606e038a1_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
