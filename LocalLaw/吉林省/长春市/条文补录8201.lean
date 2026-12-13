import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第四十九条（节选）　在国家机关、事业单位工作的专业技术人员到基层一线工作的，可以不改变户籍、单位隶属关系，
条件与行为同案核对
-/
def check_fd0676113048_49 : Rule :=
  ⟨"在国家机关、事业单位工作的专业技术人员到基层一线工作", .condition, .option, "不改变户籍、单位隶属关系"⟩
theorem rule_fd0676113048_49 (e : Evidence) :
    review check_fd0676113048_49 e = present check_fd0676113048_49.mode ↔ matched check_fd0676113048_49 e :=
  present_iff check_fd0676113048_49 e
example : tests check_fd0676113048_49 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第六十三条（节选）　提出质询案的代表过半数对质询答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_ba56b5dabdff_63 : Rule :=
  ⟨"提出质询案的代表过半数对质询答复不满意", .condition, .option, "提出要求"⟩
theorem rule_ba56b5dabdff_63 (e : Evidence) :
    review check_ba56b5dabdff_63 e = present check_ba56b5dabdff_63.mode ↔ matched check_ba56b5dabdff_63 e :=
  present_iff check_ba56b5dabdff_63 e
example : tests check_ba56b5dabdff_63 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第二十五条（节选）　新建、改建、扩建城市道路时，城市地下管线设施产权单位需要敷设管线的，应当预先埋设，
条件与行为同案核对
-/
def check_232aed0c9b24_25 : Rule :=
  ⟨"新建、改建、扩建城市道路时，城市地下管线设施产权单位需要敷设管线", .condition, .duty, "预先埋设"⟩
theorem rule_232aed0c9b24_25 (e : Evidence) :
    review check_232aed0c9b24_25 e = present check_232aed0c9b24_25.mode ↔ matched check_232aed0c9b24_25 e :=
  present_iff check_232aed0c9b24_25 e
example : tests check_232aed0c9b24_25 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
