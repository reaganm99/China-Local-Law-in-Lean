import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第十八条（节选）　堆场、露天仓库、港口、收纳场等堆放易产生扬尘污染物料的场所，以及预拌混凝土和预拌砂浆生产场所，应当符合下列扬尘污染防治要求：（一）地面进行硬化处理；（二）设置不低于堆放物高度的严密围挡或者其他封闭仓储设施，配备喷淋或者其他抑尘设备；
按共同前提逐项核对前两项归属
-/
def check_b054d8ec9ad5_18 : Rule :=
  ⟨"堆场、露天仓库、港口、收纳场等堆放易产生扬尘污染物料的场所，以及预拌混凝土和预拌砂浆生产场所，应当符合下列扬尘污染防治要求", .member, "地面进行硬化处理", "设置不低于堆放物高度的严密围挡或者其他封闭仓储设施，配备喷淋或者其他抑尘设备"⟩
theorem rule_b054d8ec9ad5_18 (e : Evidence) (i : Position) :
    review check_b054d8ec9ad5_18 e i = .listed ↔
    e.applies check_b054d8ec9ad5_18 i (words check_b054d8ec9ad5_18 i) = .yes ∧
    e.fact check_b054d8ec9ad5_18 i (words check_b054d8ec9ad5_18 i) = .yes :=
  positive_iff check_b054d8ec9ad5_18 e i
example : tests check_b054d8ec9ad5_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
