import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第六十三条（节选）　有下列情形之一的项目，一般不列入年度立法计划：（一）相应的法律、行政法规、省地方性法规正在制定或者修改，即将出台的，或者相关管理体制即将发生变化的；（二）制定属于实施性的地方性法规，相应的法律、行政法规、省地方性法规实施不满一年的，但法律、行政法规、省地方性法规有特殊要求的除外；
按引导语核对前两项的归属
-/
def check_4aa6790e2e10_63 : Rule :=
  ⟨"有下列情形之一的项目，一般不列入年度立法计划", .member, "相应的法律、行政法规、省地方性法规正在制定或者修改，即将出台的，或者相关管理体制即将发生变化的", "制定属于实施性的地方性法规，相应的法律、行政法规、省地方性法规实施不满一年的，但法律、行政法规、省地方性法规有特殊要求的除外"⟩
theorem rule_4aa6790e2e10_63 (e : Evidence) (i : Position) :
    review check_4aa6790e2e10_63 e i = .listed ↔
    e.applies check_4aa6790e2e10_63 i (words check_4aa6790e2e10_63 i) = .yes ∧
    e.fact check_4aa6790e2e10_63 i (words check_4aa6790e2e10_63 i) = .yes :=
  positive_iff check_4aa6790e2e10_63 e i
example : tests check_4aa6790e2e10_63 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文节选
第八条（节选）　公民应当自觉遵守下列公共环境文明行为规范：（一）不得在禁止吸烟的公共场所吸烟；（二）不随地吐痰、便溺，不乱扔垃圾、杂物，不乱倒污水，不乱设摊点，不乱堆乱挂；
按引导语核对前两项的归属
-/
def check_94b247d91894_8 : Rule :=
  ⟨"公民应当自觉遵守下列公共环境文明行为规范", .member, "不得在禁止吸烟的公共场所吸烟", "不随地吐痰、便溺，不乱扔垃圾、杂物，不乱倒污水，不乱设摊点，不乱堆乱挂"⟩
theorem rule_94b247d91894_8 (e : Evidence) (i : Position) :
    review check_94b247d91894_8 e i = .listed ↔
    e.applies check_94b247d91894_8 i (words check_94b247d91894_8 i) = .yes ∧
    e.fact check_94b247d91894_8 i (words check_94b247d91894_8 i) = .yes :=
  positive_iff check_94b247d91894_8 e i
example : tests check_94b247d91894_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
