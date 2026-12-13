import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第九条（节选）　架空电力线路保护区，是指导线边线向外侧延伸所形成的两平行线内的区域。
同版术语与属类核对
-/
def check_cf1ce8b61574_9 : Rule :=
  ⟨"cf1ce8b61574_9", "架空电力线路保护区", none, "导线边线向外侧延伸所形成的两平行线内", "区域"⟩
theorem rule_cf1ce8b61574_9 (e : Evidence) :
    review check_cf1ce8b61574_9 e = .fits ↔ e.key = check_cf1ce8b61574_9.key ∧ validName check_cf1ce8b61574_9 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_cf1ce8b61574_9.category = .yes ∧
      e.testFact e.objectId check_cf1ce8b61574_9.qualifier = .yes :=
  fits_iff check_cf1ce8b61574_9 e
example : tests check_cf1ce8b61574_9 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
