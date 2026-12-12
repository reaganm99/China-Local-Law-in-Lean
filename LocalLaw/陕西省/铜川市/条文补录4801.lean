import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第十条（节选）　市、区（县）人民政府对在照金革命旧址抢救、保护、管理和利用工作中做出突出贡献的单位和个人给予表彰奖励。
表彰奖励适用对象核对
-/
def check_0b59817a509b_10 : Rule :=
  ⟨"市、区（县）人民政府对", "在照金革命旧址抢救、保护、管理和利用工作中做出突出贡献的", true, true, "给予", .combined⟩
theorem rule_0b59817a509b_10 (e : Evidence) :
    review check_0b59817a509b_10 e = .combined ↔ ready check_0b59817a509b_10 e :=
  ready_iff check_0b59817a509b_10 e
example : tests check_0b59817a509b_10 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
