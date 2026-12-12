import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《山南市农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc9a5ecec47fd
原文节选
第八条（节选）　各级人民政府、有关部门对在农牧区人居环境治理中作出显著成绩的单位和个人，按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_f82f8e034892_8 : Rule :=
  ⟨"各级人民政府、有关部门对", "在农牧区人居环境治理中作出显著成绩的", true, true, "，按照有关规定给予", .both⟩
theorem rule_f82f8e034892_8 (e : Evidence) :
    review check_f82f8e034892_8 e = .both ↔ ready check_f82f8e034892_8 e :=
  ready_iff check_f82f8e034892_8 e
example : tests check_f82f8e034892_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山南市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788402ec7041a
原文节选
第八条（节选）　对在城乡社区治理工作中做出突出贡献的单位和个人，按照国家有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_22bdd2e2cd33_8 : Rule :=
  ⟨"对", "在城乡社区治理工作中做出突出贡献的", true, true, "，按照国家有关规定给予", .both⟩
theorem rule_22bdd2e2cd33_8 (e : Evidence) :
    review check_22bdd2e2cd33_8 e = .both ↔ ready check_22bdd2e2cd33_8 e :=
  ready_iff check_22bdd2e2cd33_8 e
example : tests check_22bdd2e2cd33_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《山南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb
原文节选
第十条（节选）　市、县（区、市）人民政府及其有关主管部门对在饮用水水源地保护工作中作出突出贡献的单位和个人给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_aa2f5b14d9e3_10 : Rule :=
  ⟨"市、县（区、市）人民政府及其有关主管部门对", "在饮用水水源地保护工作中作出突出贡献的", true, true, "给予", .both⟩
theorem rule_aa2f5b14d9e3_10 (e : Evidence) :
    review check_aa2f5b14d9e3_10 e = .both ↔ ready check_aa2f5b14d9e3_10 e :=
  ready_iff check_aa2f5b14d9e3_10 e
example : tests check_aa2f5b14d9e3_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
