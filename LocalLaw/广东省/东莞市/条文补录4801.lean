import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第九条（节选）　市人民政府、镇人民政府（街道办事处）对在市容和环境卫生工作中成绩显著的单位和个人，按照国家和省的规定给予奖励。
奖励适用对象核对
-/
def check_fa0e74f8f417_9 : Rule :=
  ⟨"市人民政府、镇人民政府（街道办事处）对", "在市容和环境卫生工作中成绩显著的", true, true, "，按照国家和省的规定给予", .reward⟩
theorem rule_fa0e74f8f417_9 (e : Evidence) :
    review check_fa0e74f8f417_9 e = .reward ↔ ready check_fa0e74f8f417_9 e :=
  ready_iff check_fa0e74f8f417_9 e
example : tests check_fa0e74f8f417_9 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
