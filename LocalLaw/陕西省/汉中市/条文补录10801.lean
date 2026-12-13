import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第三条（节选）　专用停车场，是指城市道路外，供本单位人员、本住宅小区业主或者其他特定人群停放机动车的场所。
同版术语与属类核对
-/
def check_81c89f070323_3 : Rule :=
  ⟨"81c89f070323_3", "专用停车场", none, "城市道路外，供本单位人员、本住宅小区业主或者其他特定人群停放机动车", "场所"⟩
theorem rule_81c89f070323_3 (e : Evidence) :
    review check_81c89f070323_3 e = .fits ↔ e.key = check_81c89f070323_3.key ∧ validName check_81c89f070323_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_81c89f070323_3.category = .yes ∧
      e.testFact e.objectId check_81c89f070323_3.qualifier = .yes :=
  fits_iff check_81c89f070323_3 e
example : tests check_81c89f070323_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
