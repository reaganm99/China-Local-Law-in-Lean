import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第四十一条（节选）　检测单位是指通过国家计量认证并取得相应的资质证书，接受有关单位或者个人委托，依据法律、法规和技术标准，从事工程质量检测的专业机构。
同版术语与属类核对
-/
def check_0fff5969e256_41 : Rule :=
  ⟨"0fff5969e256_41", "检测单位", none, "通过国家计量认证并取得相应的资质证书，接受有关单位或者个人委托，依据法律、法规和技术标准，从事工程质量检测", "专业机构"⟩
theorem rule_0fff5969e256_41 (e : Evidence) :
    review check_0fff5969e256_41 e = .fits ↔ e.key = check_0fff5969e256_41.key ∧ validName check_0fff5969e256_41 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_0fff5969e256_41.category = .yes ∧
      e.testFact e.objectId check_0fff5969e256_41.qualifier = .yes :=
  fits_iff check_0fff5969e256_41 e
example : tests check_0fff5969e256_41 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
