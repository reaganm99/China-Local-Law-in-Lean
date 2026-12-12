import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第十条（节选）　对在城市绿化工作中成绩显著的单位和个人，市、县（市、区）人民政府应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_49d37d16ddd2_10 : Rule :=
  ⟨"对", "在城市绿化工作中成绩显著的", true, true, "，市、县（市、区）人民政府应当给予", .both⟩
theorem rule_49d37d16ddd2_10 (e : Evidence) :
    review check_49d37d16ddd2_10 e = .both ↔ ready check_49d37d16ddd2_10 e :=
  ready_iff check_49d37d16ddd2_10 e
example : tests check_49d37d16ddd2_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第七条（节选）　对在防治大气污染、保护和改善大气环境方面取得显著成绩的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_0abe56a7124d_7 : Rule :=
  ⟨"对", "在防治大气污染、保护和改善大气环境方面取得显著成绩的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_0abe56a7124d_7 (e : Evidence) :
    review check_0abe56a7124d_7 e = .both ↔ ready check_0abe56a7124d_7 e :=
  ready_iff check_0abe56a7124d_7 e
example : tests check_0abe56a7124d_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
