import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第九条（节选）　市、县级人民政府或者园林部门对在城市园林绿化工作中成绩显著的单位和个人，应当给予奖励。
奖励适用对象核对
-/
def check_0e413a032353_9 : Rule :=
  ⟨"市、县级人民政府或者园林部门对", "在城市园林绿化工作中成绩显著的", true, true, "，应当给予", .reward⟩
theorem rule_0e413a032353_9 (e : Evidence) :
    review check_0e413a032353_9 e = .reward ↔ ready check_0e413a032353_9 e :=
  ready_iff check_0e413a032353_9 e
example : tests check_0e413a032353_9 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
