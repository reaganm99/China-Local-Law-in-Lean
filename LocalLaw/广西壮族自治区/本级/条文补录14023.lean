import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《广西壮族自治区体育场地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283edcae7e56
原文节选
第十八条（节选）　对在管理体育场地工作中有显著成绩的单位和个人，各级人民政府、县级以上体育行政主管部门给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_ad8573023733_18 : Rule :=
  ⟨"对", "在管理体育场地工作中有显著成绩的", true, true, "，各级人民政府、县级以上体育行政主管部门给予", .either⟩
theorem rule_ad8573023733_18 (e : Evidence) :
    review check_ad8573023733_18 e = .either ↔ ready check_ad8573023733_18 e :=
  ready_iff check_ad8573023733_18 e
example : tests check_ad8573023733_18 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
