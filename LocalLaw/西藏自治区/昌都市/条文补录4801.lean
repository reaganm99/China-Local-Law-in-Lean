import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第十条（节选）　对在市容环境卫生工作中成绩显著的单位和个人，各级人民政府应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_aca150766727_10 : Rule :=
  ⟨"对", "在市容环境卫生工作中成绩显著的", true, true, "，各级人民政府应当给予", .both⟩
theorem rule_aca150766727_10 (e : Evidence) :
    review check_aca150766727_10 e = .both ↔ ready check_aca150766727_10 e :=
  ready_iff check_aca150766727_10 e
example : tests check_aca150766727_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《昌都市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
原文节选
第二十四条（节选）　对在爱国卫生工作中取得显著成绩的单位和个人，各级人民政府或者爱卫会应给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_3f81fb051c07_24 : Rule :=
  ⟨"对", "在爱国卫生工作中取得显著成绩的", true, true, "，各级人民政府或者爱卫会应给予", .both⟩
theorem rule_3f81fb051c07_24 (e : Evidence) :
    review check_3f81fb051c07_24 e = .both ↔ ready check_3f81fb051c07_24 e :=
  ready_iff check_3f81fb051c07_24 e
example : tests check_3f81fb051c07_24 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
