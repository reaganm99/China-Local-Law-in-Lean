import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第六十四条（节选）　本条例所称前期物业服务，是指业主大会选聘物业服务人之前，由建设单位选聘物业服务人实施的物业服务。
同版术语与属类核对
-/
def check_f185a5f37f86_64 : Rule :=
  ⟨"f185a5f37f86_64", "前期物业服务", none, "业主大会选聘物业服务人之前，由建设单位选聘物业服务人实施", "物业服务"⟩
theorem rule_f185a5f37f86_64 (e : Evidence) :
    review check_f185a5f37f86_64 e = .fits ↔ e.key = check_f185a5f37f86_64.key ∧ validName check_f185a5f37f86_64 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_f185a5f37f86_64.category = .yes ∧
      e.testFact e.objectId check_f185a5f37f86_64.qualifier = .yes :=
  fits_iff check_f185a5f37f86_64 e
example : tests check_f185a5f37f86_64 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
