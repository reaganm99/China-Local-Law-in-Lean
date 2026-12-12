import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文节选
第四条（节选）　市、县（区）人民政府对博物馆事业作出突出贡献或者成绩显著的单位和个人，按照国家和省有关规定给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_40e50f5f2d1b_4 : Rule :=
  ⟨"市、县（区）人民政府对", "博物馆事业作出突出贡献或者成绩显著的", true, true, "，按照国家和省有关规定给予", .either⟩
theorem rule_40e50f5f2d1b_4 (e : Evidence) :
    review check_40e50f5f2d1b_4 e = .either ↔ ready check_40e50f5f2d1b_4 e :=
  ready_iff check_40e50f5f2d1b_4 e
example : tests check_40e50f5f2d1b_4 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文节选
第八条（节选）　市人民政府对在城市绿化工作中成绩显著的单位和个人，应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_5b060620975d_8 : Rule :=
  ⟨"市人民政府对", "在城市绿化工作中成绩显著的", true, true, "，应当给予", .both⟩
theorem rule_5b060620975d_8 (e : Evidence) :
    review check_5b060620975d_8 e = .both ↔ ready check_5b060620975d_8 e :=
  ready_iff check_5b060620975d_8 e
example : tests check_5b060620975d_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《大同市学校校园和周边环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017433f8d50f78c0
原文节选
第七条（节选）　对在学校环境保护工作中做出突出贡献的单位和个人，市、县（区）人民政府应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_ad8cd816021b_7 : Rule :=
  ⟨"对", "在学校环境保护工作中做出突出贡献的", true, true, "，市、县（区）人民政府应当给予", .both⟩
theorem rule_ad8cd816021b_7 (e : Evidence) :
    review check_ad8cd816021b_7 e = .both ↔ ready check_ad8cd816021b_7 e :=
  ready_iff check_ad8cd816021b_7 e
example : tests check_ad8cd816021b_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文节选
第六条（节选）　对在建筑安全生产工作中做出显著成绩的单位和个人，由市、县(区)住房城乡建设主管部门给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_163982b22200_6 : Rule :=
  ⟨"对", "在建筑安全生产工作中做出显著成绩的", true, true, "，由市、县(区)住房城乡建设主管部门给予", .both⟩
theorem rule_163982b22200_6 (e : Evidence) :
    review check_163982b22200_6 e = .both ↔ ready check_163982b22200_6 e :=
  ready_iff check_163982b22200_6 e
example : tests check_163982b22200_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文节选
第六条（节选）　市、县（区）人民政府对在海绵城市建设管理工作中做出突出成绩的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_f1fbfd5b9a98_6 : Rule :=
  ⟨"市、县（区）人民政府对", "在海绵城市建设管理工作中做出突出成绩的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_f1fbfd5b9a98_6 (e : Evidence) :
    review check_f1fbfd5b9a98_6 e = .both ↔ ready check_f1fbfd5b9a98_6 e :=
  ready_iff check_f1fbfd5b9a98_6 e
example : tests check_f1fbfd5b9a98_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
