import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第十八条（节选）　城乡污水管网覆盖范围内的污水排放单位和个人，应当将污水全部排入污水管网。
义务履行逐份记录核对
-/
def check_fde7b61664bb_18 : Rule :=
  ⟨"城乡污水管网覆盖范围内的污水排放单位和个人", .duty, "将污水全部排入污水管网"⟩
theorem rule_fde7b61664bb_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_fde7b61664bb_18 s allSeen xs = positive check_fde7b61664bb_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_fde7b61664bb_18 x) ∧
    (review check_fde7b61664bb_18 s allSeen xs = negative check_fde7b61664bb_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_fde7b61664bb_18 xs = .no) :=
  ⟨positive_iff check_fde7b61664bb_18 s allSeen xs, negative_iff check_fde7b61664bb_18 s allSeen xs⟩
example : tests check_fde7b61664bb_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
