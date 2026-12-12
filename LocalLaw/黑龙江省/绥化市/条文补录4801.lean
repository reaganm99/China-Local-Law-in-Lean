import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文节选
第六条（节选）　市、县(市、区)两级人民政府对在城市公园事业发展工作中做出突出贡献的单位和个人应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_e1337683b5ad_6 : Rule :=
  ⟨"市、县(市、区)两级人民政府对", "在城市公园事业发展工作中做出突出贡献的", true, true, "应当给予", .both⟩
theorem rule_e1337683b5ad_6 (e : Evidence) :
    review check_e1337683b5ad_6 e = .both ↔ ready check_e1337683b5ad_6 e :=
  ready_iff check_e1337683b5ad_6 e
example : tests check_e1337683b5ad_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
