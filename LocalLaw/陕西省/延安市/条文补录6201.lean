import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第十二条（节选）　外观出现污渍、破损的，所有权人或者管理人应当及时清洗、修复。
履行时间限定核对
-/
def check_acb4bdf41d93_12 : Rule :=
  ⟨"外观出现污渍、破损的，所有权人或者管理人应当", "清洗、修复", .timely, none⟩
theorem rule_acb4bdf41d93_12 (e : Evidence) :
    review check_acb4bdf41d93_12 e = .met ↔ fulfilled check_acb4bdf41d93_12 e :=
  met_iff check_acb4bdf41d93_12 e
example : tests check_acb4bdf41d93_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第十五条（节选）　出现破损、污秽的，所有权人或者管理人应当及时处理。
履行时间限定核对
-/
def check_acb4bdf41d93_15 : Rule :=
  ⟨"出现破损、污秽的，所有权人或者管理人应当", "处理", .timely, none⟩
theorem rule_acb4bdf41d93_15 (e : Evidence) :
    review check_acb4bdf41d93_15 e = .met ↔ fulfilled check_acb4bdf41d93_15 e :=
  met_iff check_acb4bdf41d93_15 e
example : tests check_acb4bdf41d93_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第二十九条（节选）　市、县（市、区）文化主管部门应当优先选送濒危项目传承人到职业技术院校进行相关专业学习培训，
履行方式限定核对
-/
def check_1a8d9de1585a_29 : Rule :=
  ⟨"市、县（市、区）文化主管部门应当", "选送濒危项目传承人到职业技术院校进行相关专业学习培训", .priority, none⟩
theorem rule_1a8d9de1585a_29 (e : Evidence) :
    review check_1a8d9de1585a_29 e = .met ↔ fulfilled check_1a8d9de1585a_29 e :=
  met_iff check_1a8d9de1585a_29 e
example : tests check_1a8d9de1585a_29 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
