import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《池州市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf
原文节选
第十九条（节选）　没有设立农村集体经济组织的，应当向所在的村民小组或者村民委员会提出申请，
条件与行为同案核对
-/
def check_ae117bee136b_19 : Rule :=
  ⟨"没有设立农村集体经济组织", .condition, .duty, "向所在的村民小组或者村民委员会提出申请"⟩
theorem rule_ae117bee136b_19 (e : Evidence) :
    review check_ae117bee136b_19 e = present check_ae117bee136b_19.mode ↔ matched check_ae117bee136b_19 e :=
  present_iff check_ae117bee136b_19 e
example : tests check_ae117bee136b_19 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
