import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
原文节选
第二十三条（节选）　市、区（县）人民政府对积极发展旅游业，保护和开发旅游资源成绩突出的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_80080adb45c9_23 : Rule :=
  ⟨"市、区（县）人民政府对", "积极发展旅游业，保护和开发旅游资源成绩突出的", true, true, "，应当给予", .both⟩
theorem rule_80080adb45c9_23 (e : Evidence) :
    review check_80080adb45c9_23 e = .both ↔ ready check_80080adb45c9_23 e :=
  ready_iff check_80080adb45c9_23 e
example : tests check_80080adb45c9_23 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
