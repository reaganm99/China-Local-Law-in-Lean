import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第十条（节选）　市、县（区）人民政府和有关部门对在养老服务中做出突出贡献的单位和个人，按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_dfa819ccc36d_10 : Rule :=
  ⟨"市、县（区）人民政府和有关部门对", "在养老服务中做出突出贡献的", true, true, "，按照有关规定给予", .both⟩
theorem rule_dfa819ccc36d_10 (e : Evidence) :
    review check_dfa819ccc36d_10 e = .both ↔ ready check_dfa819ccc36d_10 e :=
  ready_iff check_dfa819ccc36d_10 e
example : tests check_dfa819ccc36d_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第九条（节选）　对在红色文化保护与传承工作中做出突出贡献的单位和个人，按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_8f262eb76525_9 : Rule :=
  ⟨"对", "在红色文化保护与传承工作中做出突出贡献的", true, true, "，按照有关规定给予", .both⟩
theorem rule_8f262eb76525_9 (e : Evidence) :
    review check_8f262eb76525_9 e = .both ↔ ready check_8f262eb76525_9 e :=
  ready_iff check_8f262eb76525_9 e
example : tests check_8f262eb76525_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第八条（节选）　对在蒙山保护工作中作出突出贡献的单位和个人，按照有关规定给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_211ac0401dbe_8 : Rule :=
  ⟨"对", "在蒙山保护工作中作出突出贡献的", true, true, "，按照有关规定给予", .both⟩
theorem rule_211ac0401dbe_8 (e : Evidence) :
    review check_211ac0401dbe_8 e = .both ↔ ready check_211ac0401dbe_8 e :=
  ready_iff check_211ac0401dbe_8 e
example : tests check_211ac0401dbe_8 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
