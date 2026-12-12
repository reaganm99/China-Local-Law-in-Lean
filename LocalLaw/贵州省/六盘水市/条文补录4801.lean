import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《六盘水市乌蒙大草原景区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c29f6f6c3f96
原文节选
第七条（节选）　对在景区保护中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_68ce973a0821_7 : Rule :=
  ⟨"对", "在景区保护中做出显著成绩的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_68ce973a0821_7 (e : Evidence) :
    review check_68ce973a0821_7 e = .listed ↔ ready check_68ce973a0821_7 e :=
  ready_iff check_68ce973a0821_7 e
example : tests check_68ce973a0821_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第六条（节选）　县级以上人民政府对在村寨规划工作中作出突出贡献的单位和个人，按照国家和省的有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_772b33a82ed0_6 : Rule :=
  ⟨"县级以上人民政府对", "在村寨规划工作中作出突出贡献的", true, true, "，按照国家和省的有关规定给予", .combined⟩
theorem rule_772b33a82ed0_6 (e : Evidence) :
    review check_772b33a82ed0_6 e = .combined ↔ ready check_772b33a82ed0_6 e :=
  ready_iff check_772b33a82ed0_6 e
example : tests check_772b33a82ed0_6 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《六盘水市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0661538062426
原文节选
第七条（节选）　对在景区规划建设、保护管理、区域协作等活动中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_d6174c76a2a0_7 : Rule :=
  ⟨"对", "在景区规划建设、保护管理、区域协作等活动中做出显著成绩的", true, true, "，按照国家和省有关规定给予", .listed⟩
theorem rule_d6174c76a2a0_7 (e : Evidence) :
    review check_d6174c76a2a0_7 e = .listed ↔ ready check_d6174c76a2a0_7 e :=
  ready_iff check_d6174c76a2a0_7 e
example : tests check_d6174c76a2a0_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
