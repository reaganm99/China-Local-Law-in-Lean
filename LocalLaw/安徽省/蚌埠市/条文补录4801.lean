import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《蚌埠市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853ce9a02d7f
原文节选
第四十四条（节选）　市、县（区）人民政府鼓励、引导和支持公众参与城市管理，对做出显著贡献的单位和个人按照规定给予表彰。
表彰适用对象核对
-/
def check_06a49b6dc57f_44 : Rule :=
  ⟨"市、县（区）人民政府鼓励、引导和支持公众参与城市管理，对", "做出显著贡献的", true, true, "按照规定给予", .praise⟩
theorem rule_06a49b6dc57f_44 (e : Evidence) :
    review check_06a49b6dc57f_44 e = .praise ↔ ready check_06a49b6dc57f_44 e :=
  ready_iff check_06a49b6dc57f_44 e
example : tests check_06a49b6dc57f_44 =
    [.praise, .praise, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《蚌埠市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e9df981713
原文节选
第八条（节选）　市、县（区）人民政府对在城镇绿化工作中成绩显著的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_28538618fb8a_8 : Rule :=
  ⟨"市、县（区）人民政府对", "在城镇绿化工作中成绩显著的", true, true, "，给予", .both⟩
theorem rule_28538618fb8a_8 (e : Evidence) :
    review check_28538618fb8a_8 e = .both ↔ ready check_28538618fb8a_8 e :=
  ready_iff check_28538618fb8a_8 e
example : tests check_28538618fb8a_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
