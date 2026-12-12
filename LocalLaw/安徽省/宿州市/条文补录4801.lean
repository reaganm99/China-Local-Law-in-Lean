import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第九条（节选）　对在淮海战役红色资源保护工作中做出突出贡献的单位、个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_194f2de6a466_9 : Rule :=
  ⟨"对", "在淮海战役红色资源保护工作中做出突出贡献的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_194f2de6a466_9 (e : Evidence) :
    review check_194f2de6a466_9 e = .listed ↔ ready check_194f2de6a466_9 e :=
  ready_iff check_194f2de6a466_9 e
example : tests check_194f2de6a466_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
