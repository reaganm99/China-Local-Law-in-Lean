import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第四十四条（节选）　本条例所称二次供水，是指对超过城乡供水管网正常服务压力要求的建筑物，在入户前再次通过储存、加压等设施向用水户提供供水的方式。
同版术语与属类核对
-/
def check_85f4f6db0340_44 : Rule :=
  ⟨"85f4f6db0340_44", "二次供水", none, "对超过城乡供水管网正常服务压力要求的建筑物，在入户前再次通过储存、加压等设施向用水户提供供水", "方式"⟩
theorem rule_85f4f6db0340_44 (e : Evidence) :
    review check_85f4f6db0340_44 e = .fits ↔ e.key = check_85f4f6db0340_44.key ∧ validName check_85f4f6db0340_44 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_85f4f6db0340_44.category = .yes ∧
      e.testFact e.objectId check_85f4f6db0340_44.qualifier = .yes :=
  fits_iff check_85f4f6db0340_44 e
example : tests check_85f4f6db0340_44 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
