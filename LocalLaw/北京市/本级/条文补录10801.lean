import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第二条（节选）　本条例所称信访，是指公民、法人或者其他组织采用书信、电子邮件、传真、电话、走访等形式，向本市国家机关反映情况，提出建议、意见或者投诉请求，依法由有关国家机关处理的活动。
同版术语与属类核对
-/
def check_dc11849470fc_2 : Rule :=
  ⟨"dc11849470fc_2", "信访", none, "公民、法人或者其他组织采用书信、电子邮件、传真、电话、走访等形式，向本市国家机关反映情况，提出建议、意见或者投诉请求，依法由有关国家机关处理", "活动"⟩
theorem rule_dc11849470fc_2 (e : Evidence) :
    review check_dc11849470fc_2 e = .fits ↔ e.key = check_dc11849470fc_2.key ∧ validName check_dc11849470fc_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_dc11849470fc_2.category = .yes ∧
      e.testFact e.objectId check_dc11849470fc_2.qualifier = .yes :=
  fits_iff check_dc11849470fc_2 e
example : tests check_dc11849470fc_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《北京市小规模食品生产经营管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943
原文节选
第三条（节选）　食品摊贩，是指无固定经营场所，从事食品（含食用农产品）销售或者食品现场制售的个人。
同版术语与属类核对
-/
def check_02061cc0a627_3 : Rule :=
  ⟨"02061cc0a627_3", "食品摊贩", none, "无固定经营场所，从事食品（含食用农产品）销售或者食品现场制售", "个人"⟩
theorem rule_02061cc0a627_3 (e : Evidence) :
    review check_02061cc0a627_3 e = .fits ↔ e.key = check_02061cc0a627_3.key ∧ validName check_02061cc0a627_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_02061cc0a627_3.category = .yes ∧
      e.testFact e.objectId check_02061cc0a627_3.qualifier = .yes :=
  fits_iff check_02061cc0a627_3 e
example : tests check_02061cc0a627_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第七条（节选）　本条例所称集体协商代表（以下简称协商代表）是指按照法定程序产生并有权代表本方利益进行集体协商的人员。
同版术语及简称与属类核对
-/
def check_6c4a53bd9021_7 : Rule :=
  ⟨"6c4a53bd9021_7", "集体协商代表", some "协商代表", "按照法定程序产生并有权代表本方利益进行集体协商", "人员"⟩
theorem rule_6c4a53bd9021_7 (e : Evidence) :
    review check_6c4a53bd9021_7 e = .fits ↔ e.key = check_6c4a53bd9021_7.key ∧ validName check_6c4a53bd9021_7 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_6c4a53bd9021_7.category = .yes ∧
      e.testFact e.objectId check_6c4a53bd9021_7.qualifier = .yes :=
  fits_iff check_6c4a53bd9021_7 e
example : tests check_6c4a53bd9021_7 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .fits] := by rfl

end LocalLaw.Supplement
