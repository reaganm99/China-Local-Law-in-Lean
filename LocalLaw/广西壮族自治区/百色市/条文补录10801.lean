import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《百色市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ce225cb1c1d83
原文节选
第三条（节选）　公共停车场是指独立建设、公共建筑配套建设以及利用待建土地、存量建设用地、道路与建筑物外缘之间的开放式场地等设置的供社会公众停放车辆的场所。
同版术语与属类核对
-/
def check_d8bfaac483b1_3 : Rule :=
  ⟨"d8bfaac483b1_3", "公共停车场", none, "独立建设、公共建筑配套建设以及利用待建土地、存量建设用地、道路与建筑物外缘之间的开放式场地等设置的供社会公众停放车辆", "场所"⟩
theorem rule_d8bfaac483b1_3 (e : Evidence) :
    review check_d8bfaac483b1_3 e = .fits ↔ e.key = check_d8bfaac483b1_3.key ∧ validName check_d8bfaac483b1_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_d8bfaac483b1_3.category = .yes ∧
      e.testFact e.objectId check_d8bfaac483b1_3.qualifier = .yes :=
  fits_iff check_d8bfaac483b1_3 e
example : tests check_d8bfaac483b1_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
