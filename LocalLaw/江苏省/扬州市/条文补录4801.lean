import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《扬州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c60e646705
原文节选
第九条（节选）　市、县（市、区）人民政府以及功能区管委会对在畜禽养殖污染防治和废弃物综合利用工作中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_71acaa7a4db3_9 : Rule :=
  ⟨"市、县（市、区）人民政府以及功能区管委会对", "在畜禽养殖污染防治和废弃物综合利用工作中做出显著成绩的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_71acaa7a4db3_9 (e : Evidence) :
    review check_71acaa7a4db3_9 e = .both ↔ ready check_71acaa7a4db3_9 e :=
  ready_iff check_71acaa7a4db3_9 e
example : tests check_71acaa7a4db3_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
