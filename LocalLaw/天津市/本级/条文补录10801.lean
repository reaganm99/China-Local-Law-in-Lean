import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
原文节选
第三条（节选）　归侨是指回国定居的华侨。
同版术语与属类核对
-/
def check_c74f1b2cd4e7_3 : Rule :=
  ⟨"c74f1b2cd4e7_3", "归侨", none, "回国定居", "华侨"⟩
theorem rule_c74f1b2cd4e7_3 (e : Evidence) :
    review check_c74f1b2cd4e7_3 e = .fits ↔ e.key = check_c74f1b2cd4e7_3.key ∧ validName check_c74f1b2cd4e7_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_c74f1b2cd4e7_3.category = .yes ∧
      e.testFact e.objectId check_c74f1b2cd4e7_3.qualifier = .yes :=
  fits_iff check_c74f1b2cd4e7_3 e
example : tests check_c74f1b2cd4e7_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第三十八条（节选）　前期物业管理是指在业主大会成立前，开发建设单位委托物业服务企业进行物业管理服务的活动。
同版术语与属类核对
-/
def check_d020bc3e5b24_38 : Rule :=
  ⟨"d020bc3e5b24_38", "前期物业管理", none, "在业主大会成立前，开发建设单位委托物业服务企业进行物业管理服务", "活动"⟩
theorem rule_d020bc3e5b24_38 (e : Evidence) :
    review check_d020bc3e5b24_38 e = .fits ↔ e.key = check_d020bc3e5b24_38.key ∧ validName check_d020bc3e5b24_38 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_d020bc3e5b24_38.category = .yes ∧
      e.testFact e.objectId check_d020bc3e5b24_38.qualifier = .yes :=
  fits_iff check_d020bc3e5b24_38 e
example : tests check_d020bc3e5b24_38 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第九条（节选）　公共信用信息是指国家机关、法律法规授权的具有管理公共事务职能的组织、群团组织以及公共服务企业事业单位等公共信用信息提供单位，在依法履行职责、提供服务过程中产生或者获取的信用信息。
同版术语与属类核对
-/
def check_3f085cebdfae_9 : Rule :=
  ⟨"3f085cebdfae_9", "公共信用信息", none, "国家机关、法律法规授权的具有管理公共事务职能的组织、群团组织以及公共服务企业事业单位等公共信用信息提供单位，在依法履行职责、提供服务过程中产生或者获取", "信用信息"⟩
theorem rule_3f085cebdfae_9 (e : Evidence) :
    review check_3f085cebdfae_9 e = .fits ↔ e.key = check_3f085cebdfae_9.key ∧ validName check_3f085cebdfae_9 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_3f085cebdfae_9.category = .yes ∧
      e.testFact e.objectId check_3f085cebdfae_9.qualifier = .yes :=
  fits_iff check_3f085cebdfae_9 e
example : tests check_3f085cebdfae_9 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
