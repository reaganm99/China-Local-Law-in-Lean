import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第八条（节选）　对历史文化名城保护工作中做出突出贡献的单位和个人，由市、区人民政府给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_606fdc3be4c2_8 : Rule :=
  ⟨"对", "历史文化名城保护工作中做出突出贡献的", true, true, "，由市、区人民政府给予", .both⟩
theorem rule_606fdc3be4c2_8 (e : Evidence) :
    review check_606fdc3be4c2_8 e = .both ↔ ready check_606fdc3be4c2_8 e :=
  ready_iff check_606fdc3be4c2_8 e
example : tests check_606fdc3be4c2_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
