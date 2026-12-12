import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第十四条（节选）　鼓励企业和其他组织依法设立信用担保机构，为实施专利技术提供以融资担保为主的信用担保。
单项政策用词核对
-/
def check_f7f5119d8a14_14 : Rule :=
  ⟨"", "企业和其他组织依法设立信用担保机构，为实施专利技术提供以融资担保为主的信用担保", .encourage, none⟩
theorem rule_f7f5119d8a14_14 (e : Evidence) (t : Term) :
    review check_f7f5119d8a14_14 e t = .stated ↔
    e.applies check_f7f5119d8a14_14 = .yes ∧ e.matchesTopic check_f7f5119d8a14_14 = .yes ∧
    (t = check_f7f5119d8a14_14.main ∨ check_f7f5119d8a14_14.paired = some t) :=
  stated_iff check_f7f5119d8a14_14 e t
example : tests check_f7f5119d8a14_14 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第十条（节选）　提倡用人单位通过金融机构按月支付劳动者工资。
单项政策用词核对
-/
def check_0abbfd823baa_10 : Rule :=
  ⟨"", "用人单位通过金融机构按月支付劳动者工资", .promote, none⟩
theorem rule_0abbfd823baa_10 (e : Evidence) (t : Term) :
    review check_0abbfd823baa_10 e t = .stated ↔
    e.applies check_0abbfd823baa_10 = .yes ∧ e.matchesTopic check_0abbfd823baa_10 = .yes ∧
    (t = check_0abbfd823baa_10.main ∨ check_0abbfd823baa_10.paired = some t) :=
  stated_iff check_0abbfd823baa_10 e t
example : tests check_0abbfd823baa_10 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第四十三条（节选）　鼓励司法鉴定机构和司法鉴定人加入司法鉴定行业协会。
单项政策用词核对
-/
def check_081fce7e2528_43 : Rule :=
  ⟨"", "司法鉴定机构和司法鉴定人加入司法鉴定行业协会", .encourage, none⟩
theorem rule_081fce7e2528_43 (e : Evidence) (t : Term) :
    review check_081fce7e2528_43 e t = .stated ↔
    e.applies check_081fce7e2528_43 = .yes ∧ e.matchesTopic check_081fce7e2528_43 = .yes ∧
    (t = check_081fce7e2528_43.main ∨ check_081fce7e2528_43.paired = some t) :=
  stated_iff check_081fce7e2528_43 e t
example : tests check_081fce7e2528_43 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第三十条（节选）　支持在自由贸易试验区、金融改革创新试验区等有条件的区域建立金融法庭，推动建立调解、仲裁、诉讼有序衔接的多元化金融纠纷解决机制，维护金融市场秩序。
单项政策用词核对
-/
def check_7c3dff007c0a_30 : Rule :=
  ⟨"", "在自由贸易试验区、金融改革创新试验区等有条件的区域建立金融法庭，推动建立调解、仲裁、诉讼有序衔接的多元化金融纠纷解决机制，维护金融市场秩序", .support, none⟩
theorem rule_7c3dff007c0a_30 (e : Evidence) (t : Term) :
    review check_7c3dff007c0a_30 e t = .stated ↔
    e.applies check_7c3dff007c0a_30 = .yes ∧ e.matchesTopic check_7c3dff007c0a_30 = .yes ∧
    (t = check_7c3dff007c0a_30.main ∨ check_7c3dff007c0a_30.paired = some t) :=
  stated_iff check_7c3dff007c0a_30 e t
example : tests check_7c3dff007c0a_30 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第三十一条（节选）　鼓励中小企业按照市场需求创新技术、产品、工艺、管理和商业模式等，引导中小企业向专业化、精细化、特色化、新颖化发展，培育具有成长性的中小企业。
单项政策用词核对
-/
def check_4bdb5d66fb2b_31 : Rule :=
  ⟨"", "中小企业按照市场需求创新技术、产品、工艺、管理和商业模式等，引导中小企业向专业化、精细化、特色化、新颖化发展，培育具有成长性的中小企业", .encourage, none⟩
theorem rule_4bdb5d66fb2b_31 (e : Evidence) (t : Term) :
    review check_4bdb5d66fb2b_31 e t = .stated ↔
    e.applies check_4bdb5d66fb2b_31 = .yes ∧ e.matchesTopic check_4bdb5d66fb2b_31 = .yes ∧
    (t = check_4bdb5d66fb2b_31.main ∨ check_4bdb5d66fb2b_31.paired = some t) :=
  stated_iff check_4bdb5d66fb2b_31 e t
example : tests check_4bdb5d66fb2b_31 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第二十二条（节选）　提倡母乳喂养。
单项政策用词核对
-/
def check_9bcc500c60e1_22 : Rule :=
  ⟨"", "母乳喂养", .promote, none⟩
theorem rule_9bcc500c60e1_22 (e : Evidence) (t : Term) :
    review check_9bcc500c60e1_22 e t = .stated ↔
    e.applies check_9bcc500c60e1_22 = .yes ∧ e.matchesTopic check_9bcc500c60e1_22 = .yes ∧
    (t = check_9bcc500c60e1_22.main ∨ check_9bcc500c60e1_22.paired = some t) :=
  stated_iff check_9bcc500c60e1_22 e t
example : tests check_9bcc500c60e1_22 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第三十八条（节选）　鼓励公众聚集场所以外的人员密集场所配置必要的安全疏散辅助器材。
单项政策用词核对
-/
def check_a983eb2c3aed_38 : Rule :=
  ⟨"", "公众聚集场所以外的人员密集场所配置必要的安全疏散辅助器材", .encourage, none⟩
theorem rule_a983eb2c3aed_38 (e : Evidence) (t : Term) :
    review check_a983eb2c3aed_38 e t = .stated ↔
    e.applies check_a983eb2c3aed_38 = .yes ∧ e.matchesTopic check_a983eb2c3aed_38 = .yes ∧
    (t = check_a983eb2c3aed_38.main ∨ check_a983eb2c3aed_38.paired = some t) :=
  stated_iff check_a983eb2c3aed_38 e t
example : tests check_a983eb2c3aed_38 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第四十六条（节选）　鼓励符合条件的社区党组织成员、居民委员会或者村民委员会委员通过法定程序兼任业主委员会成员；
单项政策用词核对
-/
def check_8fbd45f5ed53_46 : Rule :=
  ⟨"", "符合条件的社区党组织成员、居民委员会或者村民委员会委员通过法定程序兼任业主委员会成员", .encourage, none⟩
theorem rule_8fbd45f5ed53_46 (e : Evidence) (t : Term) :
    review check_8fbd45f5ed53_46 e t = .stated ↔
    e.applies check_8fbd45f5ed53_46 = .yes ∧ e.matchesTopic check_8fbd45f5ed53_46 = .yes ∧
    (t = check_8fbd45f5ed53_46.main ∨ check_8fbd45f5ed53_46.paired = some t) :=
  stated_iff check_8fbd45f5ed53_46 e t
example : tests check_8fbd45f5ed53_46 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第四十二条（节选）　鼓励企业和其他组织依法设立信用担保机构，为实施高新技术产业发展项目和高新技术企业提供以融资担保为主的信用担保。
单项政策用词核对
-/
def check_28b65dc24aef_42 : Rule :=
  ⟨"", "企业和其他组织依法设立信用担保机构，为实施高新技术产业发展项目和高新技术企业提供以融资担保为主的信用担保", .encourage, none⟩
theorem rule_28b65dc24aef_42 (e : Evidence) (t : Term) :
    review check_28b65dc24aef_42 e t = .stated ↔
    e.applies check_28b65dc24aef_42 = .yes ∧ e.matchesTopic check_28b65dc24aef_42 = .yes ∧
    (t = check_28b65dc24aef_42.main ∨ check_28b65dc24aef_42.paired = some t) :=
  stated_iff check_28b65dc24aef_42 e t
example : tests check_28b65dc24aef_42 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
