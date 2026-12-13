import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《宁波市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
原文节选
第三条（节选）　法制宣传教育是指通过多种形式传播普及宪法、法律和法规的基本知识，增强公民的法律意识，培养公民自觉尊法守法的行为习惯，推进国家机关、社会团体、企事业单位和其他组织依法行政、依法管理和公正司法，形成崇尚法律、遵守法律、依法办事的社会氛围的活动。
同版术语与属类核对
-/
def check_ad434c1bc0a2_3 : Rule :=
  ⟨"ad434c1bc0a2_3", "法制宣传教育", none, "通过多种形式传播普及宪法、法律和法规的基本知识，增强公民的法律意识，培养公民自觉尊法守法的行为习惯，推进国家机关、社会团体、企事业单位和其他组织依法行政、依法管理和公正司法，形成崇尚法律、遵守法律、依法办事的社会氛围", "活动"⟩
theorem rule_ad434c1bc0a2_3 (e : Evidence) :
    review check_ad434c1bc0a2_3 e = .fits ↔ e.key = check_ad434c1bc0a2_3.key ∧ validName check_ad434c1bc0a2_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_ad434c1bc0a2_3.category = .yes ∧
      e.testFact e.objectId check_ad434c1bc0a2_3.qualifier = .yes :=
  fits_iff check_ad434c1bc0a2_3 e
example : tests check_ad434c1bc0a2_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
