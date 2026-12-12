import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《巴彦淖尔市河套灌区水利工程保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187c05ff71c1ed9
原文节选
第五条（节选）　旗县级以上人民政府对灌区水利工程建设、管理和保护工作中做出显著成绩的单位和个人，给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_846b11b91c01_5 : Rule :=
  ⟨"旗县级以上人民政府对", "灌区水利工程建设、管理和保护工作中做出显著成绩的", true, true, "，给予", .both⟩
theorem rule_846b11b91c01_5 (e : Evidence) :
    review check_846b11b91c01_5 e = .both ↔ ready check_846b11b91c01_5 e :=
  ready_iff check_846b11b91c01_5 e
example : tests check_846b11b91c01_5 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第六条（节选）　市、旗县区人民政府应当对在饮用水水源保护工作方面做出显著成绩的单位、个人给予表彰奖励。
表彰奖励适用对象核对
-/
def check_53f7e8d3f7b3_6 : Rule :=
  ⟨"市、旗县区人民政府应当对", "在饮用水水源保护工作方面做出显著成绩的", true, true, "给予", .combined⟩
theorem rule_53f7e8d3f7b3_6 (e : Evidence) :
    review check_53f7e8d3f7b3_6 e = .combined ↔ ready check_53f7e8d3f7b3_6 e :=
  ready_iff check_53f7e8d3f7b3_6 e
example : tests check_53f7e8d3f7b3_6 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
