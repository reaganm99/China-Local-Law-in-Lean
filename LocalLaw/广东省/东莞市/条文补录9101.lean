import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第十四条（节选）　市人民代表大会有关的专门委员会、常务委员会有关的工作机构应当分别对立法建议项目进行初步审查，提出是否列入立法规划和年度立法计划的意见。
义务履行逐份记录核对
-/
def check_77da23ff9927_14 : Rule :=
  ⟨"市人民代表大会有关的专门委员会、常务委员会有关的工作机构", .duty, "分别对立法建议项目进行初步审查，提出是否列入立法规划和年度立法计划的意见"⟩
theorem rule_77da23ff9927_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_77da23ff9927_14 s allSeen xs = positive check_77da23ff9927_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_77da23ff9927_14 x) ∧
    (review check_77da23ff9927_14 s allSeen xs = negative check_77da23ff9927_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_77da23ff9927_14 xs = .no) :=
  ⟨positive_iff check_77da23ff9927_14 s allSeen xs, negative_iff check_77da23ff9927_14 s allSeen xs⟩
example : tests check_77da23ff9927_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第六十六条（节选）　市住房城乡建设部门可以根据本条例制定配套规定。
可选行为逐份记录核对
-/
def check_0c0536d35958_66 : Rule :=
  ⟨"市住房城乡建设部门", .permission, "根据本条例制定配套规定"⟩
theorem rule_0c0536d35958_66 (s allSeen : Fact) (xs : List Entry) :
    (review check_0c0536d35958_66 s allSeen xs = positive check_0c0536d35958_66.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0c0536d35958_66 x) ∧
    (review check_0c0536d35958_66 s allSeen xs = negative check_0c0536d35958_66.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0c0536d35958_66 xs = .no) :=
  ⟨positive_iff check_0c0536d35958_66 s allSeen xs, negative_iff check_0c0536d35958_66 s allSeen xs⟩
example : tests check_0c0536d35958_66 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《东莞市零散工业废水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106e89543733
原文节选
第三十八条（节选）　市生态环境部门可以根据本条例制定工作指引。
可选行为逐份记录核对
-/
def check_5075cc15ef91_38 : Rule :=
  ⟨"市生态环境部门", .permission, "根据本条例制定工作指引"⟩
theorem rule_5075cc15ef91_38 (s allSeen : Fact) (xs : List Entry) :
    (review check_5075cc15ef91_38 s allSeen xs = positive check_5075cc15ef91_38.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5075cc15ef91_38 x) ∧
    (review check_5075cc15ef91_38 s allSeen xs = negative check_5075cc15ef91_38.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5075cc15ef91_38 xs = .no) :=
  ⟨positive_iff check_5075cc15ef91_38 s allSeen xs, negative_iff check_5075cc15ef91_38 s allSeen xs⟩
example : tests check_5075cc15ef91_38 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
