import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第八条（节选）　土地使用权出让是指国家以土地所有者的身份将土地使用权在一定年限内让与土地使用者，并由土地使用者向国家支付土地使用权出让金的行为。
同版术语与属类核对
-/
def check_169e13b00238_8 : Rule :=
  ⟨"169e13b00238_8", "土地使用权出让", none, "国家以土地所有者的身份将土地使用权在一定年限内让与土地使用者，并由土地使用者向国家支付土地使用权出让金", "行为"⟩
theorem rule_169e13b00238_8 (e : Evidence) :
    review check_169e13b00238_8 e = .fits ↔ e.key = check_169e13b00238_8.key ∧ validName check_169e13b00238_8 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_169e13b00238_8.category = .yes ∧
      e.testFact e.objectId check_169e13b00238_8.qualifier = .yes :=
  fits_iff check_169e13b00238_8 e
example : tests check_169e13b00238_8 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第三十二条（节选）　土地使用权出租是指土地使用者作为出租人将土地使用权随同地上建筑物、其他附着物租赁给承租人使用，由承租人向出租人支付租金的行为。
同版术语与属类核对
-/
def check_169e13b00238_32 : Rule :=
  ⟨"169e13b00238_32", "土地使用权出租", none, "土地使用者作为出租人将土地使用权随同地上建筑物、其他附着物租赁给承租人使用，由承租人向出租人支付租金", "行为"⟩
theorem rule_169e13b00238_32 (e : Evidence) :
    review check_169e13b00238_32 e = .fits ↔ e.key = check_169e13b00238_32.key ∧ validName check_169e13b00238_32 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_169e13b00238_32.category = .yes ∧
      e.testFact e.objectId check_169e13b00238_32.qualifier = .yes :=
  fits_iff check_169e13b00238_32 e
example : tests check_169e13b00238_32 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文节选
第二条（节选）　归侨是指回国定居的华侨。
同版术语与属类核对
-/
def check_89606e9ec8ea_2 : Rule :=
  ⟨"89606e9ec8ea_2", "归侨", none, "回国定居", "华侨"⟩
theorem rule_89606e9ec8ea_2 (e : Evidence) :
    review check_89606e9ec8ea_2 e = .fits ↔ e.key = check_89606e9ec8ea_2.key ∧ validName check_89606e9ec8ea_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_89606e9ec8ea_2.category = .yes ∧
      e.testFact e.objectId check_89606e9ec8ea_2.qualifier = .yes :=
  fits_iff check_89606e9ec8ea_2 e
example : tests check_89606e9ec8ea_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第九条（节选）　有线广播电视站是指接收、传送广播电台、电视台节目并可自办广播节目的机构。
同版术语与属类核对
-/
def check_ea0cb3dc4372_9 : Rule :=
  ⟨"ea0cb3dc4372_9", "有线广播电视站", none, "接收、传送广播电台、电视台节目并可自办广播节目", "机构"⟩
theorem rule_ea0cb3dc4372_9 (e : Evidence) :
    review check_ea0cb3dc4372_9 e = .fits ↔ e.key = check_ea0cb3dc4372_9.key ∧ validName check_ea0cb3dc4372_9 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_ea0cb3dc4372_9.category = .yes ∧
      e.testFact e.objectId check_ea0cb3dc4372_9.qualifier = .yes :=
  fits_iff check_ea0cb3dc4372_9 e
example : tests check_ea0cb3dc4372_9 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第四十九条（节选）　机场管理机构，是指经省人民政府认定的具有机场公共管理职能的机构。
同版术语与属类核对
-/
def check_4f52c375c26f_49 : Rule :=
  ⟨"4f52c375c26f_49", "机场管理机构", none, "经省人民政府认定的具有机场公共管理职能", "机构"⟩
theorem rule_4f52c375c26f_49 (e : Evidence) :
    review check_4f52c375c26f_49 e = .fits ↔ e.key = check_4f52c375c26f_49.key ∧ validName check_4f52c375c26f_49 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_4f52c375c26f_49.category = .yes ∧
      e.testFact e.objectId check_4f52c375c26f_49.qualifier = .yes :=
  fits_iff check_4f52c375c26f_49 e
example : tests check_4f52c375c26f_49 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第四十九条（节选）　信用服务机构是指依法设立，向社会提供信用产品和信用服务，从事信用评级、信用咨询管理、信用风险控制和信用数据服务等相关经营活动的专业服务机构。
同版术语与属类核对
-/
def check_d26d6050f7b1_49 : Rule :=
  ⟨"d26d6050f7b1_49", "信用服务机构", none, "依法设立，向社会提供信用产品和信用服务，从事信用评级、信用咨询管理、信用风险控制和信用数据服务等相关经营活动", "专业服务机构"⟩
theorem rule_d26d6050f7b1_49 (e : Evidence) :
    review check_d26d6050f7b1_49 e = .fits ↔ e.key = check_d26d6050f7b1_49.key ∧ validName check_d26d6050f7b1_49 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_d26d6050f7b1_49.category = .yes ∧
      e.testFact e.objectId check_d26d6050f7b1_49.qualifier = .yes :=
  fits_iff check_d26d6050f7b1_49 e
example : tests check_d26d6050f7b1_49 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
