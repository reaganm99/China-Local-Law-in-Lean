import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第三十条（节选）　对为少数民族各项建设和民族团结进步事业做出突出贡献的单位和个人，市、市辖区人民政府应给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_ffe702c5e8ef_30 : Rule :=
  ⟨"对", "为少数民族各项建设和民族团结进步事业做出突出贡献的", true, true, "，市、市辖区人民政府应给予", .both⟩
theorem rule_ffe702c5e8ef_30 (e : Evidence) :
    review check_ffe702c5e8ef_30 e = .both ↔ ready check_ffe702c5e8ef_30 e :=
  ready_iff check_ffe702c5e8ef_30 e
example : tests check_ffe702c5e8ef_30 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
