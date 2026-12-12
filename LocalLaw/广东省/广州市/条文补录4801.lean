import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第十一条（节选）　对市容环境卫生工作有突出贡献的单位和个人，由各级人民政府或者城市管理行政主管部门给予奖励。
奖励适用对象核对
-/
def check_96bfb17d468d_11 : Rule :=
  ⟨"对", "市容环境卫生工作有突出贡献的", true, true, "，由各级人民政府或者城市管理行政主管部门给予", .reward⟩
theorem rule_96bfb17d468d_11 (e : Evidence) :
    review check_96bfb17d468d_11 e = .reward ↔ ready check_96bfb17d468d_11 e :=
  ready_iff check_96bfb17d468d_11 e
example : tests check_96bfb17d468d_11 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
