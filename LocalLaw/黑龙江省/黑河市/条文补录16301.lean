import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第十六条（节选）　公民应当维护公共卫生，遵守下列文明行为规范：（一）爱护城市雕塑、城市小品、健身（休闲）等公共设施，保护冰雪景观，不攀爬踩踏，不污损破坏；（二）爱护花草树木，不得在公共绿化空间踩踏草坪、攀折花木、采摘野菜和果实；
按引导语核对前两项的归属
-/
def check_b6d9d8eb846f_16 : Rule :=
  ⟨"公民应当维护公共卫生，遵守下列文明行为规范", .member, "爱护城市雕塑、城市小品、健身（休闲）等公共设施，保护冰雪景观，不攀爬踩踏，不污损破坏", "爱护花草树木，不得在公共绿化空间踩踏草坪、攀折花木、采摘野菜和果实"⟩
theorem rule_b6d9d8eb846f_16 (e : Evidence) (i : Position) :
    review check_b6d9d8eb846f_16 e i = .listed ↔
    e.applies check_b6d9d8eb846f_16 i (words check_b6d9d8eb846f_16 i) = .yes ∧
    e.fact check_b6d9d8eb846f_16 i (words check_b6d9d8eb846f_16 i) = .yes :=
  positive_iff check_b6d9d8eb846f_16 e i
example : tests check_b6d9d8eb846f_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《黑河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb
原文节选
第十九条（节选）　公民应当文明生活，遵守下列行为规范：（一）保护生态环境，低碳生活，绿色出行，节约水、电、油、气等资源；（二）厉行节约，反对铺张，减少舌尖上的浪费，文明用餐，适量点餐；
按引导语核对前两项义务
-/
def check_b6d9d8eb846f_19 : Rule :=
  ⟨"公民应当文明生活，遵守下列行为规范", .must, "保护生态环境，低碳生活，绿色出行，节约水、电、油、气等资源", "厉行节约，反对铺张，减少舌尖上的浪费，文明用餐，适量点餐"⟩
theorem rule_b6d9d8eb846f_19 (e : Evidence) (i : Position) :
    review check_b6d9d8eb846f_19 e i = .fulfilled ↔
    e.applies check_b6d9d8eb846f_19 i (words check_b6d9d8eb846f_19 i) = .yes ∧
    e.fact check_b6d9d8eb846f_19 i (words check_b6d9d8eb846f_19 i) = .yes :=
  positive_iff check_b6d9d8eb846f_19 e i
example : tests check_b6d9d8eb846f_19 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
