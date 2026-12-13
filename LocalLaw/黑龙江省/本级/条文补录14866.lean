import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第二条（节选）　本条例所称边境经济合作区（以下简称合作区）是指经国务院批准，在黑河、绥芬河市设立的享受国家、省、市给予优惠政策，实行全方位开放的特殊经济区域。
同版术语及简称与属类核对
-/
def check_dbb87c3a9025_2 : Rule :=
  ⟨"dbb87c3a9025_2", "边境经济合作区", some "合作区", "经国务院批准，在黑河、绥芬河市设立的享受国家、省、市给予优惠政策，实行全方位开放", "特殊经济区域"⟩
theorem rule_dbb87c3a9025_2 (e : Evidence) :
    review check_dbb87c3a9025_2 e = .fits ↔ e.key = check_dbb87c3a9025_2.key ∧ validName check_dbb87c3a9025_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_dbb87c3a9025_2.category = .yes ∧
      e.testFact e.objectId check_dbb87c3a9025_2.qualifier = .yes :=
  fits_iff check_dbb87c3a9025_2 e
example : tests check_dbb87c3a9025_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .fits] := by rfl

end LocalLaw.Supplement
