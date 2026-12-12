import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第六条（节选）　对在大气污染防治方面做出显著成绩的单位和个人，按照国家规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_68710c08cc61_6 : Rule :=
  ⟨"对", "在大气污染防治方面做出显著成绩的", true, true, "，按照国家规定给予", .combined⟩
theorem rule_68710c08cc61_6 (e : Evidence) :
    review check_68710c08cc61_6 e = .combined ↔ ready check_68710c08cc61_6 e :=
  ready_iff check_68710c08cc61_6 e
example : tests check_68710c08cc61_6 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第八条（节选）　对在生态保护与修复中做出重大贡献的单位和个人，由市、县（区）人民政府按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_5658314f30bb_8 : Rule :=
  ⟨"对", "在生态保护与修复中做出重大贡献的", true, true, "，由市、县（区）人民政府按照有关规定给予", .both⟩
theorem rule_5658314f30bb_8 (e : Evidence) :
    review check_5658314f30bb_8 e = .both ↔ ready check_5658314f30bb_8 e :=
  ready_iff check_5658314f30bb_8 e
example : tests check_5658314f30bb_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
