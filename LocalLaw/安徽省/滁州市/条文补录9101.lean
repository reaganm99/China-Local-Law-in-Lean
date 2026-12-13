import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第十八条（节选）　科学技术等部门应当搭建省内外高等院校、科研院所与本市企业间的产学研用对接交流平台，帮助企业引进创新项目。
义务履行逐份记录核对
-/
def check_3a4a2cfe2c46_18 : Rule :=
  ⟨"科学技术等部门", .duty, "搭建省内外高等院校、科研院所与本市企业间的产学研用对接交流平台，帮助企业引进创新项目"⟩
theorem rule_3a4a2cfe2c46_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_3a4a2cfe2c46_18 s allSeen xs = positive check_3a4a2cfe2c46_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3a4a2cfe2c46_18 x) ∧
    (review check_3a4a2cfe2c46_18 s allSeen xs = negative check_3a4a2cfe2c46_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3a4a2cfe2c46_18 xs = .no) :=
  ⟨positive_iff check_3a4a2cfe2c46_18 s allSeen xs, negative_iff check_3a4a2cfe2c46_18 s allSeen xs⟩
example : tests check_3a4a2cfe2c46_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
