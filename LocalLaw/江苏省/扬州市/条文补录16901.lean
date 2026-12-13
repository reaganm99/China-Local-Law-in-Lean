import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第三十六条（节选）　电梯使用单位应当按照下列要求组织实施电梯应急救援工作：（一）实行二十四小时值班制度，确保电梯使用期间值班人员在岗、救援服务联系正常、应急救援通道安全畅通；（二）收到电梯困人报告后，立即通知电梯维护保养单位实施救援，并采取措施安抚被困人员。
按共同前提逐项核对前两项归属
-/
def check_a3a0b2eb69ac_36 : Rule :=
  ⟨"电梯使用单位应当按照下列要求组织实施电梯应急救援工作", .member, "实行二十四小时值班制度，确保电梯使用期间值班人员在岗、救援服务联系正常、应急救援通道安全畅通", "收到电梯困人报告后，立即通知电梯维护保养单位实施救援，并采取措施安抚被困人员"⟩
theorem rule_a3a0b2eb69ac_36 (e : Evidence) (i : Position) :
    review check_a3a0b2eb69ac_36 e i = .listed ↔
    e.applies check_a3a0b2eb69ac_36 i (words check_a3a0b2eb69ac_36 i) = .yes ∧
    e.fact check_a3a0b2eb69ac_36 i (words check_a3a0b2eb69ac_36 i) = .yes :=
  positive_iff check_a3a0b2eb69ac_36 e i
example : tests check_a3a0b2eb69ac_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
