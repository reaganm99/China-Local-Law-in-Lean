import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《百色市旧石器时代遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8ab2c4017a8e4fb0180419
原文节选
第三条（节选）　主要包括：（一）已核定公布为各级文物保护单位的旧石器时代遗址；（二）已登记公布但尚未核定为文物保护单位的旧石器时代遗址；
列举前两项归类核对
-/
def check_751e73347d25_3 : Rule :=
  ⟨"主要包括", .member, "已核定公布为各级文物保护单位的旧石器时代遗址", "已登记公布但尚未核定为文物保护单位的旧石器时代遗址"⟩
theorem rule_751e73347d25_3 (e : Evidence) (i : Position) :
    review check_751e73347d25_3 e i = .listed ↔
    e.applies check_751e73347d25_3 i (words check_751e73347d25_3 i) = .yes ∧
    e.fact check_751e73347d25_3 i (words check_751e73347d25_3 i) = .yes :=
  positive_iff check_751e73347d25_3 e i
example : tests check_751e73347d25_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
