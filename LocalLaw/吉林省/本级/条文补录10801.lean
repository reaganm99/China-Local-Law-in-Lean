import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第二条（节选）　农村集体经济组织承包合同（以下简称承包合同），是指集体经济组织与承包者在实行承包经营活动中，明确双方在生产、经营和分配中的权利、义务关系依法达成的协议。
同版术语及简称与属类核对
-/
def check_4d9ebb1a4ac5_2 : Rule :=
  ⟨"4d9ebb1a4ac5_2", "农村集体经济组织承包合同", some "承包合同", "集体经济组织与承包者在实行承包经营活动中，明确双方在生产、经营和分配中的权利、义务关系依法达成", "协议"⟩
theorem rule_4d9ebb1a4ac5_2 (e : Evidence) :
    review check_4d9ebb1a4ac5_2 e = .fits ↔ e.key = check_4d9ebb1a4ac5_2.key ∧ validName check_4d9ebb1a4ac5_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_4d9ebb1a4ac5_2.category = .yes ∧
      e.testFact e.objectId check_4d9ebb1a4ac5_2.qualifier = .yes :=
  fits_iff check_4d9ebb1a4ac5_2 e
example : tests check_4d9ebb1a4ac5_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .fits] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第三条（节选）　本条例所称农村集体经济组织（以下简称集体经济组织）是指乡、村、社农民以生产资料集体所有的形式组成的独立核算的经济组织。
同版术语及简称与属类核对
-/
def check_4837add5bd72_3 : Rule :=
  ⟨"4837add5bd72_3", "农村集体经济组织", some "集体经济组织", "乡、村、社农民以生产资料集体所有的形式组成的独立核算", "经济组织"⟩
theorem rule_4837add5bd72_3 (e : Evidence) :
    review check_4837add5bd72_3 e = .fits ↔ e.key = check_4837add5bd72_3.key ∧ validName check_4837add5bd72_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_4837add5bd72_3.category = .yes ∧
      e.testFact e.objectId check_4837add5bd72_3.qualifier = .yes :=
  fits_iff check_4837add5bd72_3 e
example : tests check_4837add5bd72_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .fits] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第二十一条（节选）　公共数据是指行政机关、公共企事业单位在依法履行职责或者提供公共服务过程中，采集或者产生的各类数据。
同版术语与属类核对
-/
def check_d64efb7df639_21 : Rule :=
  ⟨"d64efb7df639_21", "公共数据", none, "行政机关、公共企事业单位在依法履行职责或者提供公共服务过程中，采集或者产生", "各类数据"⟩
theorem rule_d64efb7df639_21 (e : Evidence) :
    review check_d64efb7df639_21 e = .fits ↔ e.key = check_d64efb7df639_21.key ∧ validName check_d64efb7df639_21 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_d64efb7df639_21.category = .yes ∧
      e.testFact e.objectId check_d64efb7df639_21.qualifier = .yes :=
  fits_iff check_d64efb7df639_21 e
example : tests check_d64efb7df639_21 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
