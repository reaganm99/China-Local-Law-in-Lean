import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018552f9185029ab
原文节选
第三十一条（节选）　公共数据共享，是指政务部门、公共服务组织因履行法定职责或者提供公共服务需要，依法使用其他政务部门、公共服务组织的数据，或者向其他政务部门、公共服务组织提供数据的行为。
同版术语与属类核对
-/
def check_78b8edc354ce_31 : Rule :=
  ⟨"78b8edc354ce_31", "公共数据共享", none, "政务部门、公共服务组织因履行法定职责或者提供公共服务需要，依法使用其他政务部门、公共服务组织的数据，或者向其他政务部门、公共服务组织提供数据", "行为"⟩
theorem rule_78b8edc354ce_31 (e : Evidence) :
    review check_78b8edc354ce_31 e = .fits ↔ e.key = check_78b8edc354ce_31.key ∧ validName check_78b8edc354ce_31 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_78b8edc354ce_31.category = .yes ∧
      e.testFact e.objectId check_78b8edc354ce_31.qualifier = .yes :=
  fits_iff check_78b8edc354ce_31 e
example : tests check_78b8edc354ce_31 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《广西壮族自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a4740092c
原文节选
第四条（节选）　本办法所称农业技术推广机构，是指各级人民政府为推广农业技术设立的事业单位。
同版术语与属类核对
-/
def check_6397d64f1279_4 : Rule :=
  ⟨"6397d64f1279_4", "农业技术推广机构", none, "各级人民政府为推广农业技术设立", "事业单位"⟩
theorem rule_6397d64f1279_4 (e : Evidence) :
    review check_6397d64f1279_4 e = .fits ↔ e.key = check_6397d64f1279_4.key ∧ validName check_6397d64f1279_4 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_6397d64f1279_4.category = .yes ∧
      e.testFact e.objectId check_6397d64f1279_4.qualifier = .yes :=
  fits_iff check_6397d64f1279_4 e
example : tests check_6397d64f1279_4 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第三条（节选）　巴马盘阳河流域生态环境保护范围是指巴马盘阳河干流及其主要支流汇水面积内的区域。
同版术语与属类核对
-/
def check_43f787d9297f_3 : Rule :=
  ⟨"43f787d9297f_3", "巴马盘阳河流域生态环境保护范围", none, "巴马盘阳河干流及其主要支流汇水面积内", "区域"⟩
theorem rule_43f787d9297f_3 (e : Evidence) :
    review check_43f787d9297f_3 e = .fits ↔ e.key = check_43f787d9297f_3.key ∧ validName check_43f787d9297f_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_43f787d9297f_3.category = .yes ∧
      e.testFact e.objectId check_43f787d9297f_3.qualifier = .yes :=
  fits_iff check_43f787d9297f_3 e
example : tests check_43f787d9297f_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第二条（节选）　本条例所称小餐饮，是指有固定经营门店或者在有形市场内有固定经营场地，经营条件简单、从业人员少，未达到办理食品经营许可证要求，从事餐饮服务的经营者。
同版术语与属类核对
-/
def check_a5651f64cedf_2 : Rule :=
  ⟨"a5651f64cedf_2", "小餐饮", none, "有固定经营门店或者在有形市场内有固定经营场地，经营条件简单、从业人员少，未达到办理食品经营许可证要求，从事餐饮服务", "经营者"⟩
theorem rule_a5651f64cedf_2 (e : Evidence) :
    review check_a5651f64cedf_2 e = .fits ↔ e.key = check_a5651f64cedf_2.key ∧ validName check_a5651f64cedf_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_a5651f64cedf_2.category = .yes ∧
      e.testFact e.objectId check_a5651f64cedf_2.qualifier = .yes :=
  fits_iff check_a5651f64cedf_2 e
example : tests check_a5651f64cedf_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
