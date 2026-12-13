import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《克拉玛依市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192aebe00557a3e
原文节选
第三条（节选）　本条例所称城市广场（以下简称广场）是指具有一定绿地规模、配置一定公共设施和景观设施，供公众游憩或者进行纪念、集会、避险等公共活动的开放性空间。
同版术语及简称与属类核对
-/
def check_1ef173631a3d_3 : Rule :=
  ⟨"1ef173631a3d_3", "城市广场", some "广场", "具有一定绿地规模、配置一定公共设施和景观设施，供公众游憩或者进行纪念、集会、避险等公共活动", "开放性空间"⟩
theorem rule_1ef173631a3d_3 (e : Evidence) :
    review check_1ef173631a3d_3 e = .fits ↔ e.key = check_1ef173631a3d_3.key ∧ validName check_1ef173631a3d_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_1ef173631a3d_3.category = .yes ∧
      e.testFact e.objectId check_1ef173631a3d_3.qualifier = .yes :=
  fits_iff check_1ef173631a3d_3 e
example : tests check_1ef173631a3d_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .fits] := by rfl

end LocalLaw.Supplement
