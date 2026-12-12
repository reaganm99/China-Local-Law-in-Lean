import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第六条（节选）　各级人民政府对认真执行本条例，在城市市容和环境卫生工作中做出显著成绩的单位和个人，应给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_04c0d6be4552_6 : Rule :=
  ⟨"各级人民政府对", "认真执行本条例，在城市市容和环境卫生工作中做出显著成绩的", true, true, "，应给予", .both⟩
theorem rule_04c0d6be4552_6 (e : Evidence) :
    review check_04c0d6be4552_6 e = .both ↔ ready check_04c0d6be4552_6 e :=
  ready_iff check_04c0d6be4552_6 e
example : tests check_04c0d6be4552_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第八条（节选）　市、县（市）区人民政府对在城镇绿化工作中做出显著成绩的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_b6151985deb4_8 : Rule :=
  ⟨"市、县（市）区人民政府对", "在城镇绿化工作中做出显著成绩的", true, true, "，应当给予", .both⟩
theorem rule_b6151985deb4_8 (e : Evidence) :
    review check_b6151985deb4_8 e = .both ↔ ready check_b6151985deb4_8 e :=
  ready_iff check_b6151985deb4_8 e
example : tests check_b6151985deb4_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文节选
第五条（节选）　对在风景区保护、建设和管理中做出显著成绩或者突出贡献的单位和个人，市人民政府或者管委会应当给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_f9b6e26766b2_5 : Rule :=
  ⟨"对", "在风景区保护、建设和管理中做出显著成绩或者突出贡献的", true, true, "，市人民政府或者管委会应当给予", .either⟩
theorem rule_f9b6e26766b2_5 (e : Evidence) :
    review check_f9b6e26766b2_5 e = .either ↔ ready check_f9b6e26766b2_5 e :=
  ready_iff check_f9b6e26766b2_5 e
example : tests check_f9b6e26766b2_5 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
