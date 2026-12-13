import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第二条（节选）　本条例所称商品交易市场（以下简称市场），是指有固定的交易场地、设施，有若干经营者进场经营，对生产资料、生活资料实行集中、公开、现货交易的场所。
同版术语及简称与属类核对
-/
def check_a240eddbb710_2 : Rule :=
  ⟨"a240eddbb710_2", "商品交易市场", some "市场", "有固定的交易场地、设施，有若干经营者进场经营，对生产资料、生活资料实行集中、公开、现货交易", "场所"⟩
theorem rule_a240eddbb710_2 (e : Evidence) :
    review check_a240eddbb710_2 e = .fits ↔ e.key = check_a240eddbb710_2.key ∧ validName check_a240eddbb710_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_a240eddbb710_2.category = .yes ∧
      e.testFact e.objectId check_a240eddbb710_2.qualifier = .yes :=
  fits_iff check_a240eddbb710_2 e
example : tests check_a240eddbb710_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .fits] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第四十九条（节选）　古树是指树龄在一百年以上的树木。
同版术语与属类核对
-/
def check_3dc273cf44ae_49 : Rule :=
  ⟨"3dc273cf44ae_49", "古树", none, "树龄在一百年以上", "树木"⟩
theorem rule_3dc273cf44ae_49 (e : Evidence) :
    review check_3dc273cf44ae_49 e = .fits ↔ e.key = check_3dc273cf44ae_49.key ∧ validName check_3dc273cf44ae_49 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_3dc273cf44ae_49.category = .yes ∧
      e.testFact e.objectId check_3dc273cf44ae_49.qualifier = .yes :=
  fits_iff check_3dc273cf44ae_49 e
example : tests check_3dc273cf44ae_49 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第三条（节选）　本条例所称公共信用信息，是指国家机关以及法律、法规授权的具有管理公共事务职能的组织等在依法履行职责提供服务过程中产生或者获取的社会信用信息。
同版术语与属类核对
-/
def check_f33edbcd2fa9_3 : Rule :=
  ⟨"f33edbcd2fa9_3", "公共信用信息", none, "国家机关以及法律、法规授权的具有管理公共事务职能的组织等在依法履行职责提供服务过程中产生或者获取", "社会信用信息"⟩
theorem rule_f33edbcd2fa9_3 (e : Evidence) :
    review check_f33edbcd2fa9_3 e = .fits ↔ e.key = check_f33edbcd2fa9_3.key ∧ validName check_f33edbcd2fa9_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_f33edbcd2fa9_3.category = .yes ∧
      e.testFact e.objectId check_f33edbcd2fa9_3.qualifier = .yes :=
  fits_iff check_f33edbcd2fa9_3 e
example : tests check_f33edbcd2fa9_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
