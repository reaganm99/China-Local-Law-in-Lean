import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文节选
第九条（节选）　对在海岸带保护工作中做出突出贡献的单位和个人，市、沿海县(市、区)人民政府按照有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_3b89890049c7_9 : Rule :=
  ⟨"对", "在海岸带保护工作中做出突出贡献的", true, true, "，市、沿海县(市、区)人民政府按照有关规定给予", .combined⟩
theorem rule_3b89890049c7_9 (e : Evidence) :
    review check_3b89890049c7_9 e = .combined ↔ ready check_3b89890049c7_9 e :=
  ready_iff check_3b89890049c7_9 e
example : tests check_3b89890049c7_9 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第三十一条（节选）　对节水成绩显著的单位和个人，按照国家有关规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_6401d47f0ce9_31 : Rule :=
  ⟨"对", "节水成绩显著的", true, true, "，按照国家有关规定给予", .listed⟩
theorem rule_6401d47f0ce9_31 (e : Evidence) :
    review check_6401d47f0ce9_31 e = .listed ↔ ready check_6401d47f0ce9_31 e :=
  ready_iff check_6401d47f0ce9_31 e
example : tests check_6401d47f0ce9_31 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
