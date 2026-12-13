import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《朔州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747206ae5f047d
原文节选
第二条（节选）　饮用水水源保护区是指为保护饮用水水源地而设立的区域。
同版术语与属类核对
-/
def check_98f323d8612d_2 : Rule :=
  ⟨"98f323d8612d_2", "饮用水水源保护区", none, "为保护饮用水水源地而设立", "区域"⟩
theorem rule_98f323d8612d_2 (e : Evidence) :
    review check_98f323d8612d_2 e = .fits ↔ e.key = check_98f323d8612d_2.key ∧ validName check_98f323d8612d_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_98f323d8612d_2.category = .yes ∧
      e.testFact e.objectId check_98f323d8612d_2.qualifier = .yes :=
  fits_iff check_98f323d8612d_2 e
example : tests check_98f323d8612d_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
