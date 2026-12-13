import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第三十八条（节选）　对加装电梯和利用小区内空地、荒地、绿地及拆违腾空土地等建设各类公共服务、基础设施的，可以不增收土地价款。
条件与行为同案核对
-/
def check_37a0abc9ece6_38 : Rule :=
  ⟨"对加装电梯和利用小区内空地、荒地、绿地及拆违腾空土地等建设各类公共服务、基础设施", .condition, .option, "不增收土地价款"⟩
theorem rule_37a0abc9ece6_38 (e : Evidence) :
    review check_37a0abc9ece6_38 e = present check_37a0abc9ece6_38.mode ↔ matched check_37a0abc9ece6_38 e :=
  present_iff check_37a0abc9ece6_38 e
example : tests check_37a0abc9ece6_38 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《保定市快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315daaee1298a
原文节选
第十九条（节选）　经营快递业务的企业在快递业务量高峰时段临时聘用人员的，应当与其订立非全日制用工劳动合同，
条件与行为同案核对
-/
def check_21a3c99fbc5d_19 : Rule :=
  ⟨"经营快递业务的企业在快递业务量高峰时段临时聘用人员", .condition, .duty, "与其订立非全日制用工劳动合同"⟩
theorem rule_21a3c99fbc5d_19 (e : Evidence) :
    review check_21a3c99fbc5d_19 e = present check_21a3c99fbc5d_19.mode ↔ matched check_21a3c99fbc5d_19 e :=
  present_iff check_21a3c99fbc5d_19 e
example : tests check_21a3c99fbc5d_19 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
