import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第四十三条（节选）　市人民政府可以根据本条例制定实施办法或者配套规定。
可选行为逐份记录核对
-/
def check_1df13cb0f7ea_43 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定实施办法或者配套规定"⟩
theorem rule_1df13cb0f7ea_43 (s allSeen : Fact) (xs : List Entry) :
    (review check_1df13cb0f7ea_43 s allSeen xs = positive check_1df13cb0f7ea_43.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_1df13cb0f7ea_43 x) ∧
    (review check_1df13cb0f7ea_43 s allSeen xs = negative check_1df13cb0f7ea_43.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_1df13cb0f7ea_43 xs = .no) :=
  ⟨positive_iff check_1df13cb0f7ea_43 s allSeen xs, negative_iff check_1df13cb0f7ea_43 s allSeen xs⟩
example : tests check_1df13cb0f7ea_43 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第十一条（节选）　任何单位和个人应当爱护公共设施，保护公共环境，维护公共秩序；
义务履行逐份记录核对
-/
def check_b173d151d448_11 : Rule :=
  ⟨"任何单位和个人", .duty, "爱护公共设施，保护公共环境，维护公共秩序"⟩
theorem rule_b173d151d448_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_b173d151d448_11 s allSeen xs = positive check_b173d151d448_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b173d151d448_11 x) ∧
    (review check_b173d151d448_11 s allSeen xs = negative check_b173d151d448_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b173d151d448_11 xs = .no) :=
  ⟨positive_iff check_b173d151d448_11 s allSeen xs, negative_iff check_b173d151d448_11 s allSeen xs⟩
example : tests check_b173d151d448_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
