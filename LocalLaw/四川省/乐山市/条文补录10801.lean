import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第二条（节选）　本条例所称城市管理，是指对国土空间规划实施、市政公用设施、市容环境卫生、园林绿化、道路交通等公共事务和秩序实施管理、服务的活动。
同版术语与属类核对
-/
def check_2aaf9b5d74ea_2 : Rule :=
  ⟨"2aaf9b5d74ea_2", "城市管理", none, "对国土空间规划实施、市政公用设施、市容环境卫生、园林绿化、道路交通等公共事务和秩序实施管理、服务", "活动"⟩
theorem rule_2aaf9b5d74ea_2 (e : Evidence) :
    review check_2aaf9b5d74ea_2 e = .fits ↔ e.key = check_2aaf9b5d74ea_2.key ∧ validName check_2aaf9b5d74ea_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_2aaf9b5d74ea_2.category = .yes ∧
      e.testFact e.objectId check_2aaf9b5d74ea_2.qualifier = .yes :=
  fits_iff check_2aaf9b5d74ea_2 e
example : tests check_2aaf9b5d74ea_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
