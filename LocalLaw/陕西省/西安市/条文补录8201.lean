import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第三十一条（节选）　举办单位使用会展活动名称和标志时，不得实施混淆行为，
参照事件与行动次序核对
-/
def check_e3e6db7db8c6_31 : Rule :=
  ⟨"举办单位使用会展活动名称和标志", .during, .ban, "实施混淆行为"⟩
theorem rule_e3e6db7db8c6_31 (e : Evidence) :
    review check_e3e6db7db8c6_31 e = present check_e3e6db7db8c6_31.mode ↔ matched check_e3e6db7db8c6_31 e :=
  present_iff check_e3e6db7db8c6_31 e
example : tests check_e3e6db7db8c6_31 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .clear, .pending, .pending, .pending,
     .wrongOccasion, .prohibited, .wrongOccasion] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第十六条（节选）　综合管廊建设需要利用城市绿地地下空间的，应当符合有关规范，
条件与行为同案核对
-/
def check_917b78c19c03_16 : Rule :=
  ⟨"综合管廊建设需要利用城市绿地地下空间", .condition, .duty, "符合有关规范"⟩
theorem rule_917b78c19c03_16 (e : Evidence) :
    review check_917b78c19c03_16 e = present check_917b78c19c03_16.mode ↔ matched check_917b78c19c03_16 e :=
  present_iff check_917b78c19c03_16 e
example : tests check_917b78c19c03_16 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
