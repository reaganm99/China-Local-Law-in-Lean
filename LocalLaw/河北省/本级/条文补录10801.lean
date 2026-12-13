import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第七条（节选）　城市市容和环境卫生责任区是指单位和个人所有、使用或者管理的建筑物、构筑物和其他设施、场所及其一定范围的区域。
同版术语与属类核对
-/
def check_204ded70c591_7 : Rule :=
  ⟨"204ded70c591_7", "城市市容和环境卫生责任区", none, "单位和个人所有、使用或者管理的建筑物、构筑物和其他设施、场所及其一定范围", "区域"⟩
theorem rule_204ded70c591_7 (e : Evidence) :
    review check_204ded70c591_7 e = .fits ↔ e.key = check_204ded70c591_7.key ∧ validName check_204ded70c591_7 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_204ded70c591_7.category = .yes ∧
      e.testFact e.objectId check_204ded70c591_7.qualifier = .yes :=
  fits_iff check_204ded70c591_7 e
example : tests check_204ded70c591_7 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
