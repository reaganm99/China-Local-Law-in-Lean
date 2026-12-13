import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《哈密市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6
原文节选
第三十二条（节选）　市农业农村、工业和信息化、住房和城乡建设等行政部门可以根据本市区域内水资源状况和用水效率控制指标，制定严于自治区用水定额标准的行业用水定额标准，并按照相关程序经批准后实施。
可选行为逐份记录核对
-/
def check_e74a124d20f1_32 : Rule :=
  ⟨"市农业农村、工业和信息化、住房和城乡建设等行政部门", .permission, "根据本市区域内水资源状况和用水效率控制指标，制定严于自治区用水定额标准的行业用水定额标准，并按照相关程序经批准后实施"⟩
theorem rule_e74a124d20f1_32 (s allSeen : Fact) (xs : List Entry) :
    (review check_e74a124d20f1_32 s allSeen xs = positive check_e74a124d20f1_32.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e74a124d20f1_32 x) ∧
    (review check_e74a124d20f1_32 s allSeen xs = negative check_e74a124d20f1_32.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e74a124d20f1_32 xs = .no) :=
  ⟨positive_iff check_e74a124d20f1_32 s allSeen xs, negative_iff check_e74a124d20f1_32 s allSeen xs⟩
example : tests check_e74a124d20f1_32 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
