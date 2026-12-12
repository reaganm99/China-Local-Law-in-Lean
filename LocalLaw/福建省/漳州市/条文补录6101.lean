import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第十二条（节选）　漳州古城保护对象包括：（一）古城传统街巷格局、整体风貌，以及与其相互依存的自然景观和生态环境；（二）各级文物保护单位，以及已登记但尚未核定公布为文物保护单位的不可移动文物；
列举前两项归类核对
-/
def check_ee2e672cd247_12 : Rule :=
  ⟨"漳州古城保护对象包括", .member, "古城传统街巷格局、整体风貌，以及与其相互依存的自然景观和生态环境", "各级文物保护单位，以及已登记但尚未核定公布为文物保护单位的不可移动文物"⟩
theorem rule_ee2e672cd247_12 (e : Evidence) (i : Position) :
    review check_ee2e672cd247_12 e i = .listed ↔
    e.applies check_ee2e672cd247_12 i (words check_ee2e672cd247_12 i) = .yes ∧
    e.fact check_ee2e672cd247_12 i (words check_ee2e672cd247_12 i) = .yes :=
  positive_iff check_ee2e672cd247_12 e i
example : tests check_ee2e672cd247_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《漳州市市区内河管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22
原文节选
第六条（节选）　主要职责是：（一）组织编制市区内河专项规划；（二）划分市区内河管理责任区段，明确管理要求；
列举前两项归类核对
-/
def check_f69eb893d04a_6 : Rule :=
  ⟨"主要职责是", .member, "组织编制市区内河专项规划", "划分市区内河管理责任区段，明确管理要求"⟩
theorem rule_f69eb893d04a_6 (e : Evidence) (i : Position) :
    review check_f69eb893d04a_6 e i = .listed ↔
    e.applies check_f69eb893d04a_6 i (words check_f69eb893d04a_6 i) = .yes ∧
    e.fact check_f69eb893d04a_6 i (words check_f69eb893d04a_6 i) = .yes :=
  positive_iff check_f69eb893d04a_6 e i
example : tests check_f69eb893d04a_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
