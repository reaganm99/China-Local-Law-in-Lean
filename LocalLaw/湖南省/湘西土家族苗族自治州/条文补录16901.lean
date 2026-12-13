import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第十一条（节选）　禁止下列影响公共卫生的不文明行为：（一）随地吐痰，乱吐口香糖、瓜子壳等食物残渣，乱扔烟头、口罩、快递外包装等垃圾杂物，乱倒生产、生活污水、废水；（二）违反规定饲养狗、猫等动物，不及时清除犬只粪便，携犬出户不采取犬绳牵引；
按共同前提逐项核对前两项归属
-/
def check_41ac4967feaa_11 : Rule :=
  ⟨"禁止下列影响公共卫生的不文明行为", .member, "随地吐痰，乱吐口香糖、瓜子壳等食物残渣，乱扔烟头、口罩、快递外包装等垃圾杂物，乱倒生产、生活污水、废水", "违反规定饲养狗、猫等动物，不及时清除犬只粪便，携犬出户不采取犬绳牵引"⟩
theorem rule_41ac4967feaa_11 (e : Evidence) (i : Position) :
    review check_41ac4967feaa_11 e i = .listed ↔
    e.applies check_41ac4967feaa_11 i (words check_41ac4967feaa_11 i) = .yes ∧
    e.fact check_41ac4967feaa_11 i (words check_41ac4967feaa_11 i) = .yes :=
  positive_iff check_41ac4967feaa_11 e i
example : tests check_41ac4967feaa_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
