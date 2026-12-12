import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第九条（节选）　市、县级人民政府对在城镇绿化工作中作出突出贡献的单位和个人，依照国家和省的相关规定给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_861b96fa9ff0_9 : Rule :=
  ⟨"市、县级人民政府对", "在城镇绿化工作中作出突出贡献的", true, true, "，依照国家和省的相关规定给予", .either⟩
theorem rule_861b96fa9ff0_9 (e : Evidence) :
    review check_861b96fa9ff0_9 e = .either ↔ ready check_861b96fa9ff0_9 e :=
  ready_iff check_861b96fa9ff0_9 e
example : tests check_861b96fa9ff0_9 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《宜宾市李庄古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475494ec74ca
原文节选
第九条（节选）　市、翠屏区人民政府对在李庄古镇保护工作中作出突出贡献的单位和个人，依照国家和省的相关规定给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_d25f127fa427_9 : Rule :=
  ⟨"市、翠屏区人民政府对", "在李庄古镇保护工作中作出突出贡献的", true, true, "，依照国家和省的相关规定给予", .either⟩
theorem rule_d25f127fa427_9 (e : Evidence) :
    review check_d25f127fa427_9 e = .either ↔ ready check_d25f127fa427_9 e :=
  ready_iff check_d25f127fa427_9 e
example : tests check_d25f127fa427_9 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
