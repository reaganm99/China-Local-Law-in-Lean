import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第二十一条（节选）　县级以上人民政府防汛抗旱指挥机构应当对抗旱责任制、抗旱预案、抗旱设施、抗旱物资储备等工作进行检查；
义务履行逐份记录核对
-/
def check_a6530fa5b52f_21 : Rule :=
  ⟨"县级以上人民政府防汛抗旱指挥机构", .duty, "对抗旱责任制、抗旱预案、抗旱设施、抗旱物资储备等工作进行检查"⟩
theorem rule_a6530fa5b52f_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_a6530fa5b52f_21 s allSeen xs = positive check_a6530fa5b52f_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a6530fa5b52f_21 x) ∧
    (review check_a6530fa5b52f_21 s allSeen xs = negative check_a6530fa5b52f_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a6530fa5b52f_21 xs = .no) :=
  ⟨positive_iff check_a6530fa5b52f_21 s allSeen xs, negative_iff check_a6530fa5b52f_21 s allSeen xs⟩
example : tests check_a6530fa5b52f_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第二十一条（节选）　任何单位和个人不得组织、协助、运送未持有效证件的人员进出边境地区；
禁止行为逐份记录核对
-/
def check_7c834a18e29e_21 : Rule :=
  ⟨"任何单位和个人", .ban, "组织、协助、运送未持有效证件的人员进出边境地区"⟩
theorem rule_7c834a18e29e_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_7c834a18e29e_21 s allSeen xs = positive check_7c834a18e29e_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7c834a18e29e_21 x) ∧
    (review check_7c834a18e29e_21 s allSeen xs = negative check_7c834a18e29e_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7c834a18e29e_21 xs = .no) :=
  ⟨positive_iff check_7c834a18e29e_21 s allSeen xs, negative_iff check_7c834a18e29e_21 s allSeen xs⟩
example : tests check_7c834a18e29e_21 =
    [.outside, .pending, .prohibited, .prohibited, .clear, .pending, .pending, .clear, .pending,
     .clear, .pending, .pending, .prohibited, .prohibited, .clear] := by rfl

end LocalLaw.Supplement
