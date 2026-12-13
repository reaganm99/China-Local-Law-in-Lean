import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第八条（节选）　国家机关应当在文明行为促进工作中发挥示范作用。
义务履行逐份记录核对
-/
def check_ebc49b155cab_8 : Rule :=
  ⟨"国家机关", .duty, "在文明行为促进工作中发挥示范作用"⟩
theorem rule_ebc49b155cab_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_ebc49b155cab_8 s allSeen xs = positive check_ebc49b155cab_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ebc49b155cab_8 x) ∧
    (review check_ebc49b155cab_8 s allSeen xs = negative check_ebc49b155cab_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ebc49b155cab_8 xs = .no) :=
  ⟨positive_iff check_ebc49b155cab_8 s allSeen xs, negative_iff check_ebc49b155cab_8 s allSeen xs⟩
example : tests check_ebc49b155cab_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第十条（节选）　公民应当热爱祖国，维护国家安全、荣誉和利益，维护国家统一和民族团结；
义务履行逐份记录核对
-/
def check_ebc49b155cab_10 : Rule :=
  ⟨"公民", .duty, "热爱祖国，维护国家安全、荣誉和利益，维护国家统一和民族团结"⟩
theorem rule_ebc49b155cab_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_ebc49b155cab_10 s allSeen xs = positive check_ebc49b155cab_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ebc49b155cab_10 x) ∧
    (review check_ebc49b155cab_10 s allSeen xs = negative check_ebc49b155cab_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ebc49b155cab_10 xs = .no) :=
  ⟨positive_iff check_ebc49b155cab_10 s allSeen xs, negative_iff check_ebc49b155cab_10 s allSeen xs⟩
example : tests check_ebc49b155cab_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
