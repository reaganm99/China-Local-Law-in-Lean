import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《朔州市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93adeb636d5e
原文节选
第六条（节选）　市、县（市、区）人民政府对在植树造林、保护发展森林资源以及森林资源经营管理等方面成绩显著的单位或者个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_dc6d3b0dbf17_6 : Rule :=
  ⟨"市、县（市、区）人民政府对", "在植树造林、保护发展森林资源以及森林资源经营管理等方面成绩显著的", true, true, "，给予", .both⟩
theorem rule_dc6d3b0dbf17_6 (e : Evidence) :
    review check_dc6d3b0dbf17_6 e = .both ↔ ready check_dc6d3b0dbf17_6 e :=
  ready_iff check_dc6d3b0dbf17_6 e
example : tests check_dc6d3b0dbf17_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《朔州市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c3049a57b4
原文节选
第八条（节选）　市、县（市、区）人民政府对在湿地公园保护工作中做出突出贡献的单位和个人给予表彰。
表彰适用对象核对
-/
def check_e0fcf0415bfe_8 : Rule :=
  ⟨"市、县（市、区）人民政府对", "在湿地公园保护工作中做出突出贡献的", true, true, "给予", .praise⟩
theorem rule_e0fcf0415bfe_8 (e : Evidence) :
    review check_e0fcf0415bfe_8 e = .praise ↔ ready check_e0fcf0415bfe_8 e :=
  ready_iff check_e0fcf0415bfe_8 e
example : tests check_e0fcf0415bfe_8 =
    [.praise, .praise, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
