import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《周口市淮阳龙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f745b7747b7
原文节选
第九条（节选）　市、淮阳区人民政府及有关部门对在淮阳龙湖保护工作中有显著成绩的单位和个人，依法给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_9205a9b4e796_9 : Rule :=
  ⟨"市、淮阳区人民政府及有关部门对", "在淮阳龙湖保护工作中有显著成绩的", true, true, "，依法给予", .both⟩
theorem rule_9205a9b4e796_9 (e : Evidence) :
    review check_9205a9b4e796_9 e = .both ↔ ready check_9205a9b4e796_9 e :=
  ready_iff check_9205a9b4e796_9 e
example : tests check_9205a9b4e796_9 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
