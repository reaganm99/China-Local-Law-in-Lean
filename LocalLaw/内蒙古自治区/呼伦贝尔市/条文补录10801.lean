import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第十五条（节选）　电梯使用单位是指实际行使电梯使用管理权的单位。
同版术语与属类核对
-/
def check_cfd7fc1dd184_15 : Rule :=
  ⟨"cfd7fc1dd184_15", "电梯使用单位", none, "实际行使电梯使用管理权", "单位"⟩
theorem rule_cfd7fc1dd184_15 (e : Evidence) :
    review check_cfd7fc1dd184_15 e = .fits ↔ e.key = check_cfd7fc1dd184_15.key ∧ validName check_cfd7fc1dd184_15 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_cfd7fc1dd184_15.category = .yes ∧
      e.testFact e.objectId check_cfd7fc1dd184_15.qualifier = .yes :=
  fits_iff check_cfd7fc1dd184_15 e
example : tests check_cfd7fc1dd184_15 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
