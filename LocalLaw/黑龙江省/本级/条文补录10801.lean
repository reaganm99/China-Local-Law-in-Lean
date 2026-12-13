import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第二条（节选）　归侨是指回国定居的华侨。
同版术语与属类核对
-/
def check_4a7fc570db0b_2 : Rule :=
  ⟨"4a7fc570db0b_2", "归侨", none, "回国定居", "华侨"⟩
theorem rule_4a7fc570db0b_2 (e : Evidence) :
    review check_4a7fc570db0b_2 e = .fits ↔ e.key = check_4a7fc570db0b_2.key ∧ validName check_4a7fc570db0b_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_4a7fc570db0b_2.category = .yes ∧
      e.testFact e.objectId check_4a7fc570db0b_2.qualifier = .yes :=
  fits_iff check_4a7fc570db0b_2 e
example : tests check_4a7fc570db0b_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第四十七条（节选）　本条例所称养老机构，是指依法办理登记，为老年人提供全日集中住宿和照料护理服务，床位数在十张以上的机构。
同版术语与属类核对
-/
def check_fce799a30c2e_47 : Rule :=
  ⟨"fce799a30c2e_47", "养老机构", none, "依法办理登记，为老年人提供全日集中住宿和照料护理服务，床位数在十张以上", "机构"⟩
theorem rule_fce799a30c2e_47 (e : Evidence) :
    review check_fce799a30c2e_47 e = .fits ↔ e.key = check_fce799a30c2e_47.key ∧ validName check_fce799a30c2e_47 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_fce799a30c2e_47.category = .yes ∧
      e.testFact e.objectId check_fce799a30c2e_47.qualifier = .yes :=
  fits_iff check_fce799a30c2e_47 e
example : tests check_fce799a30c2e_47 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第二条（节选）　本条例所称勘察，是指根据建设工程的要求，查明并分析建设场地和有关范围内的地质地理环境特征、岩土工程条件，编制建设工程所需的勘察文件及其相关的活动。
同版术语与属类核对
-/
def check_c2c080fa5a85_2 : Rule :=
  ⟨"c2c080fa5a85_2", "勘察", none, "根据建设工程的要求，查明并分析建设场地和有关范围内的地质地理环境特征、岩土工程条件，编制建设工程所需的勘察文件及其相关", "活动"⟩
theorem rule_c2c080fa5a85_2 (e : Evidence) :
    review check_c2c080fa5a85_2 e = .fits ↔ e.key = check_c2c080fa5a85_2.key ∧ validName check_c2c080fa5a85_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_c2c080fa5a85_2.category = .yes ∧
      e.testFact e.objectId check_c2c080fa5a85_2.qualifier = .yes :=
  fits_iff check_c2c080fa5a85_2 e
example : tests check_c2c080fa5a85_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
