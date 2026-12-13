import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文节选
第二十七条（节选）　属于人民法院受理范围的，可以向人民法院提起诉讼。
条件与行为同案核对
-/
def check_74559b725473_27 : Rule :=
  ⟨"属于人民法院受理范围", .condition, .option, "向人民法院提起诉讼"⟩
theorem rule_74559b725473_27 (e : Evidence) :
    review check_74559b725473_27 e = present check_74559b725473_27.mode ↔ matched check_74559b725473_27 e :=
  present_iff check_74559b725473_27 e
example : tests check_74559b725473_27 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
