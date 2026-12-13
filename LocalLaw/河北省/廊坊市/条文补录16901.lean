import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第五十二条（节选）　违反本条例规定，急救中心、急救网络医院、急救站（点）及其工作人员有下列行为之一的，对负有责任的主管人员和直接责任人员依法给予处分：（一）未及时受理呼救信息、发出调度指令的；（二）不服从指挥调度、未按标准迅速出车，或者拒绝、推诿救治急、危、重患者的；
按共同前提逐项核对前两项归属
-/
def check_47fff0524dc5_52 : Rule :=
  ⟨"违反本条例规定，急救中心、急救网络医院、急救站（点）及其工作人员有下列行为之一的，对负有责任的主管人员和直接责任人员依法给予处分", .member, "未及时受理呼救信息、发出调度指令的", "不服从指挥调度、未按标准迅速出车，或者拒绝、推诿救治急、危、重患者的"⟩
theorem rule_47fff0524dc5_52 (e : Evidence) (i : Position) :
    review check_47fff0524dc5_52 e i = .listed ↔
    e.applies check_47fff0524dc5_52 i (words check_47fff0524dc5_52 i) = .yes ∧
    e.fact check_47fff0524dc5_52 i (words check_47fff0524dc5_52 i) = .yes :=
  positive_iff check_47fff0524dc5_52 e i
example : tests check_47fff0524dc5_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
