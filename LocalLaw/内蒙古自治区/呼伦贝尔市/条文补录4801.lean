import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《内蒙古大兴安岭汗马国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e9a782d34883
原文节选
第八条（节选）　对在保护区建设、保护、管理和科学研究等工作中做出显著成绩的单位和个人，由保护区主管部门或者保护区管理机构给予表彰奖励。
表彰奖励适用对象核对
-/
def check_f3c4a32e9515_8 : Rule :=
  ⟨"对", "在保护区建设、保护、管理和科学研究等工作中做出显著成绩的", true, true, "，由保护区主管部门或者保护区管理机构给予", .combined⟩
theorem rule_f3c4a32e9515_8 (e : Evidence) :
    review check_f3c4a32e9515_8 e = .combined ↔ ready check_f3c4a32e9515_8 e :=
  ready_iff check_f3c4a32e9515_8 e
example : tests check_f3c4a32e9515_8 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
