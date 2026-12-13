import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第三条（节选）　本条例所称传统村落，是指本市行政区域内，拥有物质形态和非物质形态文化遗产，具有一定历史、文化、科学、艺术、社会、经济价值，列入中国传统村落名录、广西传统村落名录或者柳州传统村落名录的村落。
同版术语与属类核对
-/
def check_26db3c0682d0_3 : Rule :=
  ⟨"26db3c0682d0_3", "传统村落", none, "本市行政区域内，拥有物质形态和非物质形态文化遗产，具有一定历史、文化、科学、艺术、社会、经济价值，列入中国传统村落名录、广西传统村落名录或者柳州传统村落名录", "村落"⟩
theorem rule_26db3c0682d0_3 (e : Evidence) :
    review check_26db3c0682d0_3 e = .fits ↔ e.key = check_26db3c0682d0_3.key ∧ validName check_26db3c0682d0_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_26db3c0682d0_3.category = .yes ∧
      e.testFact e.objectId check_26db3c0682d0_3.qualifier = .yes :=
  fits_iff check_26db3c0682d0_3 e
example : tests check_26db3c0682d0_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
