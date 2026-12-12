import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第九条（节选）　县级以上人民政府及其有关部门对在历史建筑保护中作出突出贡献的单位和个人，按照有关规定予以表彰、奖励。
表彰、奖励适用对象核对
-/
def check_1df13cb0f7ea_9 : Rule :=
  ⟨"县级以上人民政府及其有关部门对", "在历史建筑保护中作出突出贡献的", true, true, "，按照有关规定予以", .listed⟩
theorem rule_1df13cb0f7ea_9 (e : Evidence) :
    review check_1df13cb0f7ea_9 e = .listed ↔ ready check_1df13cb0f7ea_9 e :=
  ready_iff check_1df13cb0f7ea_9 e
example : tests check_1df13cb0f7ea_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
