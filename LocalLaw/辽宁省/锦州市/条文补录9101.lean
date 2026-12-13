import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《锦州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306
原文节选
第七条（节选）　电动自行车销售者应当建立并执行进货检查验收制度，验明车辆合格证明和其他标识。
义务履行逐份记录核对
-/
def check_ffa451c7b02c_7 : Rule :=
  ⟨"电动自行车销售者", .duty, "建立并执行进货检查验收制度，验明车辆合格证明和其他标识"⟩
theorem rule_ffa451c7b02c_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_ffa451c7b02c_7 s allSeen xs = positive check_ffa451c7b02c_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ffa451c7b02c_7 x) ∧
    (review check_ffa451c7b02c_7 s allSeen xs = negative check_ffa451c7b02c_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ffa451c7b02c_7 xs = .no) :=
  ⟨positive_iff check_ffa451c7b02c_7 s allSeen xs, negative_iff check_ffa451c7b02c_7 s allSeen xs⟩
example : tests check_ffa451c7b02c_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
