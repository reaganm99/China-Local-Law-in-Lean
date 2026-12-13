import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第五十七条（节选）　城市市容和环境卫生责任区是指有关单位、个人承担城市市容和环境卫生管理责任的建（构）筑物、设施、场所及其一定范围内的区域。
同版术语与属类核对
-/
def check_b837ab368e97_57 : Rule :=
  ⟨"b837ab368e97_57", "城市市容和环境卫生责任区", none, "有关单位、个人承担城市市容和环境卫生管理责任的建（构）筑物、设施、场所及其一定范围内", "区域"⟩
theorem rule_b837ab368e97_57 (e : Evidence) :
    review check_b837ab368e97_57 e = .fits ↔ e.key = check_b837ab368e97_57.key ∧ validName check_b837ab368e97_57 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_b837ab368e97_57.category = .yes ∧
      e.testFact e.objectId check_b837ab368e97_57.qualifier = .yes :=
  fits_iff check_b837ab368e97_57 e
example : tests check_b837ab368e97_57 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
