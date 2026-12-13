import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第四十六条（节选）　本条例所称集中供热，是指利用热电联产、区域锅炉、工业余热等集中热源所产生的热水、蒸汽，通过市政管网向用户有偿提供用热的行为。
同版术语与属类核对
-/
def check_670cafe70ca9_46 : Rule :=
  ⟨"670cafe70ca9_46", "集中供热", none, "利用热电联产、区域锅炉、工业余热等集中热源所产生的热水、蒸汽，通过市政管网向用户有偿提供用热", "行为"⟩
theorem rule_670cafe70ca9_46 (e : Evidence) :
    review check_670cafe70ca9_46 e = .fits ↔ e.key = check_670cafe70ca9_46.key ∧ validName check_670cafe70ca9_46 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_670cafe70ca9_46.category = .yes ∧
      e.testFact e.objectId check_670cafe70ca9_46.qualifier = .yes :=
  fits_iff check_670cafe70ca9_46 e
example : tests check_670cafe70ca9_46 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
