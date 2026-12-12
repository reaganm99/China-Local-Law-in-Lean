import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第十九条（节选）　鼓励具有党员、人大代表、政协委员、退休公职身份或者具有财会、管理、法律等工作经验的业主参加业主委员会选举或者担任业主委员会的专职工作人员。
鼓励事项
-/
def check_d79d5dd38fd4_19 : Rule := ⟨.encourage, "", none, "具有党员、人大代表、政协委员、退休公职身份或者具有财会、管理、法律等工作经验的业主参加业主委员会选举或者担任业主委员会的专职工作人员"⟩
theorem rule_d79d5dd38fd4_19 (e : Evidence) (c : Claim) :
    review check_d79d5dd38fd4_19 e c = .matchesText ↔ applies check_d79d5dd38fd4_19 e c :=
  matches_iff check_d79d5dd38fd4_19 e c
example : tests check_d79d5dd38fd4_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第二十九条（节选）　鼓励和支持具有党员身份的业主成为物业管理委员会成员。
鼓励与支持事项
-/
def check_d79d5dd38fd4_29 : Rule := ⟨.both, "", none, "具有党员身份的业主成为物业管理委员会成员"⟩
theorem rule_d79d5dd38fd4_29 (e : Evidence) (c : Claim) :
    review check_d79d5dd38fd4_29 e c = .matchesText ↔ applies check_d79d5dd38fd4_29 e c :=
  matches_iff check_d79d5dd38fd4_29 e c
example : tests check_d79d5dd38fd4_29 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第二十五条（节选）　鼓励支持物业服务人探索开展物业服务和养老服务相结合的居家社区养老服务。
鼓励与支持事项
-/
def check_cb2e96c044b7_25 : Rule := ⟨.both, "", none, "物业服务人探索开展物业服务和养老服务相结合的居家社区养老服务"⟩
theorem rule_cb2e96c044b7_25 (e : Evidence) (c : Claim) :
    review check_cb2e96c044b7_25 e c = .matchesText ↔ applies check_cb2e96c044b7_25 e c :=
  matches_iff check_cb2e96c044b7_25 e c
example : tests check_cb2e96c044b7_25 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第三十条（节选）　支持助浴服务相关产品研发；
支持事项
-/
def check_cb2e96c044b7_30 : Rule := ⟨.support, "", none, "助浴服务相关产品研发"⟩
theorem rule_cb2e96c044b7_30 (e : Evidence) (c : Claim) :
    review check_cb2e96c044b7_30 e c = .matchesText ↔ applies check_cb2e96c044b7_30 e c :=
  matches_iff check_cb2e96c044b7_30 e c
example : tests check_cb2e96c044b7_30 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第三十一条（节选）　支持家政企业开发被褥清洗、收纳整理、消毒除尘等适合老年人需求的保洁服务产品；
支持事项
-/
def check_cb2e96c044b7_31 : Rule := ⟨.support, "", none, "家政企业开发被褥清洗、收纳整理、消毒除尘等适合老年人需求的保洁服务产品"⟩
theorem rule_cb2e96c044b7_31 (e : Evidence) (c : Claim) :
    review check_cb2e96c044b7_31 e c = .matchesText ↔ applies check_cb2e96c044b7_31 e c :=
  matches_iff check_cb2e96c044b7_31 e c
example : tests check_cb2e96c044b7_31 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第六十三条（节选）　支持保险机构开发和推广适合居家社区机构等多样化护理需求的商业长期护理保险产品。
支持事项
-/
def check_cb2e96c044b7_63 : Rule := ⟨.support, "", none, "保险机构开发和推广适合居家社区机构等多样化护理需求的商业长期护理保险产品"⟩
theorem rule_cb2e96c044b7_63 (e : Evidence) (c : Claim) :
    review check_cb2e96c044b7_63 e c = .matchesText ↔ applies check_cb2e96c044b7_63 e c :=
  matches_iff check_cb2e96c044b7_63 e c
example : tests check_cb2e96c044b7_63 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第六十八条（节选）　鼓励低龄健康老年人为高龄、失能或者部分失能、重病、独居、计划生育特殊家庭以及农村留守老年人提供服务。
鼓励事项
-/
def check_cb2e96c044b7_68 : Rule := ⟨.encourage, "", none, "低龄健康老年人为高龄、失能或者部分失能、重病、独居、计划生育特殊家庭以及农村留守老年人提供服务"⟩
theorem rule_cb2e96c044b7_68 (e : Evidence) (c : Claim) :
    review check_cb2e96c044b7_68 e c = .matchesText ↔ applies check_cb2e96c044b7_68 e c :=
  matches_iff check_cb2e96c044b7_68 e c
example : tests check_cb2e96c044b7_68 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市市场主体服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d
原文节选
第十二条（节选）　支持知识产权公益性服务机构为市场主体开展海外纠纷应对提供指导服务。
支持事项
-/
def check_72e00d8bb50e_12 : Rule := ⟨.support, "", none, "知识产权公益性服务机构为市场主体开展海外纠纷应对提供指导服务"⟩
theorem rule_72e00d8bb50e_12 (e : Evidence) (c : Claim) :
    review check_72e00d8bb50e_12 e c = .matchesText ↔ applies check_72e00d8bb50e_12 e c :=
  matches_iff check_72e00d8bb50e_12 e c
example : tests check_72e00d8bb50e_12 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f90972df02f4
原文节选
第三条（节选）　鼓励社会资本参与广府菜传承发展与产业促进；
鼓励事项
-/
def check_f4ce1ba99966_3 : Rule := ⟨.encourage, "", none, "社会资本参与广府菜传承发展与产业促进"⟩
theorem rule_f4ce1ba99966_3 (e : Evidence) (c : Claim) :
    review check_f4ce1ba99966_3 e c = .matchesText ↔ applies check_f4ce1ba99966_3 e c :=
  matches_iff check_f4ce1ba99966_3 e c
example : tests check_f4ce1ba99966_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f90972df02f4
原文节选
第八条（节选）　鼓励符合条件的企业、院校、社会培训评价组织依法开展职业技能等级认定工作。
鼓励事项
-/
def check_f4ce1ba99966_8 : Rule := ⟨.encourage, "", some "符合条件的", "企业、院校、社会培训评价组织依法开展职业技能等级认定工作"⟩
theorem rule_f4ce1ba99966_8 (e : Evidence) (c : Claim) :
    review check_f4ce1ba99966_8 e c = .matchesText ↔ applies check_f4ce1ba99966_8 e c :=
  matches_iff check_f4ce1ba99966_8 e c
example : tests check_f4ce1ba99966_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f90972df02f4
原文节选
第九条（节选）　支持行业协会、餐饮企业和食品生产企业依法制定广府菜菜品、营养、服务等团体标准、企业标准。
支持事项
-/
def check_f4ce1ba99966_9 : Rule := ⟨.support, "", none, "行业协会、餐饮企业和食品生产企业依法制定广府菜菜品、营养、服务等团体标准、企业标准"⟩
theorem rule_f4ce1ba99966_9 (e : Evidence) (c : Claim) :
    review check_f4ce1ba99966_9 e c = .matchesText ↔ applies check_f4ce1ba99966_9 e c :=
  matches_iff check_f4ce1ba99966_9 e c
example : tests check_f4ce1ba99966_9 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市广府菜传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f90972df02f4
原文节选
第十七条（节选）　支持创作广府菜文化影视作品、综艺节目和专题宣传片。
支持事项
-/
def check_f4ce1ba99966_17 : Rule := ⟨.support, "", none, "创作广府菜文化影视作品、综艺节目和专题宣传片"⟩
theorem rule_f4ce1ba99966_17 (e : Evidence) (c : Claim) :
    review check_f4ce1ba99966_17 e c = .matchesText ↔ applies check_f4ce1ba99966_17 e c :=
  matches_iff check_f4ce1ba99966_17 e c
example : tests check_f4ce1ba99966_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市批发市场消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2
原文节选
第二十条（节选）　鼓励市场开办者、市场服务管理机构或者批发市场内的经营者投保火灾公众责任保险。
鼓励事项
-/
def check_19ca93178b8b_20 : Rule := ⟨.encourage, "", none, "市场开办者、市场服务管理机构或者批发市场内的经营者投保火灾公众责任保险"⟩
theorem rule_19ca93178b8b_20 (e : Evidence) (c : Claim) :
    review check_19ca93178b8b_20 e c = .matchesText ↔ applies check_19ca93178b8b_20 e c :=
  matches_iff check_19ca93178b8b_20 e c
example : tests check_19ca93178b8b_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文节选
第八条（节选）　鼓励推广先进适用的技术、工艺、设备和材料应用于排水设施的建设和养护。
鼓励事项
-/
def check_a285240b510d_8 : Rule := ⟨.encourage, "", none, "推广先进适用的技术、工艺、设备和材料应用于排水设施的建设和养护"⟩
theorem rule_a285240b510d_8 (e : Evidence) (c : Claim) :
    review check_a285240b510d_8 e c = .matchesText ↔ applies check_a285240b510d_8 e c :=
  matches_iff check_a285240b510d_8 e c
example : tests check_a285240b510d_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff
原文节选
第三十条（节选）　鼓励国家机关、企业事业单位和社会组织将内设公共厕所、停车场等服务设施向公众开放。
鼓励事项
-/
def check_8449a2a20fc1_30 : Rule := ⟨.encourage, "", none, "国家机关、企业事业单位和社会组织将内设公共厕所、停车场等服务设施向公众开放"⟩
theorem rule_8449a2a20fc1_30 (e : Evidence) (c : Claim) :
    review check_8449a2a20fc1_30 e c = .matchesText ↔ applies check_8449a2a20fc1_30 e c :=
  matches_iff check_8449a2a20fc1_30 e c
example : tests check_8449a2a20fc1_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第十二条（节选）　鼓励并支持各类医疗机构、康复机构等为残疾人提供优先、优惠、优质服务。
鼓励与支持事项
-/
def check_ad368ed28607_12 : Rule := ⟨.both, "", none, "各类医疗机构、康复机构等为残疾人提供优先、优惠、优质服务"⟩
theorem rule_ad368ed28607_12 (e : Evidence) (c : Claim) :
    review check_ad368ed28607_12 e c = .matchesText ↔ applies check_ad368ed28607_12 e c :=
  matches_iff check_ad368ed28607_12 e c
example : tests check_ad368ed28607_12 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第三十七条（节选）　鼓励残疾人参加意外伤害以及补充养老、医疗、重大疾病等商业保险。
鼓励事项
-/
def check_ad368ed28607_37 : Rule := ⟨.encourage, "", none, "残疾人参加意外伤害以及补充养老、医疗、重大疾病等商业保险"⟩
theorem rule_ad368ed28607_37 (e : Evidence) (c : Claim) :
    review check_ad368ed28607_37 e c = .matchesText ↔ applies check_ad368ed28607_37 e c :=
  matches_iff check_ad368ed28607_37 e c
example : tests check_ad368ed28607_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0184177489
原文节选
第三条（节选）　鼓励当事人优先选择和解、调解等非诉讼方式化解矛盾纠纷。
鼓励事项
-/
def check_2c8d2bc94a76_3 : Rule := ⟨.encourage, "", none, "当事人优先选择和解、调解等非诉讼方式化解矛盾纠纷"⟩
theorem rule_2c8d2bc94a76_3 (e : Evidence) (c : Claim) :
    review check_2c8d2bc94a76_3 e c = .matchesText ↔ applies check_2c8d2bc94a76_3 e c :=
  matches_iff check_2c8d2bc94a76_3 e c
example : tests check_2c8d2bc94a76_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《佛山市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0184177489
原文节选
第六条（节选）　鼓励法律援助机构、仲裁机构、公证机构、司法鉴定机构、基层法律服务所等法律服务机构及其工作人员积极参与矛盾纠纷多元化解工作。
鼓励事项
-/
def check_2c8d2bc94a76_6 : Rule := ⟨.encourage, "", none, "法律援助机构、仲裁机构、公证机构、司法鉴定机构、基层法律服务所等法律服务机构及其工作人员积极参与矛盾纠纷多元化解工作"⟩
theorem rule_2c8d2bc94a76_6 (e : Evidence) (c : Claim) :
    review check_2c8d2bc94a76_6 e c = .matchesText ↔ applies check_2c8d2bc94a76_6 e c :=
  matches_iff check_2c8d2bc94a76_6 e c
example : tests check_2c8d2bc94a76_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
