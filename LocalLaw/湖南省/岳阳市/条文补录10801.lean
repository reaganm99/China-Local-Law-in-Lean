import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第三条（节选）　建筑物配建停车场是指依据建筑物停车设施配建标准附设的供机动车停放的场所。
同版术语与属类核对
-/
def check_32942594e3c1_3 : Rule :=
  ⟨"32942594e3c1_3", "建筑物配建停车场", none, "依据建筑物停车设施配建标准附设的供机动车停放", "场所"⟩
theorem rule_32942594e3c1_3 (e : Evidence) :
    review check_32942594e3c1_3 e = .fits ↔ e.key = check_32942594e3c1_3.key ∧ validName check_32942594e3c1_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_32942594e3c1_3.category = .yes ∧
      e.testFact e.objectId check_32942594e3c1_3.qualifier = .yes :=
  fits_iff check_32942594e3c1_3 e
example : tests check_32942594e3c1_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
