import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
原文节选
第十九条（节选）　经营性停车场是指为公众提供有偿停车服务的场所。
同版术语与属类核对
-/
def check_3a606ca755fe_19 : Rule :=
  ⟨"3a606ca755fe_19", "经营性停车场", none, "为公众提供有偿停车服务", "场所"⟩
theorem rule_3a606ca755fe_19 (e : Evidence) :
    review check_3a606ca755fe_19 e = .fits ↔ e.key = check_3a606ca755fe_19.key ∧ validName check_3a606ca755fe_19 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_3a606ca755fe_19.category = .yes ∧
      e.testFact e.objectId check_3a606ca755fe_19.qualifier = .yes :=
  fits_iff check_3a606ca755fe_19 e
example : tests check_3a606ca755fe_19 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
