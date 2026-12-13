import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第五十一条（节选）　专用停车场，是指城市道路外，供本单位、本住宅小区或者其他特定人群停放机动车的场所。
同版术语与属类核对
-/
def check_70263bde4585_51 : Rule :=
  ⟨"70263bde4585_51", "专用停车场", none, "城市道路外，供本单位、本住宅小区或者其他特定人群停放机动车", "场所"⟩
theorem rule_70263bde4585_51 (e : Evidence) :
    review check_70263bde4585_51 e = .fits ↔ e.key = check_70263bde4585_51.key ∧ validName check_70263bde4585_51 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_70263bde4585_51.category = .yes ∧
      e.testFact e.objectId check_70263bde4585_51.qualifier = .yes :=
  fits_iff check_70263bde4585_51 e
example : tests check_70263bde4585_51 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第十三条（节选）　前期物业服务是指建设单位通过招标或者协议方式选聘物业服务人，在物业服务区域内进行的物业服务活动。
同版术语与属类核对
-/
def check_653562bb8a03_13 : Rule :=
  ⟨"653562bb8a03_13", "前期物业服务", none, "建设单位通过招标或者协议方式选聘物业服务人，在物业服务区域内进行", "物业服务活动"⟩
theorem rule_653562bb8a03_13 (e : Evidence) :
    review check_653562bb8a03_13 e = .fits ↔ e.key = check_653562bb8a03_13.key ∧ validName check_653562bb8a03_13 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_653562bb8a03_13.category = .yes ∧
      e.testFact e.objectId check_653562bb8a03_13.qualifier = .yes :=
  fits_iff check_653562bb8a03_13 e
example : tests check_653562bb8a03_13 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
