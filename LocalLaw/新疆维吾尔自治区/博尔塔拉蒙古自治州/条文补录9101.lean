import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州语言文字工作管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39
原文节选
第十一条（节选）　机关、团体、企业和事业单位应当培养少数民族语言文字的翻译、编辑、教学、科研和管理人才。
义务履行逐份记录核对
-/
def check_31e098dac39d_11 : Rule :=
  ⟨"机关、团体、企业和事业单位", .duty, "培养少数民族语言文字的翻译、编辑、教学、科研和管理人才"⟩
theorem rule_31e098dac39d_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_31e098dac39d_11 s allSeen xs = positive check_31e098dac39d_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_31e098dac39d_11 x) ∧
    (review check_31e098dac39d_11 s allSeen xs = negative check_31e098dac39d_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_31e098dac39d_11 xs = .no) :=
  ⟨positive_iff check_31e098dac39d_11 s allSeen xs, negative_iff check_31e098dac39d_11 s allSeen xs⟩
example : tests check_31e098dac39d_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
