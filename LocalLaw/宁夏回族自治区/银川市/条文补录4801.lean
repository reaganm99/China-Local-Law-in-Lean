import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第七条（节选）　对在开发、利用、节约、保护、管理水资源等方面成绩显著的单位和个人，由市、县（市、区）人民政府按照规定予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_7a952116babf_7 : Rule :=
  ⟨"对", "在开发、利用、节约、保护、管理水资源等方面成绩显著的", true, true, "，由市、县（市、区）人民政府按照规定予以", .both⟩
theorem rule_7a952116babf_7 (e : Evidence) :
    review check_7a952116babf_7 e = .both ↔ ready check_7a952116babf_7 e :=
  ready_iff check_7a952116babf_7 e
example : tests check_7a952116babf_7 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
原文节选
第六条（节选）　对在贺兰山岩画保护工作中成绩突出的单位和个人，由县级以上人民政府或者文物行政部门给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_00cc04e32c86_6 : Rule :=
  ⟨"对", "在贺兰山岩画保护工作中成绩突出的", true, true, "，由县级以上人民政府或者文物行政部门给予", .listed⟩
theorem rule_00cc04e32c86_6 (e : Evidence) :
    review check_00cc04e32c86_6 e = .listed ↔ ready check_00cc04e32c86_6 e :=
  ready_iff check_00cc04e32c86_6 e
example : tests check_00cc04e32c86_6 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
