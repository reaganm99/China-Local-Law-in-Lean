import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文节选
第十五条（节选）　生态园内现有的自然、人文等景观资源应当严格保护，包括：（一）湖、池、溪等；（二）竹木树林、花草植被、野生动物、岩石土壤、地形地貌等；
列举前两项归类核对
-/
def check_75bb43cd6416_15 : Rule :=
  ⟨"生态园内现有的自然、人文等景观资源应当严格保护，包括", .member, "湖、池、溪等", "竹木树林、花草植被、野生动物、岩石土壤、地形地貌等"⟩
theorem rule_75bb43cd6416_15 (e : Evidence) (i : Position) :
    review check_75bb43cd6416_15 e i = .listed ↔
    e.applies check_75bb43cd6416_15 i (words check_75bb43cd6416_15 i) = .yes ∧
    e.fact check_75bb43cd6416_15 i (words check_75bb43cd6416_15 i) = .yes :=
  positive_iff check_75bb43cd6416_15 e i
example : tests check_75bb43cd6416_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文节选
第三条（节选）　包括：（一）利用建（构）筑物外墙面、顶部的广告设施发布广告；（二）利用道路两侧、公共场所的灯杆、电杆、公交车站牌、候车亭、报刊亭、电话亭、阅报栏、画廊、自动售货机、车库车棚等公共设施发布广告；
列举前两项归类核对
-/
def check_25818a237a10_3 : Rule :=
  ⟨"包括", .member, "利用建（构）筑物外墙面、顶部的广告设施发布广告", "利用道路两侧、公共场所的灯杆、电杆、公交车站牌、候车亭、报刊亭、电话亭、阅报栏、画廊、自动售货机、车库车棚等公共设施发布广告"⟩
theorem rule_25818a237a10_3 (e : Evidence) (i : Position) :
    review check_25818a237a10_3 e i = .listed ↔
    e.applies check_25818a237a10_3 i (words check_25818a237a10_3 i) = .yes ∧
    e.fact check_25818a237a10_3 i (words check_25818a237a10_3 i) = .yes :=
  positive_iff check_25818a237a10_3 e i
example : tests check_25818a237a10_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
