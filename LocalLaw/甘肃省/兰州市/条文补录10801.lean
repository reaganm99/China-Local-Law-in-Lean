import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第六十八条（节选）　本条例所称养老机构，是指依法登记并在民政部门备案的为老年人提供集中居住和照料服务的机构。
同版术语与属类核对
-/
def check_e0f019f0edb5_68 : Rule :=
  ⟨"e0f019f0edb5_68", "养老机构", none, "依法登记并在民政部门备案的为老年人提供集中居住和照料服务", "机构"⟩
theorem rule_e0f019f0edb5_68 (e : Evidence) :
    review check_e0f019f0edb5_68 e = .fits ↔ e.key = check_e0f019f0edb5_68.key ∧ validName check_e0f019f0edb5_68 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_e0f019f0edb5_68.category = .yes ∧
      e.testFact e.objectId check_e0f019f0edb5_68.qualifier = .yes :=
  fits_iff check_e0f019f0edb5_68 e
example : tests check_e0f019f0edb5_68 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
