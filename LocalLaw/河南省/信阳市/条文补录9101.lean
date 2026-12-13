import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第八条（节选）　国家公职人员、社会公众人物、先进模范以及窗口行业工作人员应当在文明行为促进工作中发挥表率作用。
义务履行逐份记录核对
-/
def check_75bcef496782_8 : Rule :=
  ⟨"国家公职人员、社会公众人物、先进模范以及窗口行业工作人员", .duty, "在文明行为促进工作中发挥表率作用"⟩
theorem rule_75bcef496782_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_75bcef496782_8 s allSeen xs = positive check_75bcef496782_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_75bcef496782_8 x) ∧
    (review check_75bcef496782_8 s allSeen xs = negative check_75bcef496782_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_75bcef496782_8 xs = .no) :=
  ⟨positive_iff check_75bcef496782_8 s allSeen xs, negative_iff check_75bcef496782_8 s allSeen xs⟩
example : tests check_75bcef496782_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第二十九条（节选）　共享交通工具运营单位应当科学合理投放运营车辆，加强车辆停放管理，及时修复、清理损坏和废弃车辆。
义务履行逐份记录核对
-/
def check_75bcef496782_29 : Rule :=
  ⟨"共享交通工具运营单位", .duty, "科学合理投放运营车辆，加强车辆停放管理，及时修复、清理损坏和废弃车辆"⟩
theorem rule_75bcef496782_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_75bcef496782_29 s allSeen xs = positive check_75bcef496782_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_75bcef496782_29 x) ∧
    (review check_75bcef496782_29 s allSeen xs = negative check_75bcef496782_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_75bcef496782_29 xs = .no) :=
  ⟨positive_iff check_75bcef496782_29 s allSeen xs, negative_iff check_75bcef496782_29 s allSeen xs⟩
example : tests check_75bcef496782_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
