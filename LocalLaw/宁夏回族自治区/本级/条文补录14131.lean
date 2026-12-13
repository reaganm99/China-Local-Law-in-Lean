import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区农村集体经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ac1507a35
原文节选
第二条（节选）　本条例所称农村集体经济承包合同（以下简称承包合同），是指农村集体经济组织或者村民委员会与承包者之间为确立双方在生产、经营和分配过程中的权利义务关系而订立的书面协议。
同版术语及简称与属类核对
-/
def check_5a3e4f3f5065_2 : Rule :=
  ⟨"5a3e4f3f5065_2", "农村集体经济承包合同", some "承包合同", "农村集体经济组织或者村民委员会与承包者之间为确立双方在生产、经营和分配过程中的权利义务关系而订立", "书面协议"⟩
theorem rule_5a3e4f3f5065_2 (e : Evidence) :
    review check_5a3e4f3f5065_2 e = .fits ↔ e.key = check_5a3e4f3f5065_2.key ∧ validName check_5a3e4f3f5065_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_5a3e4f3f5065_2.category = .yes ∧
      e.testFact e.objectId check_5a3e4f3f5065_2.qualifier = .yes :=
  fits_iff check_5a3e4f3f5065_2 e
example : tests check_5a3e4f3f5065_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .fits] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第十四条（节选）　房地产开发，是指房地产开发企业在依法取得的房地产开发项目用地上进行基础设施建设、房屋建设的行为。
同版术语与属类核对
-/
def check_e556c6cd0450_14 : Rule :=
  ⟨"e556c6cd0450_14", "房地产开发", none, "房地产开发企业在依法取得的房地产开发项目用地上进行基础设施建设、房屋建设", "行为"⟩
theorem rule_e556c6cd0450_14 (e : Evidence) :
    review check_e556c6cd0450_14 e = .fits ↔ e.key = check_e556c6cd0450_14.key ∧ validName check_e556c6cd0450_14 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_e556c6cd0450_14.category = .yes ∧
      e.testFact e.objectId check_e556c6cd0450_14.qualifier = .yes :=
  fits_iff check_e556c6cd0450_14 e
example : tests check_e556c6cd0450_14 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第二十六条（节选）　房地产经营，是指房地产开发企业将其开发的房地产开发项目或者商品房依法转让或者销售、出租给他人的行为。
同版术语与属类核对
-/
def check_e556c6cd0450_26 : Rule :=
  ⟨"e556c6cd0450_26", "房地产经营", none, "房地产开发企业将其开发的房地产开发项目或者商品房依法转让或者销售、出租给他人", "行为"⟩
theorem rule_e556c6cd0450_26 (e : Evidence) :
    review check_e556c6cd0450_26 e = .fits ↔ e.key = check_e556c6cd0450_26.key ∧ validName check_e556c6cd0450_26 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_e556c6cd0450_26.category = .yes ∧
      e.testFact e.objectId check_e556c6cd0450_26.qualifier = .yes :=
  fits_iff check_e556c6cd0450_26 e
example : tests check_e556c6cd0450_26 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第五十四条（节选）　邮运车辆，是指带有邮政专用标志的提供邮政普遍服务的运递邮件的专用车辆。
同版术语与属类核对
-/
def check_4014c059d9c5_54 : Rule :=
  ⟨"4014c059d9c5_54", "邮运车辆", none, "带有邮政专用标志的提供邮政普遍服务的运递邮件", "专用车辆"⟩
theorem rule_4014c059d9c5_54 (e : Evidence) :
    review check_4014c059d9c5_54 e = .fits ↔ e.key = check_4014c059d9c5_54.key ∧ validName check_4014c059d9c5_54 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_4014c059d9c5_54.category = .yes ∧
      e.testFact e.objectId check_4014c059d9c5_54.qualifier = .yes :=
  fits_iff check_4014c059d9c5_54 e
example : tests check_4014c059d9c5_54 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
