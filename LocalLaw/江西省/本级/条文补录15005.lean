import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第十八条（节选）　各级人民政府应当组织有关部门和单位建立护林组织，负责护林工作；
义务履行逐份记录核对
-/
def check_793c1186639c_18 : Rule :=
  ⟨"各级人民政府", .duty, "组织有关部门和单位建立护林组织，负责护林工作"⟩
theorem rule_793c1186639c_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_793c1186639c_18 s allSeen xs = positive check_793c1186639c_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_793c1186639c_18 x) ∧
    (review check_793c1186639c_18 s allSeen xs = negative check_793c1186639c_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_793c1186639c_18 xs = .no) :=
  ⟨positive_iff check_793c1186639c_18 s allSeen xs, negative_iff check_793c1186639c_18 s allSeen xs⟩
example : tests check_793c1186639c_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
