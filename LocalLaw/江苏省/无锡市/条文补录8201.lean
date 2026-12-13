import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第三十八条（节选）　抄表、检测、设施维护人员需要进入用户住所工作的，应当向用户出示有效工作证件，
条件与行为同案核对
-/
def check_6c0c2b241c1d_38 : Rule :=
  ⟨"抄表、检测、设施维护人员需要进入用户住所工作", .condition, .duty, "向用户出示有效工作证件"⟩
theorem rule_6c0c2b241c1d_38 (e : Evidence) :
    review check_6c0c2b241c1d_38 e = present check_6c0c2b241c1d_38.mode ↔ matched check_6c0c2b241c1d_38 e :=
  present_iff check_6c0c2b241c1d_38 e
example : tests check_6c0c2b241c1d_38 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第三十六条（节选）　公民、法人和其他组织认为下级发展规划与上级发展规划，以及发展规划、专项规划、区域规划、国土空间规划之间存在矛盾的，可以向发展改革部门或者其他有关部门提出意见，
条件与行为同案核对
-/
def check_f20523b276f8_36 : Rule :=
  ⟨"公民、法人和其他组织认为下级发展规划与上级发展规划，以及发展规划、专项规划、区域规划、国土空间规划之间存在矛盾", .condition, .option, "向发展改革部门或者其他有关部门提出意见"⟩
theorem rule_f20523b276f8_36 (e : Evidence) :
    review check_f20523b276f8_36 e = present check_f20523b276f8_36.mode ↔ matched check_f20523b276f8_36 e :=
  present_iff check_f20523b276f8_36 e
example : tests check_f20523b276f8_36 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
