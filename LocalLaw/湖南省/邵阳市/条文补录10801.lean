import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第二条（节选）　本条例所称村民建房，是指农村村民在集体土地上改建、扩建、新建住房及其附属设施的建设活动。
同版术语与属类核对
-/
def check_d61771679628_2 : Rule :=
  ⟨"d61771679628_2", "村民建房", none, "农村村民在集体土地上改建、扩建、新建住房及其附属设施", "建设活动"⟩
theorem rule_d61771679628_2 (e : Evidence) :
    review check_d61771679628_2 e = .fits ↔ e.key = check_d61771679628_2.key ∧ validName check_d61771679628_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_d61771679628_2.category = .yes ∧
      e.testFact e.objectId check_d61771679628_2.qualifier = .yes :=
  fits_iff check_d61771679628_2 e
example : tests check_d61771679628_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
