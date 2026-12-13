import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《呼和浩特市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
原文节选
第三十一条（节选）　提质询案的常务委员会组成人员的过半数对受质询机关的答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_225dcff0277c_31 : Rule :=
  ⟨"提质询案的常务委员会组成人员的过半数对受质询机关的答复不满意", .condition, .option, "提出要求"⟩
theorem rule_225dcff0277c_31 (e : Evidence) :
    review check_225dcff0277c_31 e = present check_225dcff0277c_31.mode ↔ matched check_225dcff0277c_31 e :=
  present_iff check_225dcff0277c_31 e
example : tests check_225dcff0277c_31 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《呼和浩特市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b48d5a825687d
原文节选
第二十四条（节选）　路政管理人员执行公务时，必须忠于职守，
参照事件与行动次序核对
-/
def check_36fb88c595ba_24 : Rule :=
  ⟨"路政管理人员执行公务", .during, .duty, "忠于职守"⟩
theorem rule_36fb88c595ba_24 (e : Evidence) :
    review check_36fb88c595ba_24 e = present check_36fb88c595ba_24.mode ↔ matched check_36fb88c595ba_24 e :=
  present_iff check_36fb88c595ba_24 e
example : tests check_36fb88c595ba_24 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第二十三条（节选）　处分抵押房地产时，可以依法将土地上新增的房屋与抵押的房地产一同处分，
参照事件与行动次序核对
-/
def check_fc7e751185bc_23 : Rule :=
  ⟨"处分抵押房地产", .during, .option, "依法将土地上新增的房屋与抵押的房地产一同处分"⟩
theorem rule_fc7e751185bc_23 (e : Evidence) :
    review check_fc7e751185bc_23 e = present check_fc7e751185bc_23.mode ↔ matched check_fc7e751185bc_23 e :=
  present_iff check_fc7e751185bc_23 e
example : tests check_fc7e751185bc_23 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .pending, .pending,
     .wrongOccasion, .exercised, .wrongOccasion] := by rfl

end LocalLaw.Supplement
