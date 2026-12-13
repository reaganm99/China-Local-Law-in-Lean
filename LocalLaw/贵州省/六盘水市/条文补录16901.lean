import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文节选
第二十九条（节选）　在管廊安全保护范围内，禁止从事以下行为：（一）擅自开启各类孔口盖板或者通过各类孔口盖板进入管廊；（二）覆盖、涂改、拆除、损坏管廊的安全警示标识；
按共同前提逐项核对前两项归属
-/
def check_370a73ff2613_29 : Rule :=
  ⟨"在管廊安全保护范围内，禁止从事以下行为", .member, "擅自开启各类孔口盖板或者通过各类孔口盖板进入管廊", "覆盖、涂改、拆除、损坏管廊的安全警示标识"⟩
theorem rule_370a73ff2613_29 (e : Evidence) (i : Position) :
    review check_370a73ff2613_29 e i = .listed ↔
    e.applies check_370a73ff2613_29 i (words check_370a73ff2613_29 i) = .yes ∧
    e.fact check_370a73ff2613_29 i (words check_370a73ff2613_29 i) = .yes :=
  positive_iff check_370a73ff2613_29 e i
example : tests check_370a73ff2613_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
