import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文节选
第七条（节选）　对在节约用水科学研究中有发明创造的，推广节约用水先进技术成绩显著的，以及在节约用水工作中成绩显著的单位和个人，各级人民政府、城市节水主管部门和有关单位应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_09ed195d39de_7 : Rule :=
  ⟨"对", "在节约用水科学研究中有发明创造的，推广节约用水先进技术成绩显著的，以及在节约用水工作中成绩显著的", true, true, "，各级人民政府、城市节水主管部门和有关单位应当给予", .both⟩
theorem rule_09ed195d39de_7 (e : Evidence) :
    review check_09ed195d39de_7 e = .both ↔ ready check_09ed195d39de_7 e :=
  ready_iff check_09ed195d39de_7 e
example : tests check_09ed195d39de_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
