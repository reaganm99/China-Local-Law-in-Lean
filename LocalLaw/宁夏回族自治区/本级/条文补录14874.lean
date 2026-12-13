import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第二十四条（节选）　架空电力线路保护区，是指导线边线向外侧延伸垂直地面所形成的两平行面内的区域。
同版术语与属类核对
-/
def check_cde6c0e0527e_24 : Rule :=
  ⟨"cde6c0e0527e_24", "架空电力线路保护区", none, "导线边线向外侧延伸垂直地面所形成的两平行面内", "区域"⟩
theorem rule_cde6c0e0527e_24 (e : Evidence) :
    review check_cde6c0e0527e_24 e = .fits ↔ e.key = check_cde6c0e0527e_24.key ∧ validName check_cde6c0e0527e_24 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_cde6c0e0527e_24.category = .yes ∧
      e.testFact e.objectId check_cde6c0e0527e_24.qualifier = .yes :=
  fits_iff check_cde6c0e0527e_24 e
example : tests check_cde6c0e0527e_24 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
