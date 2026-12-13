import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《许昌市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab0e30175bd9
原文节选
第三十一条（节选）　在供热设施安全保护范围内，任何单位和个人不得实施下列行为：（一）损坏或者擅自改装、拆除、迁移供热管网、井盖、阀门、仪表等公共供热设施；（二）损毁、覆盖、涂改、擅自拆除或者移动供热设施安全警示标志、安全保护界限标志；
按共同前提逐项核对前两项归属
-/
def check_c1de39ad20a4_31 : Rule :=
  ⟨"在供热设施安全保护范围内，任何单位和个人不得实施下列行为", .member, "损坏或者擅自改装、拆除、迁移供热管网、井盖、阀门、仪表等公共供热设施", "损毁、覆盖、涂改、擅自拆除或者移动供热设施安全警示标志、安全保护界限标志"⟩
theorem rule_c1de39ad20a4_31 (e : Evidence) (i : Position) :
    review check_c1de39ad20a4_31 e i = .listed ↔
    e.applies check_c1de39ad20a4_31 i (words check_c1de39ad20a4_31 i) = .yes ∧
    e.fact check_c1de39ad20a4_31 i (words check_c1de39ad20a4_31 i) = .yes :=
  positive_iff check_c1de39ad20a4_31 e i
example : tests check_c1de39ad20a4_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
