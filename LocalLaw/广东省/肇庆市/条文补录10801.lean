import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第五十九条（节选）　本条例所称古树，是指树龄在百年以上的树木。
同版术语与属类核对
-/
def check_2049b3595901_59 : Rule :=
  ⟨"2049b3595901_59", "古树", none, "树龄在百年以上", "树木"⟩
theorem rule_2049b3595901_59 (e : Evidence) :
    review check_2049b3595901_59 e = .fits ↔ e.key = check_2049b3595901_59.key ∧ validName check_2049b3595901_59 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_2049b3595901_59.category = .yes ∧
      e.testFact e.objectId check_2049b3595901_59.qualifier = .yes :=
  fits_iff check_2049b3595901_59 e
example : tests check_2049b3595901_59 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
