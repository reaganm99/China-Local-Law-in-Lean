import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第二十七条（节选）　厂务公开是指企业通过一定的形式和程序，向职工公开企业生产经营管理和涉及职工切身利益等有关重大事项，利于职工参与企业民主管理、民主监督的制度。
同版术语与属类核对
-/
def check_fbb1087d55a0_27 : Rule :=
  ⟨"fbb1087d55a0_27", "厂务公开", none, "企业通过一定的形式和程序，向职工公开企业生产经营管理和涉及职工切身利益等有关重大事项，利于职工参与企业民主管理、民主监督", "制度"⟩
theorem rule_fbb1087d55a0_27 (e : Evidence) :
    review check_fbb1087d55a0_27 e = .fits ↔ e.key = check_fbb1087d55a0_27.key ∧ validName check_fbb1087d55a0_27 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_fbb1087d55a0_27.category = .yes ∧
      e.testFact e.objectId check_fbb1087d55a0_27.qualifier = .yes :=
  fits_iff check_fbb1087d55a0_27 e
example : tests check_fbb1087d55a0_27 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第二条（节选）　本条例所称会展活动，是指举办单位在特定空间和一定期限内，按照特定主题，进行物品、技术、服务等展示，为参与者提供商务洽谈、技术推介、交流合作、现场体验等的活动。
同版术语与属类核对
-/
def check_e3e6db7db8c6_2 : Rule :=
  ⟨"e3e6db7db8c6_2", "会展活动", none, "举办单位在特定空间和一定期限内，按照特定主题，进行物品、技术、服务等展示，为参与者提供商务洽谈、技术推介、交流合作、现场体验等", "活动"⟩
theorem rule_e3e6db7db8c6_2 (e : Evidence) :
    review check_e3e6db7db8c6_2 e = .fits ↔ e.key = check_e3e6db7db8c6_2.key ∧ validName check_e3e6db7db8c6_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_e3e6db7db8c6_2.category = .yes ∧
      e.testFact e.objectId check_e3e6db7db8c6_2.qualifier = .yes :=
  fits_iff check_e3e6db7db8c6_2 e
example : tests check_e3e6db7db8c6_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第二十条（节选）　居家社区养老服务是指由政府、社会组织、企业和个人依托社区养老服务设施，利用社会资源，为居家生活的老年人提供的养老服务。
同版术语与属类核对
-/
def check_9d9c457ca49c_20 : Rule :=
  ⟨"9d9c457ca49c_20", "居家社区养老服务", none, "由政府、社会组织、企业和个人依托社区养老服务设施，利用社会资源，为居家生活的老年人提供", "养老服务"⟩
theorem rule_9d9c457ca49c_20 (e : Evidence) :
    review check_9d9c457ca49c_20 e = .fits ↔ e.key = check_9d9c457ca49c_20.key ∧ validName check_9d9c457ca49c_20 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_9d9c457ca49c_20.category = .yes ∧
      e.testFact e.objectId check_9d9c457ca49c_20.qualifier = .yes :=
  fits_iff check_9d9c457ca49c_20 e
example : tests check_9d9c457ca49c_20 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文节选
第二十七条（节选）　本条例所称的公立非营利机构，是指由政府出资兴办、提供公共服务、不以营利为目的的机构。
同版术语与属类核对
-/
def check_9d14d03d1de7_27 : Rule :=
  ⟨"9d14d03d1de7_27", "公立非营利机构", none, "由政府出资兴办、提供公共服务、不以营利为目的", "机构"⟩
theorem rule_9d14d03d1de7_27 (e : Evidence) :
    review check_9d14d03d1de7_27 e = .fits ↔ e.key = check_9d14d03d1de7_27.key ∧ validName check_9d14d03d1de7_27 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_9d14d03d1de7_27.category = .yes ∧
      e.testFact e.objectId check_9d14d03d1de7_27.qualifier = .yes :=
  fits_iff check_9d14d03d1de7_27 e
example : tests check_9d14d03d1de7_27 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第二条（节选）　股份合作制企业是指股东按照协议，各自以货币、实物、技术等作为股份投入，兼有合作制与股份制特点、实行劳动合作与资本合作相结合的集体经济组织。
同版术语与属类核对
-/
def check_76c98eb6d021_2 : Rule :=
  ⟨"76c98eb6d021_2", "股份合作制企业", none, "股东按照协议，各自以货币、实物、技术等作为股份投入，兼有合作制与股份制特点、实行劳动合作与资本合作相结合", "集体经济组织"⟩
theorem rule_76c98eb6d021_2 (e : Evidence) :
    review check_76c98eb6d021_2 e = .fits ↔ e.key = check_76c98eb6d021_2.key ∧ validName check_76c98eb6d021_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_76c98eb6d021_2.category = .yes ∧
      e.testFact e.objectId check_76c98eb6d021_2.qualifier = .yes :=
  fits_iff check_76c98eb6d021_2 e
example : tests check_76c98eb6d021_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
