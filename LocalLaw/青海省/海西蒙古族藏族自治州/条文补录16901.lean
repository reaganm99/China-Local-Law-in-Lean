import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第十九条（节选）　农牧区生活垃圾的清理实行责任人制度：（一）农牧民住所周围，居住者或者使用者为责任人；（二）行政村范围内的道路、河道、沟渠、地头、林地等公共区域，村民委员会为责任人；
按共同前提逐项核对前两项归属
-/
def check_03f029b654ac_19 : Rule :=
  ⟨"农牧区生活垃圾的清理实行责任人制度", .member, "农牧民住所周围，居住者或者使用者为责任人", "行政村范围内的道路、河道、沟渠、地头、林地等公共区域，村民委员会为责任人"⟩
theorem rule_03f029b654ac_19 (e : Evidence) (i : Position) :
    review check_03f029b654ac_19 e i = .listed ↔
    e.applies check_03f029b654ac_19 i (words check_03f029b654ac_19 i) = .yes ∧
    e.fact check_03f029b654ac_19 i (words check_03f029b654ac_19 i) = .yes :=
  positive_iff check_03f029b654ac_19 e i
example : tests check_03f029b654ac_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
