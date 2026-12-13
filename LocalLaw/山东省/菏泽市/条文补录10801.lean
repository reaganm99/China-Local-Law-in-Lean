import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第五十七条（节选）　本条例所称供热，是指供热企业依靠稳定热源，通过管网为热用户提供生活用热的集中供热行为。
同版术语与属类核对
-/
def check_bc7809cddabc_57 : Rule :=
  ⟨"bc7809cddabc_57", "供热", none, "供热企业依靠稳定热源，通过管网为热用户提供生活用热", "集中供热行为"⟩
theorem rule_bc7809cddabc_57 (e : Evidence) :
    review check_bc7809cddabc_57 e = .fits ↔ e.key = check_bc7809cddabc_57.key ∧ validName check_bc7809cddabc_57 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_bc7809cddabc_57.category = .yes ∧
      e.testFact e.objectId check_bc7809cddabc_57.qualifier = .yes :=
  fits_iff check_bc7809cddabc_57 e
example : tests check_bc7809cddabc_57 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
