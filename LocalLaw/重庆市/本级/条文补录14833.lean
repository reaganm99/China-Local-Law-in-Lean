import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第五十七条（节选）　名木，是指国内外稀有的以及具有历史价值、纪念意义、重要科研价值的树木。
同版术语与属类核对
-/
def check_11d468cecb90_57 : Rule :=
  ⟨"11d468cecb90_57", "名木", none, "国内外稀有的以及具有历史价值、纪念意义、重要科研价值", "树木"⟩
theorem rule_11d468cecb90_57 (e : Evidence) :
    review check_11d468cecb90_57 e = .fits ↔ e.key = check_11d468cecb90_57.key ∧ validName check_11d468cecb90_57 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_11d468cecb90_57.category = .yes ∧
      e.testFact e.objectId check_11d468cecb90_57.qualifier = .yes :=
  fits_iff check_11d468cecb90_57 e
example : tests check_11d468cecb90_57 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
