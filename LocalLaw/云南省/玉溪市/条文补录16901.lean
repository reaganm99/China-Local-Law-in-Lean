import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第十四条（节选）　文明出行，遵守下列行为规范：（一）行人通过路口或者横过道路，走人行横道或者过街设施，不闯红灯，不乱穿马路，不跨越隔离设施；（二）驾驶机动车规范使用灯光和喇叭，不强行超车，不随意变道，不超速超载，行经人行横道时礼让、避让行人，减速通过积水、泥泞和易产生扬尘路段；
按共同前提逐项核对前两项归属
-/
def check_ebc49b155cab_14 : Rule :=
  ⟨"文明出行，遵守下列行为规范", .member, "行人通过路口或者横过道路，走人行横道或者过街设施，不闯红灯，不乱穿马路，不跨越隔离设施", "驾驶机动车规范使用灯光和喇叭，不强行超车，不随意变道，不超速超载，行经人行横道时礼让、避让行人，减速通过积水、泥泞和易产生扬尘路段"⟩
theorem rule_ebc49b155cab_14 (e : Evidence) (i : Position) :
    review check_ebc49b155cab_14 e i = .listed ↔
    e.applies check_ebc49b155cab_14 i (words check_ebc49b155cab_14 i) = .yes ∧
    e.fact check_ebc49b155cab_14 i (words check_ebc49b155cab_14 i) = .yes :=
  positive_iff check_ebc49b155cab_14 e i
example : tests check_ebc49b155cab_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
