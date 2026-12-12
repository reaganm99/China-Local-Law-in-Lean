import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《营口市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d
原文节选
第十条（节选）　对在城市供水用水和节约用水工作中做出显著成绩的单位和个人，由市和县（市）区人民政府或者城市供水行政主管部门给予奖励。
奖励适用对象核对
-/
def check_32a51c9df1f8_10 : Rule :=
  ⟨"对", "在城市供水用水和节约用水工作中做出显著成绩的", true, true, "，由市和县（市）区人民政府或者城市供水行政主管部门给予", .reward⟩
theorem rule_32a51c9df1f8_10 (e : Evidence) :
    review check_32a51c9df1f8_10 e = .reward ↔ ready check_32a51c9df1f8_10 e :=
  ready_iff check_32a51c9df1f8_10 e
example : tests check_32a51c9df1f8_10 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《营口市饮用水水源保护区污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d
原文节选
第九条（节选）　对防治饮用水水源污染作出突出成绩的单位和个人，由市和县（市）区人民政府或者相关主管部门给予奖励。
奖励适用对象核对
-/
def check_eb769f1df913_9 : Rule :=
  ⟨"对", "防治饮用水水源污染作出突出成绩的", true, true, "，由市和县（市）区人民政府或者相关主管部门给予", .reward⟩
theorem rule_eb769f1df913_9 (e : Evidence) :
    review check_eb769f1df913_9 e = .reward ↔ ready check_eb769f1df913_9 e :=
  ready_iff check_eb769f1df913_9 e
example : tests check_eb769f1df913_9 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
