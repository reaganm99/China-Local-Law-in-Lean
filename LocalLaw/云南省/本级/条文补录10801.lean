import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第二条（节选）　本条例所称公共图书馆，是指向社会公众免费开放，收集、整理、保存文献信息并提供查询、借阅及相关服务，开展社会教育的公共文化设施。
同版术语与属类核对
-/
def check_3da02191aee0_2 : Rule :=
  ⟨"3da02191aee0_2", "公共图书馆", none, "向社会公众免费开放，收集、整理、保存文献信息并提供查询、借阅及相关服务，开展社会教育", "公共文化设施"⟩
theorem rule_3da02191aee0_2 (e : Evidence) :
    review check_3da02191aee0_2 e = .fits ↔ e.key = check_3da02191aee0_2.key ∧ validName check_3da02191aee0_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_3da02191aee0_2.category = .yes ∧
      e.testFact e.objectId check_3da02191aee0_2.qualifier = .yes :=
  fits_iff check_3da02191aee0_2 e
example : tests check_3da02191aee0_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第二条（节选）　归侨是指回国定居的华侨。
同版术语与属类核对
-/
def check_e50a3e8d0d6a_2 : Rule :=
  ⟨"e50a3e8d0d6a_2", "归侨", none, "回国定居", "华侨"⟩
theorem rule_e50a3e8d0d6a_2 (e : Evidence) :
    review check_e50a3e8d0d6a_2 e = .fits ↔ e.key = check_e50a3e8d0d6a_2.key ∧ validName check_e50a3e8d0d6a_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_e50a3e8d0d6a_2.category = .yes ∧
      e.testFact e.objectId check_e50a3e8d0d6a_2.qualifier = .yes :=
  fits_iff check_e50a3e8d0d6a_2 e
example : tests check_e50a3e8d0d6a_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第三条（节选）　本条例所称抗旱，是指采取工程措施与非工程措施，预防、抗御干旱，减轻旱灾影响和损失的各种活动。
同版术语与属类核对
-/
def check_a6530fa5b52f_3 : Rule :=
  ⟨"a6530fa5b52f_3", "抗旱", none, "采取工程措施与非工程措施，预防、抗御干旱，减轻旱灾影响和损失", "各种活动"⟩
theorem rule_a6530fa5b52f_3 (e : Evidence) :
    review check_a6530fa5b52f_3 e = .fits ↔ e.key = check_a6530fa5b52f_3.key ∧ validName check_a6530fa5b52f_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_a6530fa5b52f_3.category = .yes ∧
      e.testFact e.objectId check_a6530fa5b52f_3.qualifier = .yes :=
  fits_iff check_a6530fa5b52f_3 e
example : tests check_a6530fa5b52f_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第三十八条（节选）　小型水电站是指装机容量5万千瓦以下的水电站。
同版术语与属类核对
-/
def check_9b95c1a0a03f_38 : Rule :=
  ⟨"9b95c1a0a03f_38", "小型水电站", none, "装机容量5万千瓦以下", "水电站"⟩
theorem rule_9b95c1a0a03f_38 (e : Evidence) :
    review check_9b95c1a0a03f_38 e = .fits ↔ e.key = check_9b95c1a0a03f_38.key ∧ validName check_9b95c1a0a03f_38 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_9b95c1a0a03f_38.category = .yes ∧
      e.testFact e.objectId check_9b95c1a0a03f_38.qualifier = .yes :=
  fits_iff check_9b95c1a0a03f_38 e
example : tests check_9b95c1a0a03f_38 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第六十三条（节选）　公共信用信息是指国家机关和法律、法规授权的具有管理公共事务职能的组织等公共信用信息提供单位，在履行法定职责、提供公共服务过程中产生和获取的社会信用信息。
同版术语与属类核对
-/
def check_646339c1cae0_63 : Rule :=
  ⟨"646339c1cae0_63", "公共信用信息", none, "国家机关和法律、法规授权的具有管理公共事务职能的组织等公共信用信息提供单位，在履行法定职责、提供公共服务过程中产生和获取", "社会信用信息"⟩
theorem rule_646339c1cae0_63 (e : Evidence) :
    review check_646339c1cae0_63 e = .fits ↔ e.key = check_646339c1cae0_63.key ∧ validName check_646339c1cae0_63 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_646339c1cae0_63.category = .yes ∧
      e.testFact e.objectId check_646339c1cae0_63.qualifier = .yes :=
  fits_iff check_646339c1cae0_63 e
example : tests check_646339c1cae0_63 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
