import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第二十六条（节选）　生产经营单位的从业人员上岗前，应当进行本岗位安全生产检查，
参照事件与行动次序核对
-/
def check_4a0c77326696_26 : Rule :=
  ⟨"生产经营单位的从业人员上岗", .before, .duty, "进行本岗位安全生产检查"⟩
theorem rule_4a0c77326696_26 (e : Evidence) :
    review check_4a0c77326696_26 e = present check_4a0c77326696_26.mode ↔ matched check_4a0c77326696_26 e :=
  present_iff check_4a0c77326696_26 e
example : tests check_4a0c77326696_26 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .fulfilled, .wrongOccasion, .wrongOccasion] := by rfl

end LocalLaw.Supplement
