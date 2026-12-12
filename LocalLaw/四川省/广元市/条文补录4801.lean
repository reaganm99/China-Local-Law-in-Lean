import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第十二条（节选）　对在城市市容和环境卫生工作中成绩显著的单位和个人，按照国家有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_76ff025e8a28_12 : Rule :=
  ⟨"对", "在城市市容和环境卫生工作中成绩显著的", true, true, "，按照国家有关规定给予", .combined⟩
theorem rule_76ff025e8a28_12 (e : Evidence) :
    review check_76ff025e8a28_12 e = .combined ↔ ready check_76ff025e8a28_12 e :=
  ready_iff check_76ff025e8a28_12 e
example : tests check_76ff025e8a28_12 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《广元市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f
原文节选
第八条（节选）　对在文明行为促进工作中做出突出贡献的单位和个人按照国家有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_b4f5e94db980_8 : Rule :=
  ⟨"对", "在文明行为促进工作中做出突出贡献的", true, true, "按照国家有关规定给予", .both⟩
theorem rule_b4f5e94db980_8 (e : Evidence) :
    review check_b4f5e94db980_8 e = .both ↔ ready check_b4f5e94db980_8 e :=
  ready_iff check_b4f5e94db980_8 e
example : tests check_b4f5e94db980_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
