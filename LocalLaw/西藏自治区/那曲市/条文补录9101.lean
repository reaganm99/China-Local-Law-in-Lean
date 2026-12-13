import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第六条（节选）　国家机关、企业事业单位、社会团体、其他组织和公民应当支持和参与文明行为促进工作。
义务履行逐份记录核对
-/
def check_ab5c970de08e_6 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体、其他组织和公民", .duty, "支持和参与文明行为促进工作"⟩
theorem rule_ab5c970de08e_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_ab5c970de08e_6 s allSeen xs = positive check_ab5c970de08e_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ab5c970de08e_6 x) ∧
    (review check_ab5c970de08e_6 s allSeen xs = negative check_ab5c970de08e_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ab5c970de08e_6 xs = .no) :=
  ⟨positive_iff check_ab5c970de08e_6 s allSeen xs, negative_iff check_ab5c970de08e_6 s allSeen xs⟩
example : tests check_ab5c970de08e_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
