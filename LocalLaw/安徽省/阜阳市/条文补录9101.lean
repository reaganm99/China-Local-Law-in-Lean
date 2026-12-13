import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第三十八条（节选）　市场监管、人力资源社会保障、税务、海关等部门可以依法共享企业年度报告有关信息，企业只需填报一次年度报告，无需再向多个部门重复报送。
可选行为逐份记录核对
-/
def check_3c6a2eefc720_38 : Rule :=
  ⟨"市场监管、人力资源社会保障、税务、海关等部门", .permission, "依法共享企业年度报告有关信息，企业只需填报一次年度报告，无需再向多个部门重复报送"⟩
theorem rule_3c6a2eefc720_38 (s allSeen : Fact) (xs : List Entry) :
    (review check_3c6a2eefc720_38 s allSeen xs = positive check_3c6a2eefc720_38.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3c6a2eefc720_38 x) ∧
    (review check_3c6a2eefc720_38 s allSeen xs = negative check_3c6a2eefc720_38.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3c6a2eefc720_38 xs = .no) :=
  ⟨positive_iff check_3c6a2eefc720_38 s allSeen xs, negative_iff check_3c6a2eefc720_38 s allSeen xs⟩
example : tests check_3c6a2eefc720_38 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《阜阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded
原文节选
第八条（节选）　公民应当牢固树立国家观念，维护国家安全、荣誉和利益，维护国家统一和民族团结；
义务履行逐份记录核对
-/
def check_a05c95beddff_8 : Rule :=
  ⟨"公民", .duty, "牢固树立国家观念，维护国家安全、荣誉和利益，维护国家统一和民族团结"⟩
theorem rule_a05c95beddff_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_a05c95beddff_8 s allSeen xs = positive check_a05c95beddff_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a05c95beddff_8 x) ∧
    (review check_a05c95beddff_8 s allSeen xs = negative check_a05c95beddff_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a05c95beddff_8 xs = .no) :=
  ⟨positive_iff check_a05c95beddff_8 s allSeen xs, negative_iff check_a05c95beddff_8 s allSeen xs⟩
example : tests check_a05c95beddff_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《阜阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba07154594c36
原文节选
第十三条（节选）　人力资源和社会保障、财政部门应当对符合条件的非物质文化遗产工坊带头人按照规定给予费用减免、场地安排、创业担保贷款及贴息、一次性创业补贴和创业培训补贴等政策支持。
义务履行逐份记录核对
-/
def check_32ac79206290_13 : Rule :=
  ⟨"人力资源和社会保障、财政部门", .duty, "对符合条件的非物质文化遗产工坊带头人按照规定给予费用减免、场地安排、创业担保贷款及贴息、一次性创业补贴和创业培训补贴等政策支持"⟩
theorem rule_32ac79206290_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_32ac79206290_13 s allSeen xs = positive check_32ac79206290_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_32ac79206290_13 x) ∧
    (review check_32ac79206290_13 s allSeen xs = negative check_32ac79206290_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_32ac79206290_13 xs = .no) :=
  ⟨positive_iff check_32ac79206290_13 s allSeen xs, negative_iff check_32ac79206290_13 s allSeen xs⟩
example : tests check_32ac79206290_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
