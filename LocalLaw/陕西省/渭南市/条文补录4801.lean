import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第九条（节选）　韩城市人民政府应当对在古城保护工作中做出突出贡献的单位和个人，依法给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_8710586137b1_9 : Rule :=
  ⟨"韩城市人民政府应当对", "在古城保护工作中做出突出贡献的", true, true, "，依法给予", .both⟩
theorem rule_8710586137b1_9 (e : Evidence) :
    review check_8710586137b1_9 e = .both ↔ ready check_8710586137b1_9 e :=
  ready_iff check_8710586137b1_9 e
example : tests check_8710586137b1_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
