import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第三条（节选）　归侨是指回国定居的华侨。
同版术语与属类核对
-/
def check_91da483a32ec_3 : Rule :=
  ⟨"91da483a32ec_3", "归侨", none, "回国定居", "华侨"⟩
theorem rule_91da483a32ec_3 (e : Evidence) :
    review check_91da483a32ec_3 e = .fits ↔ e.key = check_91da483a32ec_3.key ∧ validName check_91da483a32ec_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_91da483a32ec_3.category = .yes ∧
      e.testFact e.objectId check_91da483a32ec_3.qualifier = .yes :=
  fits_iff check_91da483a32ec_3 e
example : tests check_91da483a32ec_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第三条（节选）　本条例所称民用建筑节能（以下简称建筑节能），是指在保证民用建筑使用功能和室内热环境质量的前提下，降低其使用过程中能源消耗的活动。
同版术语及简称与属类核对
-/
def check_0962f592862f_3 : Rule :=
  ⟨"0962f592862f_3", "民用建筑节能", some "建筑节能", "在保证民用建筑使用功能和室内热环境质量的前提下，降低其使用过程中能源消耗", "活动"⟩
theorem rule_0962f592862f_3 (e : Evidence) :
    review check_0962f592862f_3 e = .fits ↔ e.key = check_0962f592862f_3.key ∧ validName check_0962f592862f_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_0962f592862f_3.category = .yes ∧
      e.testFact e.objectId check_0962f592862f_3.qualifier = .yes :=
  fits_iff check_0962f592862f_3 e
example : tests check_0962f592862f_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .fits] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第五十五条（节选）　核心保护区是指输水干线大堤或者设计洪水位淹没线以内的区域。
同版术语与属类核对
-/
def check_8979e7549857_55 : Rule :=
  ⟨"8979e7549857_55", "核心保护区", none, "输水干线大堤或者设计洪水位淹没线以内", "区域"⟩
theorem rule_8979e7549857_55 (e : Evidence) :
    review check_8979e7549857_55 e = .fits ↔ e.key = check_8979e7549857_55.key ∧ validName check_8979e7549857_55 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_8979e7549857_55.category = .yes ∧
      e.testFact e.objectId check_8979e7549857_55.qualifier = .yes :=
  fits_iff check_8979e7549857_55 e
example : tests check_8979e7549857_55 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第二条（节选）　本条例所称食品摊点，是指无固定门店，从事食品销售或者现场制售食品的经营者。
同版术语与属类核对
-/
def check_9ca261700e48_2 : Rule :=
  ⟨"9ca261700e48_2", "食品摊点", none, "无固定门店，从事食品销售或者现场制售食品", "经营者"⟩
theorem rule_9ca261700e48_2 (e : Evidence) :
    review check_9ca261700e48_2 e = .fits ↔ e.key = check_9ca261700e48_2.key ∧ validName check_9ca261700e48_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_9ca261700e48_2.category = .yes ∧
      e.testFact e.objectId check_9ca261700e48_2.qualifier = .yes :=
  fits_iff check_9ca261700e48_2 e
example : tests check_9ca261700e48_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
