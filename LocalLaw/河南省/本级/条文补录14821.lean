import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第十八条（节选）　关心爱护未成年人，发现未成年人存在被孤立、排挤等情形的，应当及时干预，
条件与行为同案核对
-/
def check_fdb00678f43a_18 : Rule :=
  ⟨"关心爱护未成年人，发现未成年人存在被孤立、排挤等情形", .condition, .duty, "及时干预"⟩
theorem rule_fdb00678f43a_18 (e : Evidence) :
    review check_fdb00678f43a_18 e = present check_fdb00678f43a_18.mode ↔ matched check_fdb00678f43a_18 e :=
  present_iff check_fdb00678f43a_18 e
example : tests check_fdb00678f43a_18 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
