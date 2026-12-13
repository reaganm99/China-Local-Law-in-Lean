import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第十一条（节选）　公民应当遵守公共交通和文明驾驶行为规范:（一）乘坐公共交通工具应当先下后上，主动为老、弱、病、残、孕、幼和携带婴幼儿的乘客让座；（二）驾驶机动车应当按照道路通行规定使用灯光、喇叭，通过积水路段时减速慢行，不强行变道加塞；
按引导语核对前两项的归属
-/
def check_f27d0c44ca15_11 : Rule :=
  ⟨"公民应当遵守公共交通和文明驾驶行为规范", .member, "乘坐公共交通工具应当先下后上，主动为老、弱、病、残、孕、幼和携带婴幼儿的乘客让座", "驾驶机动车应当按照道路通行规定使用灯光、喇叭，通过积水路段时减速慢行，不强行变道加塞"⟩
theorem rule_f27d0c44ca15_11 (e : Evidence) (i : Position) :
    review check_f27d0c44ca15_11 e i = .listed ↔
    e.applies check_f27d0c44ca15_11 i (words check_f27d0c44ca15_11 i) = .yes ∧
    e.fact check_f27d0c44ca15_11 i (words check_f27d0c44ca15_11 i) = .yes :=
  positive_iff check_f27d0c44ca15_11 e i
example : tests check_f27d0c44ca15_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第十二条（节选）　公民应当遵守生态文明行为规范：（一）自觉保护海洋、湿地、森林等生态系统和山海相拥的独特自然风貌；（二）自觉保护珍贵、濒危的野生动植物，不食用法律法规禁止食用的野生动物及其制品；
按引导语核对前两项的归属
-/
def check_f27d0c44ca15_12 : Rule :=
  ⟨"公民应当遵守生态文明行为规范", .member, "自觉保护海洋、湿地、森林等生态系统和山海相拥的独特自然风貌", "自觉保护珍贵、濒危的野生动植物，不食用法律法规禁止食用的野生动物及其制品"⟩
theorem rule_f27d0c44ca15_12 (e : Evidence) (i : Position) :
    review check_f27d0c44ca15_12 e i = .listed ↔
    e.applies check_f27d0c44ca15_12 i (words check_f27d0c44ca15_12 i) = .yes ∧
    e.fact check_f27d0c44ca15_12 i (words check_f27d0c44ca15_12 i) = .yes :=
  positive_iff check_f27d0c44ca15_12 e i
example : tests check_f27d0c44ca15_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
