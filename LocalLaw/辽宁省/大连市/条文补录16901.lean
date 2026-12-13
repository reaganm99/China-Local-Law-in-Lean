import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第五十七条（节选）　重点排污单位、危险化学品单位以及其他可能发生环境污染事件的单位，应当按照下列规定进行环境风险防范：（一）进行环境风险评估，编制突发环境事件应急预案，报所在地的生态环境主管部门备案，并定期组织演练；（二）配备必要的应急设施、设备、物资，并保证其完好有效；
按共同前提逐项核对前两项归属
-/
def check_320925f3caed_57 : Rule :=
  ⟨"重点排污单位、危险化学品单位以及其他可能发生环境污染事件的单位，应当按照下列规定进行环境风险防范", .member, "进行环境风险评估，编制突发环境事件应急预案，报所在地的生态环境主管部门备案，并定期组织演练", "配备必要的应急设施、设备、物资，并保证其完好有效"⟩
theorem rule_320925f3caed_57 (e : Evidence) (i : Position) :
    review check_320925f3caed_57 e i = .listed ↔
    e.applies check_320925f3caed_57 i (words check_320925f3caed_57 i) = .yes ∧
    e.fact check_320925f3caed_57 i (words check_320925f3caed_57 i) = .yes :=
  positive_iff check_320925f3caed_57 e i
example : tests check_320925f3caed_57 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
