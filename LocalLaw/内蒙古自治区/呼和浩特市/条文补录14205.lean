import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c9a01430a
原文节选
第三条（节选）　本条例所称适龄公民，是指十八周岁至六十周岁的男性公民和十八周岁至五十五周岁的女性公民。
同版术语与属类核对
-/
def check_8b889ea7ac66_3 : Rule :=
  ⟨"8b889ea7ac66_3", "适龄公民", none, "十八周岁至六十周岁的男性公民和十八周岁至五十五周岁", "女性公民"⟩
theorem rule_8b889ea7ac66_3 (e : Evidence) :
    review check_8b889ea7ac66_3 e = .fits ↔ e.key = check_8b889ea7ac66_3.key ∧ validName check_8b889ea7ac66_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_8b889ea7ac66_3.category = .yes ∧
      e.testFact e.objectId check_8b889ea7ac66_3.qualifier = .yes :=
  fits_iff check_8b889ea7ac66_3 e
example : tests check_8b889ea7ac66_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
