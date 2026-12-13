import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第二十一条（节选）　下列建筑物或者场所不得与居住场所合用：（一）生产、储存、经营易燃易爆危险品的建筑物；（二）厂房、仓库、集贸市场、商场和公共娱乐场所；
按共同前提逐项核对前两项归属
-/
def check_95551916b0be_21 : Rule :=
  ⟨"下列建筑物或者场所不得与居住场所合用", .member, "生产、储存、经营易燃易爆危险品的建筑物", "厂房、仓库、集贸市场、商场和公共娱乐场所"⟩
theorem rule_95551916b0be_21 (e : Evidence) (i : Position) :
    review check_95551916b0be_21 e i = .listed ↔
    e.applies check_95551916b0be_21 i (words check_95551916b0be_21 i) = .yes ∧
    e.fact check_95551916b0be_21 i (words check_95551916b0be_21 i) = .yes :=
  positive_iff check_95551916b0be_21 e i
example : tests check_95551916b0be_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
