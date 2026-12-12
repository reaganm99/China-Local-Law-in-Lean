import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《荆门市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a
原文节选
第十一条（节选）　对农业面源污染防治工作中做出显著成绩的单位和个人，县级以上人民政府及其有关部门应当给予奖励。
奖励适用对象核对
-/
def check_ac4e1145cbad_11 : Rule :=
  ⟨"对", "农业面源污染防治工作中做出显著成绩的", true, true, "，县级以上人民政府及其有关部门应当给予", .reward⟩
theorem rule_ac4e1145cbad_11 (e : Evidence) :
    review check_ac4e1145cbad_11 e = .reward ↔ ready check_ac4e1145cbad_11 e :=
  ready_iff check_ac4e1145cbad_11 e
example : tests check_ac4e1145cbad_11 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
