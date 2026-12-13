import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《昭通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878e0df93a4691
原文节选
第十二条（节选）　文明出行，遵守下列行为规范：（一）文明过街，不闯红灯，不乱穿马路，不跨越隔离设施，不在人行道上骑自行车、电动车等；（二）驾驶车辆行经人行横道礼让行人，主动让行执行紧急任务的警车、消防车、救护车、工程救险车，低速通过积水、泥泞、易产生扬尘路段，非紧急情况不占用应急通道；
按共同前提逐项核对前两项归属
-/
def check_dadf61f4a22f_12 : Rule :=
  ⟨"文明出行，遵守下列行为规范", .member, "文明过街，不闯红灯，不乱穿马路，不跨越隔离设施，不在人行道上骑自行车、电动车等", "驾驶车辆行经人行横道礼让行人，主动让行执行紧急任务的警车、消防车、救护车、工程救险车，低速通过积水、泥泞、易产生扬尘路段，非紧急情况不占用应急通道"⟩
theorem rule_dadf61f4a22f_12 (e : Evidence) (i : Position) :
    review check_dadf61f4a22f_12 e i = .listed ↔
    e.applies check_dadf61f4a22f_12 i (words check_dadf61f4a22f_12 i) = .yes ∧
    e.fact check_dadf61f4a22f_12 i (words check_dadf61f4a22f_12 i) = .yes :=
  positive_iff check_dadf61f4a22f_12 e i
example : tests check_dadf61f4a22f_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
