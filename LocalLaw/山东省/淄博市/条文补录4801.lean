import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第十条（节选）　对在城市绿化工作中做出突出贡献的单位和个人，市、区人民政府应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_367c357a3d58_10 : Rule :=
  ⟨"对", "在城市绿化工作中做出突出贡献的", true, true, "，市、区人民政府应当给予", .both⟩
theorem rule_367c357a3d58_10 (e : Evidence) :
    review check_367c357a3d58_10 e = .both ↔ ready check_367c357a3d58_10 e :=
  ready_iff check_367c357a3d58_10 e
example : tests check_367c357a3d58_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第八条（节选）　对在市容和环境卫生工作中做出显著成绩和较大贡献的单位、个人，由市、区县人民政府按照规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_a8d377d02356_8 : Rule :=
  ⟨"对", "在市容和环境卫生工作中做出显著成绩和较大贡献的", true, true, "，由市、区县人民政府按照规定给予", .listed⟩
theorem rule_a8d377d02356_8 (e : Evidence) :
    review check_a8d377d02356_8 e = .listed ↔ ready check_a8d377d02356_8 e :=
  ready_iff check_a8d377d02356_8 e
example : tests check_a8d377d02356_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第七条（节选）　市、区县人民政府应当对在消防工作中做出突出成绩的单位和个人给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_7e20130375a1_7 : Rule :=
  ⟨"市、区县人民政府应当对", "在消防工作中做出突出成绩的", true, true, "给予", .listed⟩
theorem rule_7e20130375a1_7 (e : Evidence) :
    review check_7e20130375a1_7 e = .listed ↔ ready check_7e20130375a1_7 e :=
  ready_iff check_7e20130375a1_7 e
example : tests check_7e20130375a1_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
