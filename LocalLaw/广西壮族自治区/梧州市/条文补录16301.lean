import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第二十八条（节选）　绿地管理养护责任人应当按照城市绿化养护规范，对管辖范围内的绿地进行管理和养护，履行以下管理养护责任：（一）合理充分利用绿化空间，提高绿化品质和绿化覆盖率；（二）适时补植更新死亡缺株的绿化植物；
按引导语核对前两项的归属
-/
def check_2f3a3e84ee96_28 : Rule :=
  ⟨"绿地管理养护责任人应当按照城市绿化养护规范，对管辖范围内的绿地进行管理和养护，履行以下管理养护责任", .member, "合理充分利用绿化空间，提高绿化品质和绿化覆盖率", "适时补植更新死亡缺株的绿化植物"⟩
theorem rule_2f3a3e84ee96_28 (e : Evidence) (i : Position) :
    review check_2f3a3e84ee96_28 e i = .listed ↔
    e.applies check_2f3a3e84ee96_28 i (words check_2f3a3e84ee96_28 i) = .yes ∧
    e.fact check_2f3a3e84ee96_28 i (words check_2f3a3e84ee96_28 i) = .yes :=
  positive_iff check_2f3a3e84ee96_28 e i
example : tests check_2f3a3e84ee96_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
