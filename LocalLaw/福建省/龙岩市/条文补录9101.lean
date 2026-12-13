import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第十八条（节选）　市、县（市、区）教育主管部门应当会同发展和改革、财政等部门，提出中小学校、幼儿园年度建设计划，报请本级人民政府批准后列入当年政府投资建设计划。
义务履行逐份记录核对
-/
def check_7629b2acbbe3_18 : Rule :=
  ⟨"市、县（市、区）教育主管部门", .duty, "会同发展和改革、财政等部门，提出中小学校、幼儿园年度建设计划，报请本级人民政府批准后列入当年政府投资建设计划"⟩
theorem rule_7629b2acbbe3_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_7629b2acbbe3_18 s allSeen xs = positive check_7629b2acbbe3_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7629b2acbbe3_18 x) ∧
    (review check_7629b2acbbe3_18 s allSeen xs = negative check_7629b2acbbe3_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7629b2acbbe3_18 xs = .no) :=
  ⟨positive_iff check_7629b2acbbe3_18 s allSeen xs, negative_iff check_7629b2acbbe3_18 s allSeen xs⟩
example : tests check_7629b2acbbe3_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第三十五条（节选）　市人民政府可以根据文明行为促进工作需要，确定需要列入重点治理清单的其他不文明行为，报市人民代表大会常务委员会批准后适用本条例相关规定。
可选行为逐份记录核对
-/
def check_6e514d429798_35 : Rule :=
  ⟨"市人民政府", .permission, "根据文明行为促进工作需要，确定需要列入重点治理清单的其他不文明行为，报市人民代表大会常务委员会批准后适用本条例相关规定"⟩
theorem rule_6e514d429798_35 (s allSeen : Fact) (xs : List Entry) :
    (review check_6e514d429798_35 s allSeen xs = positive check_6e514d429798_35.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6e514d429798_35 x) ∧
    (review check_6e514d429798_35 s allSeen xs = negative check_6e514d429798_35.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6e514d429798_35 xs = .no) :=
  ⟨positive_iff check_6e514d429798_35 s allSeen xs, negative_iff check_6e514d429798_35 s allSeen xs⟩
example : tests check_6e514d429798_35 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
