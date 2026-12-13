import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文节选
第三条（节选）　公共停车场是指依据规划独立建设、公共建筑配套建设以及临时设置的供社会公众停放车辆的场所。
同版术语与属类核对
-/
def check_7ae6a03363fe_3 : Rule :=
  ⟨"7ae6a03363fe_3", "公共停车场", none, "依据规划独立建设、公共建筑配套建设以及临时设置的供社会公众停放车辆", "场所"⟩
theorem rule_7ae6a03363fe_3 (e : Evidence) :
    review check_7ae6a03363fe_3 e = .fits ↔ e.key = check_7ae6a03363fe_3.key ∧ validName check_7ae6a03363fe_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_7ae6a03363fe_3.category = .yes ∧
      e.testFact e.objectId check_7ae6a03363fe_3.qualifier = .yes :=
  fits_iff check_7ae6a03363fe_3 e
example : tests check_7ae6a03363fe_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
