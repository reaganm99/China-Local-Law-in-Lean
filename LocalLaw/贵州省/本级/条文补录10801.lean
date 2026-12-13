import LocalLaw.VersionTerms

/- 按档案版本和条号定位释义。仅在本条适用场景内，按全称或原文明列的简称核对同一对象。
末尾属类和限定语必须同属该对象。限定语的事实解释、例外和同名异义由外部核实。
本模型不把定义扩展到其他版本或其他法规。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.VersionTerms
open LocalLaw.Conditional (Fact)

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第三条（节选）　本条例所称优秀民族文化，是指具有重要历史、文化、社会等价值，体现民族团结和时代进步要求的各民族优秀传统文化。
同版术语与属类核对
-/
def check_e4d9db9a20ae_3 : Rule :=
  ⟨"e4d9db9a20ae_3", "优秀民族文化", none, "具有重要历史、文化、社会等价值，体现民族团结和时代进步要求", "各民族优秀传统文化"⟩
theorem rule_e4d9db9a20ae_3 (e : Evidence) :
    review check_e4d9db9a20ae_3 e = .fits ↔ e.key = check_e4d9db9a20ae_3.key ∧ validName check_e4d9db9a20ae_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_e4d9db9a20ae_3.category = .yes ∧
      e.testFact e.objectId check_e4d9db9a20ae_3.qualifier = .yes :=
  fits_iff check_e4d9db9a20ae_3 e
example : tests check_e4d9db9a20ae_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《贵州省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd675a3e69
原文节选
第二条（节选）　本条例所称农村集体经济组织（以下简称集体经济组织）是指乡、镇、村、组全体成员以生产资料集体所有形式组建的独立核算的经济组织。
同版术语及简称与属类核对
-/
def check_32375b969118_2 : Rule :=
  ⟨"32375b969118_2", "农村集体经济组织", some "集体经济组织", "乡、镇、村、组全体成员以生产资料集体所有形式组建的独立核算", "经济组织"⟩
theorem rule_32375b969118_2 (e : Evidence) :
    review check_32375b969118_2 e = .fits ↔ e.key = check_32375b969118_2.key ∧ validName check_32375b969118_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_32375b969118_2.category = .yes ∧
      e.testFact e.objectId check_32375b969118_2.qualifier = .yes :=
  fits_iff check_32375b969118_2 e
example : tests check_32375b969118_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .fits] := by rfl

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文节选
第三条（节选）　本条例所称受赠人，是指本省行政区域内依法成立的公益性社会团体、公益性非营利的事业单位。
同版术语与属类核对
-/
def check_003ff34e21d9_3 : Rule :=
  ⟨"003ff34e21d9_3", "受赠人", none, "本省行政区域内依法成立的公益性社会团体、公益性非营利", "事业单位"⟩
theorem rule_003ff34e21d9_3 (e : Evidence) :
    review check_003ff34e21d9_3 e = .fits ↔ e.key = check_003ff34e21d9_3.key ∧ validName check_003ff34e21d9_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_003ff34e21d9_3.category = .yes ∧
      e.testFact e.objectId check_003ff34e21d9_3.qualifier = .yes :=
  fits_iff check_003ff34e21d9_3 e
example : tests check_003ff34e21d9_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第三条（节选）　本条例所称大扶贫是指把脱贫攻坚作为头等大事和第一民生工程,统揽经济社会发展全局，构建政府、社会、市场协同推进和专项扶贫、行业扶贫、社会扶贫等多方力量、多种举措有机结合的大扶贫格局，争取国家和其他省（区、市）支持，动员和凝聚全社会力量广泛参与，通过政策、资金、人才、技术等资源，全力、全面帮助本省贫困地区和贫困人口增强发展能力，实现脱贫致富的活动。
同版术语与属类核对
-/
def check_fbfe4831ebdb_3 : Rule :=
  ⟨"fbfe4831ebdb_3", "大扶贫", none, "把脱贫攻坚作为头等大事和第一民生工程,统揽经济社会发展全局，构建政府、社会、市场协同推进和专项扶贫、行业扶贫、社会扶贫等多方力量、多种举措有机结合的大扶贫格局，争取国家和其他省（区、市）支持，动员和凝聚全社会力量广泛参与，通过政策、资金、人才、技术等资源，全力、全面帮助本省贫困地区和贫困人口增强发展能力，实现脱贫致富", "活动"⟩
theorem rule_fbfe4831ebdb_3 (e : Evidence) :
    review check_fbfe4831ebdb_3 e = .fits ↔ e.key = check_fbfe4831ebdb_3.key ∧ validName check_fbfe4831ebdb_3 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_fbfe4831ebdb_3.category = .yes ∧
      e.testFact e.objectId check_fbfe4831ebdb_3.qualifier = .yes :=
  fits_iff check_fbfe4831ebdb_3 e
example : tests check_fbfe4831ebdb_3 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第二条（节选）　归侨是指回国定居的华侨。
同版术语与属类核对
-/
def check_a0ab15c35129_2 : Rule :=
  ⟨"a0ab15c35129_2", "归侨", none, "回国定居", "华侨"⟩
theorem rule_a0ab15c35129_2 (e : Evidence) :
    review check_a0ab15c35129_2 e = .fits ↔ e.key = check_a0ab15c35129_2.key ∧ validName check_a0ab15c35129_2 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_a0ab15c35129_2.category = .yes ∧
      e.testFact e.objectId check_a0ab15c35129_2.qualifier = .yes :=
  fits_iff check_a0ab15c35129_2 e
example : tests check_a0ab15c35129_2 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第五十六条（节选）　本条例所称机场地区，是指根据城乡规划确定的机场专用区域。
同版术语与属类核对
-/
def check_c16980c9bd82_56 : Rule :=
  ⟨"c16980c9bd82_56", "机场地区", none, "根据城乡规划确定", "机场专用区域"⟩
theorem rule_c16980c9bd82_56 (e : Evidence) :
    review check_c16980c9bd82_56 e = .fits ↔ e.key = check_c16980c9bd82_56.key ∧ validName check_c16980c9bd82_56 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_c16980c9bd82_56.category = .yes ∧
      e.testFact e.objectId check_c16980c9bd82_56.qualifier = .yes :=
  fits_iff check_c16980c9bd82_56 e
example : tests check_c16980c9bd82_56 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第十条（节选）　公共信用信息是指国家机关、法律法规授权的具有管理公共事务职能的组织等公共信用信息提供单位，在依法履职、提供服务过程中产生、采集或者获取的社会信用信息。
同版术语与属类核对
-/
def check_12718b360098_10 : Rule :=
  ⟨"12718b360098_10", "公共信用信息", none, "国家机关、法律法规授权的具有管理公共事务职能的组织等公共信用信息提供单位，在依法履职、提供服务过程中产生、采集或者获取", "社会信用信息"⟩
theorem rule_12718b360098_10 (e : Evidence) :
    review check_12718b360098_10 e = .fits ↔ e.key = check_12718b360098_10.key ∧ validName check_12718b360098_10 e.query = true ∧
      e.scope = .yes ∧ e.testFact e.objectId check_12718b360098_10.category = .yes ∧
      e.testFact e.objectId check_12718b360098_10.qualifier = .yes :=
  fits_iff check_12718b360098_10 e
example : tests check_12718b360098_10 =
    [.fits, .otherEntry, .otherName, .outside, .pending, .otherCategory, .failsQualifier, .pending,
     .pending, .otherCategory, .failsQualifier, .failsQualifier, .otherName] := by rfl

end LocalLaw.Supplement
