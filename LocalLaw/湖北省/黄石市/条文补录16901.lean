import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文节选
第十一条（节选）　公民应当文明出行，自觉遵守下列规定：（一）行人不闯红灯，不跨越道路隔离设施；（二）驾驶车辆礼让行人，主动让行执行任务的警车、消防车、救护车、工程救险车等特种车辆；
按共同前提逐项核对前两项归属
-/
def check_c5c7a528b6c9_11 : Rule :=
  ⟨"公民应当文明出行，自觉遵守下列规定", .member, "行人不闯红灯，不跨越道路隔离设施", "驾驶车辆礼让行人，主动让行执行任务的警车、消防车、救护车、工程救险车等特种车辆"⟩
theorem rule_c5c7a528b6c9_11 (e : Evidence) (i : Position) :
    review check_c5c7a528b6c9_11 e i = .listed ↔
    e.applies check_c5c7a528b6c9_11 i (words check_c5c7a528b6c9_11 i) = .yes ∧
    e.fact check_c5c7a528b6c9_11 i (words check_c5c7a528b6c9_11 i) = .yes :=
  positive_iff check_c5c7a528b6c9_11 e i
example : tests check_c5c7a528b6c9_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
