import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第六条（节选）　国家机关应当在文明行为促进活动中发挥示范作用，加强对本机关工作人员文明行为的规范、培训和监督。
义务履行逐份记录核对
-/
def check_d3719e2a9378_6 : Rule :=
  ⟨"国家机关", .duty, "在文明行为促进活动中发挥示范作用，加强对本机关工作人员文明行为的规范、培训和监督"⟩
theorem rule_d3719e2a9378_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_d3719e2a9378_6 s allSeen xs = positive check_d3719e2a9378_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d3719e2a9378_6 x) ∧
    (review check_d3719e2a9378_6 s allSeen xs = negative check_d3719e2a9378_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d3719e2a9378_6 xs = .no) :=
  ⟨positive_iff check_d3719e2a9378_6 s allSeen xs, negative_iff check_d3719e2a9378_6 s allSeen xs⟩
example : tests check_d3719e2a9378_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《九江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b10591b5694
原文节选
第七条（节选）　国家机关、企业事业单位、社会团体、其他组织和个人应当遵守法律、法规，恪守社会公德、职业道德、家庭美德和个人品德，维护社会公序良俗。
义务履行逐份记录核对
-/
def check_d3719e2a9378_7 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体、其他组织和个人", .duty, "遵守法律、法规，恪守社会公德、职业道德、家庭美德和个人品德，维护社会公序良俗"⟩
theorem rule_d3719e2a9378_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_d3719e2a9378_7 s allSeen xs = positive check_d3719e2a9378_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d3719e2a9378_7 x) ∧
    (review check_d3719e2a9378_7 s allSeen xs = negative check_d3719e2a9378_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d3719e2a9378_7 xs = .no) :=
  ⟨positive_iff check_d3719e2a9378_7 s allSeen xs, negative_iff check_d3719e2a9378_7 s allSeen xs⟩
example : tests check_d3719e2a9378_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《九江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a903d265f94
原文节选
第十三条（节选）　首次业主大会应当审议并通过业主大会议事规则、管理规约等重要事项，选举产生业主委员会成员和候补成员。
义务履行逐份记录核对
-/
def check_5bcb7bb5ae93_13 : Rule :=
  ⟨"首次业主大会", .duty, "审议并通过业主大会议事规则、管理规约等重要事项，选举产生业主委员会成员和候补成员"⟩
theorem rule_5bcb7bb5ae93_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_5bcb7bb5ae93_13 s allSeen xs = positive check_5bcb7bb5ae93_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5bcb7bb5ae93_13 x) ∧
    (review check_5bcb7bb5ae93_13 s allSeen xs = negative check_5bcb7bb5ae93_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5bcb7bb5ae93_13 xs = .no) :=
  ⟨positive_iff check_5bcb7bb5ae93_13 s allSeen xs, negative_iff check_5bcb7bb5ae93_13 s allSeen xs⟩
example : tests check_5bcb7bb5ae93_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
