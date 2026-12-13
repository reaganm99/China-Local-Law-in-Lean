import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第八条（节选）　市容和环境卫生责任区是指有关单位、个人承担市容和环境卫生管理责任的建筑物、构筑物、设施、场所及一定范围的区域。
同版术语与属类核对
-/
def check_91534527b6ac_8 : Rule :=
  ⟨"91534527b6ac_8", "市容和环境卫生责任区", none, "有关单位、个人承担市容和环境卫生管理责任的建筑物、构筑物、设施、场所及一定范围", "区域"⟩
theorem rule_91534527b6ac_8 (e : Evidence) :
    review check_91534527b6ac_8 e = .fits ↔ e.key = check_91534527b6ac_8.key ∧ validName check_91534527b6ac_8 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_91534527b6ac_8.category = .yes ∧
      e.testFact e.objectId check_91534527b6ac_8.qualifier = .yes :=
  fits_iff check_91534527b6ac_8 e
example : tests check_91534527b6ac_8 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
