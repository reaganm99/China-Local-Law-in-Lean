import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《淄博市油区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669
原文节选
第十七条（节选）　油区管理部门行政执法人员依法执行公务时，应当出示行政执法证件，
参照事件与行动次序核对
-/
def check_cf3ea7570375_17 : Rule :=
  ⟨"油区管理部门行政执法人员依法执行公务", .during, .duty, "出示行政执法证件"⟩
theorem rule_cf3ea7570375_17 (e : Evidence) :
    review check_cf3ea7570375_17 e = present check_cf3ea7570375_17.mode ↔ matched check_cf3ea7570375_17 e :=
  present_iff check_cf3ea7570375_17 e
example : tests check_cf3ea7570375_17 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement
