import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第九条（节选）　对在养老服务中作出突出贡献的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_ea2533851d58_9 : Rule :=
  ⟨"对", "在养老服务中作出突出贡献的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_ea2533851d58_9 (e : Evidence) :
    review check_ea2533851d58_9 e = .both ↔ ready check_ea2533851d58_9 e :=
  ready_iff check_ea2533851d58_9 e
example : tests check_ea2533851d58_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第九条（节选）　对在大运河文化遗产保护传承利用工作中做出突出贡献的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_c277aa3a10cc_9 : Rule :=
  ⟨"对", "在大运河文化遗产保护传承利用工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_c277aa3a10cc_9 (e : Evidence) :
    review check_c277aa3a10cc_9 e = .listed ↔ ready check_c277aa3a10cc_9 e :=
  ready_iff check_c277aa3a10cc_9 e
example : tests check_c277aa3a10cc_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
