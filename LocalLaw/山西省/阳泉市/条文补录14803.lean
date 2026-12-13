import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第五十八条（节选）　前期物业管理，是指物业出售后至业主、业主大会选聘物业服务企业之前，由建设单位选聘具有相应资质的物业服务企业实施的物业管理。
同版术语与属类核对
-/
def check_464a96bedbd1_58 : Rule :=
  ⟨"464a96bedbd1_58", "前期物业管理", none, "物业出售后至业主、业主大会选聘物业服务企业之前，由建设单位选聘具有相应资质的物业服务企业实施", "物业管理"⟩
theorem rule_464a96bedbd1_58 (e : Evidence) :
    review check_464a96bedbd1_58 e = .fits ↔ e.key = check_464a96bedbd1_58.key ∧ validName check_464a96bedbd1_58 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_464a96bedbd1_58.category = .yes ∧
      e.testFact e.objectId check_464a96bedbd1_58.qualifier = .yes :=
  fits_iff check_464a96bedbd1_58 e
example : tests check_464a96bedbd1_58 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
