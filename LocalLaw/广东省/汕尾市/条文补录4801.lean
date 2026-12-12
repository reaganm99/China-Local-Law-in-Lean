import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《汕尾市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0
原文节选
第十三条（节选）　对在市容和环境卫生工作中做出显著成绩的单位和个人，按照国家有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_54e14f82404f_13 : Rule :=
  ⟨"对", "在市容和环境卫生工作中做出显著成绩的", true, true, "，按照国家有关规定给予", .both⟩
theorem rule_54e14f82404f_13 (e : Evidence) :
    review check_54e14f82404f_13 e = .both ↔ ready check_54e14f82404f_13 e :=
  ready_iff check_54e14f82404f_13 e
example : tests check_54e14f82404f_13 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第九条（节选）　对红色资源保护作出突出贡献的单位或者个人，本市各级人民政府应当给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_af3e5da15d36_9 : Rule :=
  ⟨"对", "红色资源保护作出突出贡献的", true, true, "，本市各级人民政府应当给予", .listed⟩
theorem rule_af3e5da15d36_9 (e : Evidence) :
    review check_af3e5da15d36_9 e = .listed ↔ ready check_af3e5da15d36_9 e :=
  ready_iff check_af3e5da15d36_9 e
example : tests check_af3e5da15d36_9 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
