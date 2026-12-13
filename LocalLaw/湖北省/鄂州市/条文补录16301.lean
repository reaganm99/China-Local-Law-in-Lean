import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第八条（节选）　公民应当遵守公共环境文明行为规范：（一）不随地吐痰、便溺，不乱扔果皮、纸屑、塑料瓶、塑料袋、一次性餐（饮）具等废弃物；（二）衣着得体，不袒露身体；
按引导语核对前两项的归属
-/
def check_abfb1bdaf2ed_8 : Rule :=
  ⟨"公民应当遵守公共环境文明行为规范", .member, "不随地吐痰、便溺，不乱扔果皮、纸屑、塑料瓶、塑料袋、一次性餐（饮）具等废弃物", "衣着得体，不袒露身体"⟩
theorem rule_abfb1bdaf2ed_8 (e : Evidence) (i : Position) :
    review check_abfb1bdaf2ed_8 e i = .listed ↔
    e.applies check_abfb1bdaf2ed_8 i (words check_abfb1bdaf2ed_8 i) = .yes ∧
    e.fact check_abfb1bdaf2ed_8 i (words check_abfb1bdaf2ed_8 i) = .yes :=
  positive_iff check_abfb1bdaf2ed_8 e i
example : tests check_abfb1bdaf2ed_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
