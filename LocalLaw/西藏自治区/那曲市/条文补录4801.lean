import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第九条（节选）　对在那曲冬虫夏草资源保护、管理工作中作出显著成绩的单位和个人，市、县（区）人民政府按照规定给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_5972f075a288_9 : Rule :=
  ⟨"对", "在那曲冬虫夏草资源保护、管理工作中作出显著成绩的", true, true, "，市、县（区）人民政府按照规定给予", .listed⟩
theorem rule_5972f075a288_9 (e : Evidence) :
    review check_5972f075a288_9 e = .listed ↔ ready check_5972f075a288_9 e :=
  ready_iff check_5972f075a288_9 e
example : tests check_5972f075a288_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
