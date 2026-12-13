import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第三十七条（节选）　禁止下列影响城市公共交通运营秩序的行为：（一）在城市公共交通站场及其出（入）口、站台前后三十米以内擅自停放公共汽车以外的其他车辆、堆放杂物、摆摊设点等；（二）非法拦截或者强行上下车、扒乘公共汽车；
按共同前提逐项核对前两项归属
-/
def check_828faf43a59b_37 : Rule :=
  ⟨"禁止下列影响城市公共交通运营秩序的行为", .member, "在城市公共交通站场及其出（入）口、站台前后三十米以内擅自停放公共汽车以外的其他车辆、堆放杂物、摆摊设点等", "非法拦截或者强行上下车、扒乘公共汽车"⟩
theorem rule_828faf43a59b_37 (e : Evidence) (i : Position) :
    review check_828faf43a59b_37 e i = .listed ↔
    e.applies check_828faf43a59b_37 i (words check_828faf43a59b_37 i) = .yes ∧
    e.fact check_828faf43a59b_37 i (words check_828faf43a59b_37 i) = .yes :=
  positive_iff check_828faf43a59b_37 e i
example : tests check_828faf43a59b_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
