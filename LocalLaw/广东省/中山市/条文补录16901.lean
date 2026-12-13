import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《中山市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
原文节选
第十九条（节选）　下列道路范围内不应划设道路临时停车泊位：（一）城市主干道、快速路的车行道，交叉路口、铁道路口、急弯路、宽度不足四米的窄路、桥梁、陡坡、隧道以及距离上述地点五十米范围内的路段；（二）净宽小于四米的人行道；
按共同前提逐项核对前两项归属
-/
def check_f0c272dc9683_19 : Rule :=
  ⟨"下列道路范围内不应划设道路临时停车泊位", .member, "城市主干道、快速路的车行道，交叉路口、铁道路口、急弯路、宽度不足四米的窄路、桥梁、陡坡、隧道以及距离上述地点五十米范围内的路段", "净宽小于四米的人行道"⟩
theorem rule_f0c272dc9683_19 (e : Evidence) (i : Position) :
    review check_f0c272dc9683_19 e i = .listed ↔
    e.applies check_f0c272dc9683_19 i (words check_f0c272dc9683_19 i) = .yes ∧
    e.fact check_f0c272dc9683_19 i (words check_f0c272dc9683_19 i) = .yes :=
  positive_iff check_f0c272dc9683_19 e i
example : tests check_f0c272dc9683_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《中山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
原文节选
第十条（节选）　在弘扬社会正气方面，倡导遵守下列文明行为规范：（一）参与中山市慈善万人行等慈善公益活动；（二）参与公益志愿服务活动，参与应急救护、逃生避险等培训，尊重志愿者，珍惜志愿者的奉献成果，弘扬奉献、友爱、互助、进步的志愿精神；
按共同前提逐项核对前两项归属
-/
def check_26b1e29f03cf_10 : Rule :=
  ⟨"在弘扬社会正气方面，倡导遵守下列文明行为规范", .member, "参与中山市慈善万人行等慈善公益活动", "参与公益志愿服务活动，参与应急救护、逃生避险等培训，尊重志愿者，珍惜志愿者的奉献成果，弘扬奉献、友爱、互助、进步的志愿精神"⟩
theorem rule_26b1e29f03cf_10 (e : Evidence) (i : Position) :
    review check_26b1e29f03cf_10 e i = .listed ↔
    e.applies check_26b1e29f03cf_10 i (words check_26b1e29f03cf_10 i) = .yes ∧
    e.fact check_26b1e29f03cf_10 i (words check_26b1e29f03cf_10 i) = .yes :=
  positive_iff check_26b1e29f03cf_10 e i
example : tests check_26b1e29f03cf_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
