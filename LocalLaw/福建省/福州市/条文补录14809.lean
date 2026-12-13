import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《福州市私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce
原文节选
第十八条（节选）　私营企业与担任工会主席、副主席的职工提前解除劳动合同或者确需变动其工作岗位的，应当事先以书面形式征求上一级工会的意见，
条件与行为同案核对
-/
def check_5fb2c26f7de6_18 : Rule :=
  ⟨"私营企业与担任工会主席、副主席的职工提前解除劳动合同或者确需变动其工作岗位", .condition, .duty, "事先以书面形式征求上一级工会的意见"⟩
theorem rule_5fb2c26f7de6_18 (e : Evidence) :
    review check_5fb2c26f7de6_18 e = present check_5fb2c26f7de6_18.mode ↔ matched check_5fb2c26f7de6_18 e :=
  present_iff check_5fb2c26f7de6_18 e
example : tests check_5fb2c26f7de6_18 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
