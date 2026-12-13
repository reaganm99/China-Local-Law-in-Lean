import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文节选
第二十条（节选）　农村公路监督检查人员依法在农村公路、公路用地、建筑控制区、货物装载源头单位、车辆停放场所、车辆所属单位等监督检查时，应当佩戴标志，
参照事件与行动次序核对
-/
def check_80198ae73d36_20 : Rule :=
  ⟨"农村公路监督检查人员依法在农村公路、公路用地、建筑控制区、货物装载源头单位、车辆停放场所、车辆所属单位等监督检查", .during, .duty, "佩戴标志"⟩
theorem rule_80198ae73d36_20 (e : Evidence) :
    review check_80198ae73d36_20 e = present check_80198ae73d36_20.mode ↔ matched check_80198ae73d36_20 e :=
  present_iff check_80198ae73d36_20 e
example : tests check_80198ae73d36_20 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement
