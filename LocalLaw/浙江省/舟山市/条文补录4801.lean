import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文节选
第十七条（节选）　对慈善公益活动中表现突出的单位和个人，市、县（区）人民政府及其有关行政主管部门应当给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_93f0a4f444e3_17 : Rule :=
  ⟨"对", "慈善公益活动中表现突出的", true, true, "，市、县（区）人民政府及其有关行政主管部门应当给予", .listed⟩
theorem rule_93f0a4f444e3_17 (e : Evidence) :
    review check_93f0a4f444e3_17 e = .listed ↔ ready check_93f0a4f444e3_17 e :=
  ready_iff check_93f0a4f444e3_17 e
example : tests check_93f0a4f444e3_17 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
