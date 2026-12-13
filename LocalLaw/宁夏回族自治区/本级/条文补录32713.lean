import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第三十七条（节选）　本条例下列用语的含义：（一）专名：是指地名中表示指称的地理实体专有属性的名称部分。（二）通名：是指地名中表示指称的地理实体通用属性（类别）的名称部分。
按共同前提逐项核对前两项归属
-/
def check_0397479e945d_37 : Rule :=
  ⟨"本条例下列用语的含义", .member, "专名：是指地名中表示指称的地理实体专有属性的名称部分", "通名：是指地名中表示指称的地理实体通用属性（类别）的名称部分"⟩
theorem rule_0397479e945d_37 (e : Evidence) (i : Position) :
    review check_0397479e945d_37 e i = .listed ↔
    e.applies check_0397479e945d_37 i (words check_0397479e945d_37 i) = .yes ∧
    e.fact check_0397479e945d_37 i (words check_0397479e945d_37 i) = .yes :=
  positive_iff check_0397479e945d_37 e i
example : tests check_0397479e945d_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
