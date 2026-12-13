import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《阳江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186df4d51457c2e
原文节选
第七条（节选）　企业事业单位、社会组织和公民应当支持和积极参与文明行为促进工作。
义务履行逐份记录核对
-/
def check_f9df0532b0de_7 : Rule :=
  ⟨"企业事业单位、社会组织和公民", .duty, "支持和积极参与文明行为促进工作"⟩
theorem rule_f9df0532b0de_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_f9df0532b0de_7 s allSeen xs = positive check_f9df0532b0de_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f9df0532b0de_7 x) ∧
    (review check_f9df0532b0de_7 s allSeen xs = negative check_f9df0532b0de_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f9df0532b0de_7 xs = .no) :=
  ⟨positive_iff check_f9df0532b0de_7 s allSeen xs, negative_iff check_f9df0532b0de_7 s allSeen xs⟩
example : tests check_f9df0532b0de_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
