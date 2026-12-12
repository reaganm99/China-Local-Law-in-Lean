import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《宝鸡市周原遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943aaa21683aa6
原文节选
第二十三条（节选）　在周原遗址保护区划以外发现与周原遗址有关的重大考古发现，应当及时报告。
履行时间限定核对
-/
def check_9abb529e6cd5_23 : Rule :=
  ⟨"在周原遗址保护区划以外发现与周原遗址有关的重大考古发现，应当", "报告", .timely, none⟩
theorem rule_9abb529e6cd5_23 (e : Evidence) :
    review check_9abb529e6cd5_23 e = .met ↔ fulfilled check_9abb529e6cd5_23 e :=
  met_iff check_9abb529e6cd5_23 e
example : tests check_9abb529e6cd5_23 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《宝鸡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e5494dceb7a34
原文节选
第十四条（节选）　出现破损、污秽的，所有权人或者管理人应当及时清洗、修复、更换。
履行时间限定核对
-/
def check_17caea9dfeb5_14 : Rule :=
  ⟨"出现破损、污秽的，所有权人或者管理人应当", "清洗、修复、更换", .timely, none⟩
theorem rule_17caea9dfeb5_14 (e : Evidence) :
    review check_17caea9dfeb5_14 e = .met ↔ fulfilled check_17caea9dfeb5_14 e :=
  met_iff check_17caea9dfeb5_14 e
example : tests check_17caea9dfeb5_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《宝鸡市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215f985264ab
原文节选
第二十五条（节选）　市、县（区）文化和旅游主管部门或者执法部门应当公开投诉、举报方式等信息，
履行方式限定核对
-/
def check_9ccd462ab41d_25 : Rule :=
  ⟨"市、县（区）文化和旅游主管部门或者执法部门应当", "投诉、举报方式等信息", .publicly, none⟩
theorem rule_9ccd462ab41d_25 (e : Evidence) :
    review check_9ccd462ab41d_25 e = .met ↔ fulfilled check_9ccd462ab41d_25 e :=
  met_iff check_9ccd462ab41d_25 e
example : tests check_9ccd462ab41d_25 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
