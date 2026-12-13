import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第十一条（节选）　市、县教育主管部门应当会同自然资源和规划、住房城乡建设等部门，至少每五年组织一次对中小学校、幼儿园布局专项规划实施情况的评估。
义务履行逐份记录核对
-/
def check_582952536ed1_11 : Rule :=
  ⟨"市、县教育主管部门", .duty, "会同自然资源和规划、住房城乡建设等部门，至少每五年组织一次对中小学校、幼儿园布局专项规划实施情况的评估"⟩
theorem rule_582952536ed1_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_582952536ed1_11 s allSeen xs = positive check_582952536ed1_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_582952536ed1_11 x) ∧
    (review check_582952536ed1_11 s allSeen xs = negative check_582952536ed1_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_582952536ed1_11 xs = .no) :=
  ⟨positive_iff check_582952536ed1_11 s allSeen xs, negative_iff check_582952536ed1_11 s allSeen xs⟩
example : tests check_582952536ed1_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
