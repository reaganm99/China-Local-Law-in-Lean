import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《淮南市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843e7f30362
原文节选
第三十七条（节选）　每年对拥军优属工作中成绩显著的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_1733519e77a0_37 : Rule :=
  ⟨"每年对", "拥军优属工作中成绩显著的", true, true, "给予", .both⟩
theorem rule_1733519e77a0_37 (e : Evidence) :
    review check_1733519e77a0_37 e = .both ↔ ready check_1733519e77a0_37 e :=
  ready_iff check_1733519e77a0_37 e
example : tests check_1733519e77a0_37 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《淮南市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
原文节选
第三十条（节选）　对在法治宣传教育工作中作出显著成绩的单位或者个人，由市、县（区）人民政府给予表彰奖励。
表彰奖励适用对象核对
-/
def check_ab71613475ed_30 : Rule :=
  ⟨"对", "在法治宣传教育工作中作出显著成绩的", true, true, "，由市、县（区）人民政府给予", .combined⟩
theorem rule_ab71613475ed_30 (e : Evidence) :
    review check_ab71613475ed_30 e = .combined ↔ ready check_ab71613475ed_30 e :=
  ready_iff check_ab71613475ed_30 e
example : tests check_ab71613475ed_30 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
