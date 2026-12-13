import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文节选
第四十一条（节选）　装修垃圾是指装饰装修房屋过程中产生的废弃物。
同版术语与属类核对
-/
def check_c74753939a5b_41 : Rule :=
  ⟨"c74753939a5b_41", "装修垃圾", none, "装饰装修房屋过程中产生", "废弃物"⟩
theorem rule_c74753939a5b_41 (e : Evidence) :
    review check_c74753939a5b_41 e = .fits ↔ e.key = check_c74753939a5b_41.key ∧ validName check_c74753939a5b_41 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_c74753939a5b_41.category = .yes ∧
      e.testFact e.objectId check_c74753939a5b_41.qualifier = .yes :=
  fits_iff check_c74753939a5b_41 e
example : tests check_c74753939a5b_41 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
