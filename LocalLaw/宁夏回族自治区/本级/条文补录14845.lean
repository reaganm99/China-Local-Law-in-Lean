import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第十四条（节选）　没有国家标准或者行业标准的，应当执行地方标准。
条件与行为同案核对
-/
def check_7e82613b92be_14 : Rule :=
  ⟨"没有国家标准或者行业标准", .condition, .duty, "执行地方标准"⟩
theorem rule_7e82613b92be_14 (e : Evidence) :
    review check_7e82613b92be_14 e = present check_7e82613b92be_14.mode ↔ matched check_7e82613b92be_14 e :=
  present_iff check_7e82613b92be_14 e
example : tests check_7e82613b92be_14 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《宁夏回族自治区长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6dac2491991
原文节选
第二十三条（节选）　长城点段已经损毁的，应当实施遗址保护，
条件与行为同案核对
-/
def check_0653c7d0b8f3_23 : Rule :=
  ⟨"长城点段已经损毁", .condition, .duty, "实施遗址保护"⟩
theorem rule_0653c7d0b8f3_23 (e : Evidence) :
    review check_0653c7d0b8f3_23 e = present check_0653c7d0b8f3_23.mode ↔ matched check_0653c7d0b8f3_23 e :=
  present_iff check_0653c7d0b8f3_23 e
example : tests check_0653c7d0b8f3_23 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
