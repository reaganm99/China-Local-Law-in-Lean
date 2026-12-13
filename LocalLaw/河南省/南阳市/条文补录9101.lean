import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《南阳市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2
原文节选
第二十四条（节选）　国家机关和国有企业、事业单位应当把收藏或者保管文物的名称、年代和质地等相关信息报送市、县（市、区）文物行政主管部门登记备案。
义务履行逐份记录核对
-/
def check_c1b4f83ac9bc_24 : Rule :=
  ⟨"国家机关和国有企业、事业单位", .duty, "把收藏或者保管文物的名称、年代和质地等相关信息报送市、县（市、区）文物行政主管部门登记备案"⟩
theorem rule_c1b4f83ac9bc_24 (s allSeen : Fact) (xs : List Entry) :
    (review check_c1b4f83ac9bc_24 s allSeen xs = positive check_c1b4f83ac9bc_24.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c1b4f83ac9bc_24 x) ∧
    (review check_c1b4f83ac9bc_24 s allSeen xs = negative check_c1b4f83ac9bc_24.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c1b4f83ac9bc_24 xs = .no) :=
  ⟨positive_iff check_c1b4f83ac9bc_24 s allSeen xs, negative_iff check_c1b4f83ac9bc_24 s allSeen xs⟩
example : tests check_c1b4f83ac9bc_24 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
