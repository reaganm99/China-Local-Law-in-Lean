import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《江门市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4fcfb4353ae7
原文节选
第二十七条（节选）　弘扬社会正气，鼓励下列文明行为：（一）积极参与法治宣传、文化教育、生态环保、社会治理等志愿服务活动。（二）采取合法、适当的方式，在力所能及的范围内实施见义勇为。
按引导语核对前两项的归属
-/
def check_a3288ac936e8_27 : Rule :=
  ⟨"弘扬社会正气，鼓励下列文明行为", .member, "积极参与法治宣传、文化教育、生态环保、社会治理等志愿服务活动", "采取合法、适当的方式，在力所能及的范围内实施见义勇为"⟩
theorem rule_a3288ac936e8_27 (e : Evidence) (i : Position) :
    review check_a3288ac936e8_27 e i = .listed ↔
    e.applies check_a3288ac936e8_27 i (words check_a3288ac936e8_27 i) = .yes ∧
    e.fact check_a3288ac936e8_27 i (words check_a3288ac936e8_27 i) = .yes :=
  positive_iff check_a3288ac936e8_27 e i
example : tests check_a3288ac936e8_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
