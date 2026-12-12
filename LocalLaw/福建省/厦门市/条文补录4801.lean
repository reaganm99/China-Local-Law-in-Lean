import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第九条（节选）　对建设、维护和保护市政工程设施做出显著成绩的单位和个人，由各级人民政府或市政行政主管部门给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_18b1a9e58074_9 : Rule :=
  ⟨"对", "建设、维护和保护市政工程设施做出显著成绩的", true, true, "，由各级人民政府或市政行政主管部门给予", .both⟩
theorem rule_18b1a9e58074_9 (e : Evidence) :
    review check_18b1a9e58074_9 e = .both ↔ ready check_18b1a9e58074_9 e :=
  ready_iff check_18b1a9e58074_9 e
example : tests check_18b1a9e58074_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第八条（节选）　对保护和改善生态环境做出显著成绩的单位和个人，由市、区人民政府给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_993539fdd7ec_8 : Rule :=
  ⟨"对", "保护和改善生态环境做出显著成绩的", true, true, "，由市、区人民政府给予", .listed⟩
theorem rule_993539fdd7ec_8 (e : Evidence) :
    review check_993539fdd7ec_8 e = .listed ↔ ready check_993539fdd7ec_8 e :=
  ready_iff check_993539fdd7ec_8 e
example : tests check_993539fdd7ec_8 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
