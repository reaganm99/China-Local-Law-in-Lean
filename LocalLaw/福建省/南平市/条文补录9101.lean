import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第十条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在一定期限内在部分地方调整或者停止适用本市的地方性法规的部分规定。
可选行为逐份记录核对
-/
def check_650a97aa7304_10 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .permission, "根据改革发展的需要，决定就特定事项授权在一定期限内在部分地方调整或者停止适用本市的地方性法规的部分规定"⟩
theorem rule_650a97aa7304_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_650a97aa7304_10 s allSeen xs = positive check_650a97aa7304_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_650a97aa7304_10 x) ∧
    (review check_650a97aa7304_10 s allSeen xs = negative check_650a97aa7304_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_650a97aa7304_10 xs = .no) :=
  ⟨positive_iff check_650a97aa7304_10 s allSeen xs, negative_iff check_650a97aa7304_10 s allSeen xs⟩
example : tests check_650a97aa7304_10 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第十四条（节选）　市、县（市、区）科技特派员工作主管部门应当对科技特派员开展服务工作进行监督，定期对科技特派员工作进展、经费使用、服务成效等情况进行检查。
义务履行逐份记录核对
-/
def check_1337f75b0e61_14 : Rule :=
  ⟨"市、县（市、区）科技特派员工作主管部门", .duty, "对科技特派员开展服务工作进行监督，定期对科技特派员工作进展、经费使用、服务成效等情况进行检查"⟩
theorem rule_1337f75b0e61_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_1337f75b0e61_14 s allSeen xs = positive check_1337f75b0e61_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1337f75b0e61_14 x) ∧
    (review check_1337f75b0e61_14 s allSeen xs = negative check_1337f75b0e61_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1337f75b0e61_14 xs = .no) :=
  ⟨positive_iff check_1337f75b0e61_14 s allSeen xs, negative_iff check_1337f75b0e61_14 s allSeen xs⟩
example : tests check_1337f75b0e61_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
