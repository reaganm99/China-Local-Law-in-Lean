import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第十九条（节选）　已配置自动体外除颤仪的公共场所经营管理单位，应当在开放或者营业时间安排掌握自动体外除颤仪使用技能的工作人员在岗。
义务履行逐份记录核对
-/
def check_02613bc8e383_19 : Rule :=
  ⟨"已配置自动体外除颤仪的公共场所经营管理单位", .duty, "在开放或者营业时间安排掌握自动体外除颤仪使用技能的工作人员在岗"⟩
theorem rule_02613bc8e383_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_02613bc8e383_19 s allSeen xs = positive check_02613bc8e383_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_02613bc8e383_19 x) ∧
    (review check_02613bc8e383_19 s allSeen xs = negative check_02613bc8e383_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_02613bc8e383_19 xs = .no) :=
  ⟨positive_iff check_02613bc8e383_19 s allSeen xs, negative_iff check_02613bc8e383_19 s allSeen xs⟩
example : tests check_02613bc8e383_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
