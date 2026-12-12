import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第六十一条（节选）　市、县（市、区）人民政府和同级工会对在企业民主管理工作中做出突出贡献的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_441b8cf717e2_61 : Rule :=
  ⟨"市、县（市、区）人民政府和同级工会对", "在企业民主管理工作中做出突出贡献的", true, true, "，应当给予", .both⟩
theorem rule_441b8cf717e2_61 (e : Evidence) :
    review check_441b8cf717e2_61 e = .both ↔ ready check_441b8cf717e2_61 e :=
  ready_iff check_441b8cf717e2_61 e
example : tests check_441b8cf717e2_61 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《济南市农村成人教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d476861388
原文节选
第十九条（节选）　各级人民政府对在农村成人教育工作中取得显著成绩的单位和个人，应当给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_90ac9de26bfd_19 : Rule :=
  ⟨"各级人民政府对", "在农村成人教育工作中取得显著成绩的", true, true, "，应当给予", .listed⟩
theorem rule_90ac9de26bfd_19 (e : Evidence) :
    review check_90ac9de26bfd_19 e = .listed ↔ ready check_90ac9de26bfd_19 e :=
  ready_iff check_90ac9de26bfd_19 e
example : tests check_90ac9de26bfd_19 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《济南市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175788f6b5b46b7
原文节选
第九条（节选）　市、县（区）人民政府及其有关部门对在历史文化名城保护工作中做出突出贡献的单位和个人，按照国家有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_bf198918c95b_9 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门对", "在历史文化名城保护工作中做出突出贡献的", true, true, "，按照国家有关规定给予", .both⟩
theorem rule_bf198918c95b_9 (e : Evidence) :
    review check_bf198918c95b_9 e = .both ↔ ready check_bf198918c95b_9 e :=
  ready_iff check_bf198918c95b_9 e
example : tests check_bf198918c95b_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《济南市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
原文节选
第九条（节选）　对在气象灾害防御工作中做出突出贡献的单位和个人，按照国家有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_556720ee47d8_9 : Rule :=
  ⟨"对", "在气象灾害防御工作中做出突出贡献的", true, true, "，按照国家有关规定给予", .both⟩
theorem rule_556720ee47d8_9 (e : Evidence) :
    review check_556720ee47d8_9 e = .both ↔ ready check_556720ee47d8_9 e :=
  ready_iff check_556720ee47d8_9 e
example : tests check_556720ee47d8_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
