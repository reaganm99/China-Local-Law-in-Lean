import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《黔西南布依族苗族自治州古茶树资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282193a8635e
原文节选
第二十条（节选）　禁止下列行为：（一）不按批准的数量、时间、地点和方式移植或者采集野生古茶树；（二）砍伐、损毁、擅自移植野生古茶树；
列举前两项禁止核对
-/
def check_6ef9ae6f3ce0_20 : Rule :=
  ⟨"禁止下列行为", .ban, "不按批准的数量、时间、地点和方式移植或者采集野生古茶树", "砍伐、损毁、擅自移植野生古茶树"⟩
theorem rule_6ef9ae6f3ce0_20 (e : Evidence) (i : Position) :
    review check_6ef9ae6f3ce0_20 e i = .prohibited ↔
    e.applies check_6ef9ae6f3ce0_20 i (words check_6ef9ae6f3ce0_20 i) = .yes ∧
    e.fact check_6ef9ae6f3ce0_20 i (words check_6ef9ae6f3ce0_20 i) = .yes :=
  positive_iff check_6ef9ae6f3ce0_20 e i
example : tests check_6ef9ae6f3ce0_20 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
