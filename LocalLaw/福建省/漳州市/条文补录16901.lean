import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文节选
第八条（节选）　本市实行建筑垃圾投放管理责任人制度：（一）建设工程施工产生的建筑垃圾，施工单位为责任人；（二）拆除工程施工产生的建筑垃圾，施工单位为责任人；
按共同前提逐项核对前两项归属
-/
def check_06ea1a0f2454_8 : Rule :=
  ⟨"本市实行建筑垃圾投放管理责任人制度", .member, "建设工程施工产生的建筑垃圾，施工单位为责任人", "拆除工程施工产生的建筑垃圾，施工单位为责任人"⟩
theorem rule_06ea1a0f2454_8 (e : Evidence) (i : Position) :
    review check_06ea1a0f2454_8 e i = .listed ↔
    e.applies check_06ea1a0f2454_8 i (words check_06ea1a0f2454_8 i) = .yes ∧
    e.fact check_06ea1a0f2454_8 i (words check_06ea1a0f2454_8 i) = .yes :=
  positive_iff check_06ea1a0f2454_8 e i
example : tests check_06ea1a0f2454_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
