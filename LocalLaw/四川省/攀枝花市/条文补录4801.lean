import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《攀枝花市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ccd96b9a
原文节选
第七条（节选）　对城市绿化工作做出显著成绩的单位和个人，由人民政府给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_7d6264079e64_7 : Rule :=
  ⟨"对", "城市绿化工作做出显著成绩的", true, true, "，由人民政府给予", .both⟩
theorem rule_7d6264079e64_7 (e : Evidence) :
    review check_7d6264079e64_7 e = .both ↔ ready check_7d6264079e64_7 e :=
  ready_iff check_7d6264079e64_7 e
example : tests check_7d6264079e64_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《攀枝花市观音岩引水工程管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895
原文节选
第十条（节选）　对保护观音岩引水工程取得显著成绩的单位和个人，按照国家和省有关规定给予表彰奖励。
表彰奖励适用对象核对
-/
def check_db7acd05272a_10 : Rule :=
  ⟨"对", "保护观音岩引水工程取得显著成绩的", true, true, "，按照国家和省有关规定给予", .combined⟩
theorem rule_db7acd05272a_10 (e : Evidence) :
    review check_db7acd05272a_10 e = .combined ↔ ready check_db7acd05272a_10 e :=
  ready_iff check_db7acd05272a_10 e
example : tests check_db7acd05272a_10 =
    [.combined, .combined, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
