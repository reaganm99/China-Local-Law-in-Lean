import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《保山市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a
原文节选
第十二条（节选）　市、县（市、区）、乡（镇）人民政府、街道办事处应当因地制宜推广乡村垃圾源头减量、分类投放、分类收集、集中转运处置，实现无害化、减量化处理和资源化利用。
义务履行逐份记录核对
-/
def check_84cd01a5f514_12 : Rule :=
  ⟨"市、县（市、区）、乡（镇）人民政府、街道办事处", .duty, "因地制宜推广乡村垃圾源头减量、分类投放、分类收集、集中转运处置，实现无害化、减量化处理和资源化利用"⟩
theorem rule_84cd01a5f514_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_84cd01a5f514_12 s allSeen xs = positive check_84cd01a5f514_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_84cd01a5f514_12 x) ∧
    (review check_84cd01a5f514_12 s allSeen xs = negative check_84cd01a5f514_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_84cd01a5f514_12 xs = .no) :=
  ⟨positive_iff check_84cd01a5f514_12 s allSeen xs, negative_iff check_84cd01a5f514_12 s allSeen xs⟩
example : tests check_84cd01a5f514_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《保山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a85c9ae65f0
原文节选
第八条（节选）　公民应当牢固树立国家观念，热爱祖国，维护国家统一、民族团结、社会稳定和边境安宁；
义务履行逐份记录核对
-/
def check_124ce75c09d8_8 : Rule :=
  ⟨"公民", .duty, "牢固树立国家观念，热爱祖国，维护国家统一、民族团结、社会稳定和边境安宁"⟩
theorem rule_124ce75c09d8_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_124ce75c09d8_8 s allSeen xs = positive check_124ce75c09d8_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_124ce75c09d8_8 x) ∧
    (review check_124ce75c09d8_8 s allSeen xs = negative check_124ce75c09d8_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_124ce75c09d8_8 xs = .no) :=
  ⟨positive_iff check_124ce75c09d8_8 s allSeen xs, negative_iff check_124ce75c09d8_8 s allSeen xs⟩
example : tests check_124ce75c09d8_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
