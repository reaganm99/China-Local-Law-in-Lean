import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《安顺市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019196a5c98d20a9
原文节选
第五条（节选）　县级以上人民政府对在海绵城市建设管理工作中有突出贡献的单位和个人，按照国家和省有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_71817b51683f_5 : Rule :=
  ⟨"县级以上人民政府对", "在海绵城市建设管理工作中有突出贡献的", true, true, "，按照国家和省有关规定给予", .both⟩
theorem rule_71817b51683f_5 (e : Evidence) :
    review check_71817b51683f_5 e = .both ↔ ready check_71817b51683f_5 e :=
  ready_iff check_71817b51683f_5 e
example : tests check_71817b51683f_5 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
