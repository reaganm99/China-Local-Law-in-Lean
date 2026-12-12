import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第八条（节选）　市、县（市、区）人民政府对在农村生活垃圾治理工作中做出显著成绩的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_1e8ce9ade0f5_8 : Rule :=
  ⟨"市、县（市、区）人民政府对", "在农村生活垃圾治理工作中做出显著成绩的", true, true, "，应当给予", .both⟩
theorem rule_1e8ce9ade0f5_8 (e : Evidence) :
    review check_1e8ce9ade0f5_8 e = .both ↔ ready check_1e8ce9ade0f5_8 e :=
  ready_iff check_1e8ce9ade0f5_8 e
example : tests check_1e8ce9ade0f5_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第八条（节选）　市、县（市、区）人民政府对在地热资源保护工作中做出显著成绩的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_78057e6cea68_8 : Rule :=
  ⟨"市、县（市、区）人民政府对", "在地热资源保护工作中做出显著成绩的", true, true, "给予", .both⟩
theorem rule_78057e6cea68_8 (e : Evidence) :
    review check_78057e6cea68_8 e = .both ↔ ready check_78057e6cea68_8 e :=
  ready_iff check_78057e6cea68_8 e
example : tests check_78057e6cea68_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文节选
第十条（节选）　市、县（市、区）人民政府和咸宁高新技术产业开发区管理委员会对在山体保护工作中做出突出贡献的单位和个人，应当给予表彰奖励。
表彰奖励适用对象核对
-/
def check_a8a6ce332521_10 : Rule :=
  ⟨"市、县（市、区）人民政府和咸宁高新技术产业开发区管理委员会对", "在山体保护工作中做出突出贡献的", true, true, "，应当给予", .combined⟩
theorem rule_a8a6ce332521_10 (e : Evidence) :
    review check_a8a6ce332521_10 e = .combined ↔ ready check_a8a6ce332521_10 e :=
  ready_iff check_a8a6ce332521_10 e
example : tests check_a8a6ce332521_10 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
