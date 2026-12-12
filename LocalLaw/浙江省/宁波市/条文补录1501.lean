import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《宁波东钱湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280900154ae6
原文节选
第四条（节选）　鼓励境内外的组织和个人在度假区内依法投资建设旅游设施和经营旅游项目。
鼓励事项
-/
def check_12f93dcd5b03_4 : Rule := ⟨.encourage, "", none, "境内外的组织和个人在度假区内依法投资建设旅游设施和经营旅游项目"⟩
theorem rule_12f93dcd5b03_4 (e : Evidence) (c : Claim) :
    review check_12f93dcd5b03_4 e c = .matchesText ↔ applies check_12f93dcd5b03_4 e c :=
  matches_iff check_12f93dcd5b03_4 e c
example : tests check_12f93dcd5b03_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第二十九条（节选）　鼓励国（境）内外专家在高新区从事咨询、科研和技术创新、技术合作、投资创业等活动。
鼓励事项
-/
def check_97021d2cfcef_29 : Rule := ⟨.encourage, "", none, "国（境）内外专家在高新区从事咨询、科研和技术创新、技术合作、投资创业等活动"⟩
theorem rule_97021d2cfcef_29 (e : Evidence) (c : Claim) :
    review check_97021d2cfcef_29 e c = .matchesText ↔ applies check_97021d2cfcef_29 e c :=
  matches_iff check_97021d2cfcef_29 e c
example : tests check_97021d2cfcef_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波大榭开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e
原文节选
第十九条（节选）　鼓励投资者在开发区内设立外贸企业。
鼓励事项
-/
def check_aaf19dfc6b17_19 : Rule := ⟨.encourage, "", none, "投资者在开发区内设立外贸企业"⟩
theorem rule_aaf19dfc6b17_19 (e : Evidence) (c : Claim) :
    review check_aaf19dfc6b17_19 e c = .matchesText ↔ applies check_aaf19dfc6b17_19 e c :=
  matches_iff check_aaf19dfc6b17_19 e c
example : tests check_aaf19dfc6b17_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第四条（节选）　鼓励社会团体、其他社会组织和个人依法举办中等职业教育和捐助中等职业教育。
鼓励事项
-/
def check_a89cd1c9031c_4 : Rule := ⟨.encourage, "", none, "社会团体、其他社会组织和个人依法举办中等职业教育和捐助中等职业教育"⟩
theorem rule_a89cd1c9031c_4 (e : Evidence) (c : Claim) :
    review check_a89cd1c9031c_4 e c = .matchesText ↔ applies check_a89cd1c9031c_4 e c :=
  matches_iff check_a89cd1c9031c_4 e c
example : tests check_a89cd1c9031c_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第三十四条（节选）　鼓励企业事业组织、社会团体、个人及台湾同胞、港澳同胞、海外侨胞和国外人士捐资助学。
鼓励事项
-/
def check_a89cd1c9031c_34 : Rule := ⟨.encourage, "", none, "企业事业组织、社会团体、个人及台湾同胞、港澳同胞、海外侨胞和国外人士捐资助学"⟩
theorem rule_a89cd1c9031c_34 (e : Evidence) (c : Claim) :
    review check_a89cd1c9031c_34 e c = .matchesText ↔ applies check_a89cd1c9031c_34 e c :=
  matches_iff check_a89cd1c9031c_34 e c
example : tests check_a89cd1c9031c_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第三十条（节选）　鼓励和支持人民调解委员会的设立单位为人民调解员购买执业意外伤害保险。
鼓励与支持事项
-/
def check_059b6c9e0ed7_30 : Rule := ⟨.both, "", none, "人民调解委员会的设立单位为人民调解员购买执业意外伤害保险"⟩
theorem rule_059b6c9e0ed7_30 (e : Evidence) (c : Claim) :
    review check_059b6c9e0ed7_30 e c = .matchesText ↔ applies check_059b6c9e0ed7_30 e c :=
  matches_iff check_059b6c9e0ed7_30 e c
example : tests check_059b6c9e0ed7_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市企业技术秘密保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e59d7ad64f79
原文节选
第十三条（节选）　支持企业运用保险机制开展技术秘密保护。
支持事项
-/
def check_5bdcca577067_13 : Rule := ⟨.support, "", none, "企业运用保险机制开展技术秘密保护"⟩
theorem rule_5bdcca577067_13 (e : Evidence) (c : Claim) :
    review check_5bdcca577067_13 e c = .matchesText ↔ applies check_5bdcca577067_13 e c :=
  matches_iff check_5bdcca577067_13 e c
example : tests check_5bdcca577067_13 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第三十一条（节选）　鼓励有条件的单位和个人向社会开放其专用停车场。
鼓励事项
-/
def check_26dac7a75827_31 : Rule := ⟨.encourage, "", some "有条件的", "单位和个人向社会开放其专用停车场"⟩
theorem rule_26dac7a75827_31 (e : Evidence) (c : Claim) :
    review check_26dac7a75827_31 e c = .matchesText ↔ applies check_26dac7a75827_31 e c :=
  matches_iff check_26dac7a75827_31 e c
example : tests check_26dac7a75827_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第二十二条（节选）　鼓励国家机关、社会团体、企事业单位和公众积极参与。
鼓励事项
-/
def check_9278970dc434_22 : Rule := ⟨.encourage, "", none, "国家机关、社会团体、企事业单位和公众积极参与"⟩
theorem rule_9278970dc434_22 (e : Evidence) (c : Claim) :
    review check_9278970dc434_22 e c = .matchesText ↔ applies check_9278970dc434_22 e c :=
  matches_iff check_9278970dc434_22 e c
example : tests check_9278970dc434_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第四十条（节选）　鼓励全民健身活动组织者、健身场所管理者购买有关责任保险。
鼓励事项
-/
def check_9278970dc434_40 : Rule := ⟨.encourage, "", none, "全民健身活动组织者、健身场所管理者购买有关责任保险"⟩
theorem rule_9278970dc434_40 (e : Evidence) (c : Claim) :
    review check_9278970dc434_40 e c = .matchesText ↔ applies check_9278970dc434_40 e c :=
  matches_iff check_9278970dc434_40 e c
example : tests check_9278970dc434_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18
原文节选
第二十条（节选）　鼓励和支持高等院校图书馆、科研单位图书馆和国家机关、企业事业单位、其他社会组织的职工书屋定期向社会开放。
鼓励与支持事项
-/
def check_5d7c07634606_20 : Rule := ⟨.both, "", none, "高等院校图书馆、科研单位图书馆和国家机关、企业事业单位、其他社会组织的职工书屋定期向社会开放"⟩
theorem rule_5d7c07634606_20 (e : Evidence) (c : Claim) :
    review check_5d7c07634606_20 e c = .matchesText ↔ applies check_5d7c07634606_20 e c :=
  matches_iff check_5d7c07634606_20 e c
example : tests check_5d7c07634606_20 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5
原文节选
第二十条（节选）　鼓励经营者采取互联网或者电话预约、协议及以旧换新、押金等多种方式回收再生资源。
鼓励事项
-/
def check_d560f8826a40_20 : Rule := ⟨.encourage, "", none, "经营者采取互联网或者电话预约、协议及以旧换新、押金等多种方式回收再生资源"⟩
theorem rule_d560f8826a40_20 (e : Evidence) (c : Claim) :
    review check_d560f8826a40_20 e c = .matchesText ↔ applies check_d560f8826a40_20 e c :=
  matches_iff check_d560f8826a40_20 e c
example : tests check_d560f8826a40_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第二十七条（节选）　鼓励发展规模化、专业化和对出租房实行统一管理的住房租赁企业。
鼓励事项
-/
def check_51ede8742c23_27 : Rule := ⟨.encourage, "", none, "发展规模化、专业化和对出租房实行统一管理的住房租赁企业"⟩
theorem rule_51ede8742c23_27 (e : Evidence) (c : Claim) :
    review check_51ede8742c23_27 e c = .matchesText ↔ applies check_51ede8742c23_27 e c :=
  matches_iff check_51ede8742c23_27 e c
example : tests check_51ede8742c23_27 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第二十四条（节选）　鼓励按照国土空间规划在生态空间内开展维护、修复和提升生态功能等活动。
鼓励事项
-/
def check_b3a1bd18e58b_24 : Rule := ⟨.encourage, "", none, "按照国土空间规划在生态空间内开展维护、修复和提升生态功能等活动"⟩
theorem rule_b3a1bd18e58b_24 (e : Evidence) (c : Claim) :
    review check_b3a1bd18e58b_24 e c = .matchesText ↔ applies check_b3a1bd18e58b_24 e c :=
  matches_iff check_b3a1bd18e58b_24 e c
example : tests check_b3a1bd18e58b_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文节选
第五条（节选）　鼓励、支持村（居）民委员会将网格化服务管理相关内容纳入村规民约、居民公约。
鼓励与支持事项
-/
def check_17b46ae77474_5 : Rule := ⟨.both, "", none, "村（居）民委员会将网格化服务管理相关内容纳入村规民约、居民公约"⟩
theorem rule_17b46ae77474_5 (e : Evidence) (c : Claim) :
    review check_17b46ae77474_5 e c = .matchesText ↔ applies check_17b46ae77474_5 e c :=
  matches_iff check_17b46ae77474_5 e c
example : tests check_17b46ae77474_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文节选
第二十一条（节选）　鼓励、支持业主委员会和物业服务企业参与网格化服务管理工作。
鼓励与支持事项
-/
def check_17b46ae77474_21 : Rule := ⟨.both, "", none, "业主委员会和物业服务企业参与网格化服务管理工作"⟩
theorem rule_17b46ae77474_21 (e : Evidence) (c : Claim) :
    review check_17b46ae77474_21 e c = .matchesText ↔ applies check_17b46ae77474_21 e c :=
  matches_iff check_17b46ae77474_21 e c
example : tests check_17b46ae77474_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第七条（节选）　鼓励运用保险机制创新房屋使用安全管理方式。
鼓励事项
-/
def check_2106932b6914_7 : Rule := ⟨.encourage, "", none, "运用保险机制创新房屋使用安全管理方式"⟩
theorem rule_2106932b6914_7 (e : Evidence) (c : Claim) :
    review check_2106932b6914_7 e c = .matchesText ↔ applies check_2106932b6914_7 e c :=
  matches_iff check_2106932b6914_7 e c
example : tests check_2106932b6914_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第二十二条（节选）　鼓励建设单位提供产业化装修的成品房。
鼓励事项
-/
def check_2106932b6914_22 : Rule := ⟨.encourage, "", none, "建设单位提供产业化装修的成品房"⟩
theorem rule_2106932b6914_22 (e : Evidence) (c : Claim) :
    review check_2106932b6914_22 e c = .matchesText ↔ applies check_2106932b6914_22 e c :=
  matches_iff check_2106932b6914_22 e c
example : tests check_2106932b6914_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第三十一条（节选）　鼓励在城市更新中按照有关规定建设使用高标准厂房。
鼓励事项
-/
def check_f29068d5e79f_31 : Rule := ⟨.encourage, "", none, "在城市更新中按照有关规定建设使用高标准厂房"⟩
theorem rule_f29068d5e79f_31 (e : Evidence) (c : Claim) :
    review check_f29068d5e79f_31 e c = .matchesText ↔ applies check_f29068d5e79f_31 e c :=
  matches_iff check_f29068d5e79f_31 e c
example : tests check_f29068d5e79f_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第二十五条（节选）　鼓励基层医疗卫生机构按照规定为签约居民提供上门诊疗、康复护理、健康指导等健康服务。
鼓励事项
-/
def check_13ec7d6d111d_25 : Rule := ⟨.encourage, "", none, "基层医疗卫生机构按照规定为签约居民提供上门诊疗、康复护理、健康指导等健康服务"⟩
theorem rule_13ec7d6d111d_25 (e : Evidence) (c : Claim) :
    review check_13ec7d6d111d_25 e c = .matchesText ↔ applies check_13ec7d6d111d_25 e c :=
  matches_iff check_13ec7d6d111d_25 e c
example : tests check_13ec7d6d111d_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文节选
第二十九条（节选）　鼓励城镇优质学前教育机构与农村和欠发达地区的学前教育机构进行结对帮扶。
鼓励事项
-/
def check_7fec29b3729d_29 : Rule := ⟨.encourage, "", none, "城镇优质学前教育机构与农村和欠发达地区的学前教育机构进行结对帮扶"⟩
theorem rule_7fec29b3729d_29 (e : Evidence) (c : Claim) :
    review check_7fec29b3729d_29 e c = .matchesText ↔ applies check_7fec29b3729d_29 e c :=
  matches_iff check_7fec29b3729d_29 e c
example : tests check_7fec29b3729d_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文节选
第十九条（节选）　鼓励单位和个人将闲置的场所、设施用于开展居家养老服务；
鼓励事项
-/
def check_ee6df81f37b6_19 : Rule := ⟨.encourage, "", none, "单位和个人将闲置的场所、设施用于开展居家养老服务"⟩
theorem rule_ee6df81f37b6_19 (e : Evidence) (c : Claim) :
    review check_ee6df81f37b6_19 e c = .matchesText ↔ applies check_ee6df81f37b6_19 e c :=
  matches_iff check_ee6df81f37b6_19 e c
example : tests check_ee6df81f37b6_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文节选
第二十八条（节选）　鼓励各类养老机构通过多种形式为周边社区的居家老年人提供居家养老服务。
鼓励事项
-/
def check_ee6df81f37b6_28 : Rule := ⟨.encourage, "", none, "各类养老机构通过多种形式为周边社区的居家老年人提供居家养老服务"⟩
theorem rule_ee6df81f37b6_28 (e : Evidence) (c : Claim) :
    review check_ee6df81f37b6_28 e c = .matchesText ↔ applies check_ee6df81f37b6_28 e c :=
  matches_iff check_ee6df81f37b6_28 e c
example : tests check_ee6df81f37b6_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
原文节选
第十六条（节选）　鼓励和支持广播电视台（站）按照国家规定开展公共服务类广播电视节目的制作和播出。
鼓励与支持事项
-/
def check_645e77e2a964_16 : Rule := ⟨.both, "", none, "广播电视台（站）按照国家规定开展公共服务类广播电视节目的制作和播出"⟩
theorem rule_645e77e2a964_16 (e : Evidence) (c : Claim) :
    review check_645e77e2a964_16 e c = .matchesText ↔ applies check_645e77e2a964_16 e c :=
  matches_iff check_645e77e2a964_16 e c
example : tests check_645e77e2a964_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第二十三条（节选）　鼓励具备教育、科技、文化旅游、体育、医疗、法律、心理、环境保护、应急救援等专业知识、技能的志愿者提供专业志愿服务；
鼓励事项
-/
def check_47fe2886eb36_23 : Rule := ⟨.encourage, "", none, "具备教育、科技、文化旅游、体育、医疗、法律、心理、环境保护、应急救援等专业知识、技能的志愿者提供专业志愿服务"⟩
theorem rule_47fe2886eb36_23 (e : Evidence) (c : Claim) :
    review check_47fe2886eb36_23 e c = .matchesText ↔ applies check_47fe2886eb36_23 e c :=
  matches_iff check_47fe2886eb36_23 e c
example : tests check_47fe2886eb36_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第二十九条（节选）　鼓励通信运营商、广告发布者、信息网络服务提供者免费向社会发布志愿服务公益宣传信息。
鼓励事项
-/
def check_47fe2886eb36_29 : Rule := ⟨.encourage, "", none, "通信运营商、广告发布者、信息网络服务提供者免费向社会发布志愿服务公益宣传信息"⟩
theorem rule_47fe2886eb36_29 (e : Evidence) (c : Claim) :
    review check_47fe2886eb36_29 e c = .matchesText ↔ applies check_47fe2886eb36_29 e c :=
  matches_iff check_47fe2886eb36_29 e c
example : tests check_47fe2886eb36_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第三十条（节选）　鼓励将志愿服务精神纳入市民公约、村规民约、物业管理规约、行业规范和学生行为规范。
鼓励事项
-/
def check_47fe2886eb36_30 : Rule := ⟨.encourage, "", none, "将志愿服务精神纳入市民公约、村规民约、物业管理规约、行业规范和学生行为规范"⟩
theorem rule_47fe2886eb36_30 (e : Evidence) (c : Claim) :
    review check_47fe2886eb36_30 e c = .matchesText ↔ applies check_47fe2886eb36_30 e c :=
  matches_iff check_47fe2886eb36_30 e c
example : tests check_47fe2886eb36_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第三十二条（节选）　鼓励组织和个人对志愿服务组织、志愿服务活动进行捐赠、资助。
鼓励事项
-/
def check_47fe2886eb36_32 : Rule := ⟨.encourage, "", none, "组织和个人对志愿服务组织、志愿服务活动进行捐赠、资助"⟩
theorem rule_47fe2886eb36_32 (e : Evidence) (c : Claim) :
    review check_47fe2886eb36_32 e c = .matchesText ↔ applies check_47fe2886eb36_32 e c :=
  matches_iff check_47fe2886eb36_32 e c
example : tests check_47fe2886eb36_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第三十九条（节选）　鼓励国家机关、人民团体、群众团体、企业事业单位和其他组织为志愿者提供便利和优惠待遇。
鼓励事项
-/
def check_47fe2886eb36_39 : Rule := ⟨.encourage, "", none, "国家机关、人民团体、群众团体、企业事业单位和其他组织为志愿者提供便利和优惠待遇"⟩
theorem rule_47fe2886eb36_39 (e : Evidence) (c : Claim) :
    review check_47fe2886eb36_39 e c = .matchesText ↔ applies check_47fe2886eb36_39 e c :=
  matches_iff check_47fe2886eb36_39 e c
example : tests check_47fe2886eb36_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第四十条（节选）　鼓励人民团体、群众团体和社会团体在会员入会、评优评先时将志愿服务情况纳入考察、评价内容。
鼓励事项
-/
def check_47fe2886eb36_40 : Rule := ⟨.encourage, "", none, "人民团体、群众团体和社会团体在会员入会、评优评先时将志愿服务情况纳入考察、评价内容"⟩
theorem rule_47fe2886eb36_40 (e : Evidence) (c : Claim) :
    review check_47fe2886eb36_40 e c = .matchesText ↔ applies check_47fe2886eb36_40 e c :=
  matches_iff check_47fe2886eb36_40 e c
example : tests check_47fe2886eb36_40 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第十八条（节选）　鼓励和支持以货币、实物、房屋、有价证券、股权、知识产权等多种形式设立慈善信托。
鼓励与支持事项
-/
def check_f432637d663b_18 : Rule := ⟨.both, "", none, "以货币、实物、房屋、有价证券、股权、知识产权等多种形式设立慈善信托"⟩
theorem rule_f432637d663b_18 (e : Evidence) (c : Claim) :
    review check_f432637d663b_18 e c = .matchesText ↔ applies check_f432637d663b_18 e c :=
  matches_iff check_f432637d663b_18 e c
example : tests check_f432637d663b_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第二十六条（节选）　鼓励交通场站、文化体育场馆、医疗机构、旅游景区等公共场所为开展慈善活动提供便利；
鼓励事项
-/
def check_f432637d663b_26 : Rule := ⟨.encourage, "", none, "交通场站、文化体育场馆、医疗机构、旅游景区等公共场所为开展慈善活动提供便利"⟩
theorem rule_f432637d663b_26 (e : Evidence) (c : Claim) :
    review check_f432637d663b_26 e c = .matchesText ↔ applies check_f432637d663b_26 e c :=
  matches_iff check_f432637d663b_26 e c
example : tests check_f432637d663b_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第十九条（节选）　鼓励企业等法人组织参与公共数据资源授权运营。
鼓励事项
-/
def check_17a0f069791d_19 : Rule := ⟨.encourage, "", none, "企业等法人组织参与公共数据资源授权运营"⟩
theorem rule_17a0f069791d_19 (e : Evidence) (c : Claim) :
    review check_17a0f069791d_19 e c = .matchesText ↔ applies check_17a0f069791d_19 e c :=
  matches_iff check_17a0f069791d_19 e c
example : tests check_17a0f069791d_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第三十五条（节选）　支持企业依托中国（浙江）自由贸易试验区宁波片区依法开展数据跨境流通业务。
支持事项
-/
def check_17a0f069791d_35 : Rule := ⟨.support, "", none, "企业依托中国（浙江）自由贸易试验区宁波片区依法开展数据跨境流通业务"⟩
theorem rule_17a0f069791d_35 (e : Evidence) (c : Claim) :
    review check_17a0f069791d_35 e c = .matchesText ↔ applies check_17a0f069791d_35 e c :=
  matches_iff check_17a0f069791d_35 e c
example : tests check_17a0f069791d_35 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第三十九条（节选）　鼓励社会资本采取风险投资、创业投资、股权投资等方式投向数据产业。
鼓励事项
-/
def check_17a0f069791d_39 : Rule := ⟨.encourage, "", none, "社会资本采取风险投资、创业投资、股权投资等方式投向数据产业"⟩
theorem rule_17a0f069791d_39 (e : Evidence) (c : Claim) :
    review check_17a0f069791d_39 e c = .matchesText ↔ applies check_17a0f069791d_39 e c :=
  matches_iff check_17a0f069791d_39 e c
example : tests check_17a0f069791d_39 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第十三条（节选）　鼓励和支持公民参加扶贫、济困、助学、助医、赈灾等慈善公益活动。
鼓励与支持事项
-/
def check_c76c2ac3b521_13 : Rule := ⟨.both, "", none, "公民参加扶贫、济困、助学、助医、赈灾等慈善公益活动"⟩
theorem rule_c76c2ac3b521_13 (e : Evidence) (c : Claim) :
    review check_c76c2ac3b521_13 e c = .matchesText ↔ applies check_c76c2ac3b521_13 e c :=
  matches_iff check_c76c2ac3b521_13 e c
example : tests check_c76c2ac3b521_13 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第十四条（节选）　鼓励和支持公民参加志愿服务活动和依法设立志愿服务组织。
鼓励与支持事项
-/
def check_c76c2ac3b521_14 : Rule := ⟨.both, "", none, "公民参加志愿服务活动和依法设立志愿服务组织"⟩
theorem rule_c76c2ac3b521_14 (e : Evidence) (c : Claim) :
    review check_c76c2ac3b521_14 e c = .matchesText ↔ applies check_c76c2ac3b521_14 e c :=
  matches_iff check_c76c2ac3b521_14 e c
example : tests check_c76c2ac3b521_14 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第十七条（节选）　鼓励在人口密集的公共场所设置自动体外除颤器等急救设备。
鼓励事项
-/
def check_c76c2ac3b521_17 : Rule := ⟨.encourage, "", none, "在人口密集的公共场所设置自动体外除颤器等急救设备"⟩
theorem rule_c76c2ac3b521_17 (e : Evidence) (c : Claim) :
    review check_c76c2ac3b521_17 e c = .matchesText ↔ applies check_c76c2ac3b521_17 e c :=
  matches_iff check_c76c2ac3b521_17 e c
example : tests check_c76c2ac3b521_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第二十六条（节选）　鼓励公民依法开展文明行为宣传和不文明行为劝导等活动。
鼓励事项
-/
def check_c76c2ac3b521_26 : Rule := ⟨.encourage, "", none, "公民依法开展文明行为宣传和不文明行为劝导等活动"⟩
theorem rule_c76c2ac3b521_26 (e : Evidence) (c : Claim) :
    review check_c76c2ac3b521_26 e c = .matchesText ↔ applies check_c76c2ac3b521_26 e c :=
  matches_iff check_c76c2ac3b521_26 e c
example : tests check_c76c2ac3b521_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文节选
第五条（节选）　鼓励境内外经济组织及个人依法投资建设、经营旅游景区。
鼓励事项
-/
def check_3973bc4a6843_5 : Rule := ⟨.encourage, "", none, "境内外经济组织及个人依法投资建设、经营旅游景区"⟩
theorem rule_3973bc4a6843_5 (e : Evidence) (c : Claim) :
    review check_3973bc4a6843_5 e c = .matchesText ↔ applies check_3973bc4a6843_5 e c :=
  matches_iff check_3973bc4a6843_5 e c
example : tests check_3973bc4a6843_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
原文节选
第十六条（节选）　鼓励单位和个人安装使用太阳能或者空气能热水系统、供热系统、制冷系统和太阳能光伏发电系统等气候资源利用系统。
鼓励事项
-/
def check_ef22c24a3374_16 : Rule := ⟨.encourage, "", none, "单位和个人安装使用太阳能或者空气能热水系统、供热系统、制冷系统和太阳能光伏发电系统等气候资源利用系统"⟩
theorem rule_ef22c24a3374_16 (e : Evidence) (c : Claim) :
    review check_ef22c24a3374_16 e c = .matchesText ↔ applies check_ef22c24a3374_16 e c :=
  matches_iff check_ef22c24a3374_16 e c
example : tests check_ef22c24a3374_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
原文节选
第十七条（节选）　鼓励太阳能光伏在建筑上的应用。
鼓励事项
-/
def check_ef22c24a3374_17 : Rule := ⟨.encourage, "", none, "太阳能光伏在建筑上的应用"⟩
theorem rule_ef22c24a3374_17 (e : Evidence) (c : Claim) :
    review check_ef22c24a3374_17 e c = .matchesText ↔ applies check_ef22c24a3374_17 e c :=
  matches_iff check_ef22c24a3374_17 e c
example : tests check_ef22c24a3374_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebadb4ce56dba
原文节选
第七条（节选）　鼓励公民、法人和社会组织依法参加气象灾害防御志愿服务活动。
鼓励事项
-/
def check_8699ace607c4_7 : Rule := ⟨.encourage, "", none, "公民、法人和社会组织依法参加气象灾害防御志愿服务活动"⟩
theorem rule_8699ace607c4_7 (e : Evidence) (c : Claim) :
    review check_8699ace607c4_7 e c = .matchesText ↔ applies check_8699ace607c4_7 e c :=
  matches_iff check_8699ace607c4_7 e c
example : tests check_8699ace607c4_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebadb4ce56dba
原文节选
第二十四条（节选）　鼓励通过保险形式提高气象灾害防御和灾后自救能力。
鼓励事项
-/
def check_8699ace607c4_24 : Rule := ⟨.encourage, "", none, "通过保险形式提高气象灾害防御和灾后自救能力"⟩
theorem rule_8699ace607c4_24 (e : Evidence) (c : Claim) :
    review check_8699ace607c4_24 e c = .matchesText ↔ applies check_8699ace607c4_24 e c :=
  matches_iff check_8699ace607c4_24 e c
example : tests check_8699ace607c4_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
原文节选
第二十条（节选）　鼓励法学专家、法律工作者、法律专业学生等以多种方式参与法制宣传教育工作进机关、进乡村、进社区、进学校、进企业、进单位活动。
鼓励事项
-/
def check_ad434c1bc0a2_20 : Rule := ⟨.encourage, "", none, "法学专家、法律工作者、法律专业学生等以多种方式参与法制宣传教育工作进机关、进乡村、进社区、进学校、进企业、进单位活动"⟩
theorem rule_ad434c1bc0a2_20 (e : Evidence) (c : Claim) :
    review check_ad434c1bc0a2_20 e c = .matchesText ↔ applies check_ad434c1bc0a2_20 e c :=
  matches_iff check_ad434c1bc0a2_20 e c
example : tests check_ad434c1bc0a2_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第五十五条（节选）　鼓励燃气经营者对其生产经营活动中可能发生的第三者人身伤亡和财产损失购买相关保险。
鼓励事项
-/
def check_96e9ff15fea7_55 : Rule := ⟨.encourage, "", none, "燃气经营者对其生产经营活动中可能发生的第三者人身伤亡和财产损失购买相关保险"⟩
theorem rule_96e9ff15fea7_55 (e : Evidence) (c : Claim) :
    review check_96e9ff15fea7_55 e c = .matchesText ↔ applies check_96e9ff15fea7_55 e c :=
  matches_iff check_96e9ff15fea7_55 e c
example : tests check_96e9ff15fea7_55 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
原文节选
第二十一条（节选）　鼓励新闻媒体对爱国卫生工作进行舆论监督。
鼓励事项
-/
def check_6189c2d16e07_21 : Rule := ⟨.encourage, "", none, "新闻媒体对爱国卫生工作进行舆论监督"⟩
theorem rule_6189c2d16e07_21 (e : Evidence) (c : Claim) :
    review check_6189c2d16e07_21 e c = .matchesText ↔ applies check_6189c2d16e07_21 e c :=
  matches_iff check_6189c2d16e07_21 e c
example : tests check_6189c2d16e07_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市献血条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1
原文节选
第三条（节选）　鼓励国家机关、社会团体、事业单位的工作人员、现役军人、医务人员、教师和高等学校在校学生率先献血。
鼓励事项
-/
def check_34e2718ac47e_3 : Rule := ⟨.encourage, "", none, "国家机关、社会团体、事业单位的工作人员、现役军人、医务人员、教师和高等学校在校学生率先献血"⟩
theorem rule_34e2718ac47e_3 (e : Evidence) (c : Claim) :
    review check_34e2718ac47e_3 e c = .matchesText ↔ applies check_34e2718ac47e_3 e c :=
  matches_iff check_34e2718ac47e_3 e c
example : tests check_34e2718ac47e_3 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市献血条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1
原文节选
第七条（节选）　鼓励境内外组织和个人对献血事业进行捐赠。
鼓励事项
-/
def check_34e2718ac47e_7 : Rule := ⟨.encourage, "", none, "境内外组织和个人对献血事业进行捐赠"⟩
theorem rule_34e2718ac47e_7 (e : Evidence) (c : Claim) :
    review check_34e2718ac47e_7 e c = .matchesText ↔ applies check_34e2718ac47e_7 e c :=
  matches_iff check_34e2718ac47e_7 e c
example : tests check_34e2718ac47e_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第三十二条（节选）　鼓励处置单位投保环境污染责任保险。
鼓励事项
-/
def check_1532cc55f251_32 : Rule := ⟨.encourage, "", none, "处置单位投保环境污染责任保险"⟩
theorem rule_1532cc55f251_32 (e : Evidence) (c : Claim) :
    review check_1532cc55f251_32 e c = .matchesText ↔ applies check_1532cc55f251_32 e c :=
  matches_iff check_1532cc55f251_32 e c
example : tests check_1532cc55f251_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市电动自行车充电安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e0264032f3
原文节选
第六条（节选）　鼓励电动自行车生产企业、充电设施运营维护企业投保相关责任保险。
鼓励事项
-/
def check_4f342117b5fa_6 : Rule := ⟨.encourage, "", none, "电动自行车生产企业、充电设施运营维护企业投保相关责任保险"⟩
theorem rule_4f342117b5fa_6 (e : Evidence) (c : Claim) :
    review check_4f342117b5fa_6 e c = .matchesText ↔ applies check_4f342117b5fa_6 e c :=
  matches_iff check_4f342117b5fa_6 e c
example : tests check_4f342117b5fa_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文节选
第六条（节选）　鼓励投保电梯安全责任保险。
鼓励事项
-/
def check_9d4dc449bf19_6 : Rule := ⟨.encourage, "", none, "投保电梯安全责任保险"⟩
theorem rule_9d4dc449bf19_6 (e : Evidence) (c : Claim) :
    review check_9d4dc449bf19_6 e c = .matchesText ↔ applies check_9d4dc449bf19_6 e c :=
  matches_iff check_9d4dc449bf19_6 e c
example : tests check_9d4dc449bf19_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文节选
第十七条（节选）　支持符合条件的既有住宅加装电梯。
支持事项
-/
def check_9d4dc449bf19_17 : Rule := ⟨.support, "", some "符合条件的", "既有住宅加装电梯"⟩
theorem rule_9d4dc449bf19_17 (e : Evidence) (c : Claim) :
    review check_9d4dc449bf19_17 e c = .matchesText ↔ applies check_9d4dc449bf19_17 e c :=
  matches_iff check_9d4dc449bf19_17 e c
example : tests check_9d4dc449bf19_17 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第八条（节选）　鼓励社会力量积极参与矛盾纠纷多元化解工作。
鼓励事项
-/
def check_0e4e72e7324c_8 : Rule := ⟨.encourage, "", none, "社会力量积极参与矛盾纠纷多元化解工作"⟩
theorem rule_0e4e72e7324c_8 (e : Evidence) (c : Claim) :
    review check_0e4e72e7324c_8 e c = .matchesText ↔ applies check_0e4e72e7324c_8 e c :=
  matches_iff check_0e4e72e7324c_8 e c
example : tests check_0e4e72e7324c_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第十四条（节选）　鼓励村（社区）提供一站式矛盾纠纷受理服务。
鼓励事项
-/
def check_0e4e72e7324c_14 : Rule := ⟨.encourage, "", none, "村（社区）提供一站式矛盾纠纷受理服务"⟩
theorem rule_0e4e72e7324c_14 (e : Evidence) (c : Claim) :
    review check_0e4e72e7324c_14 e c = .matchesText ↔ applies check_0e4e72e7324c_14 e c :=
  matches_iff check_0e4e72e7324c_14 e c
example : tests check_0e4e72e7324c_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第十九条（节选）　支持在贸易、投资、金融、运输、房地产、知识产权、数据流通等领域依法成立商事调解组织。
支持事项
-/
def check_0e4e72e7324c_19 : Rule := ⟨.support, "", none, "在贸易、投资、金融、运输、房地产、知识产权、数据流通等领域依法成立商事调解组织"⟩
theorem rule_0e4e72e7324c_19 (e : Evidence) (c : Claim) :
    review check_0e4e72e7324c_19 e c = .matchesText ↔ applies check_0e4e72e7324c_19 e c :=
  matches_iff check_0e4e72e7324c_19 e c
example : tests check_0e4e72e7324c_19 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第二十一条（节选）　鼓励金融机构对信用状况良好的信用主体在融资授信、费率利率、贷款偿还等方面给予优惠或者便利。
鼓励事项
-/
def check_ad1ef6f1b9bd_21 : Rule := ⟨.encourage, "", none, "金融机构对信用状况良好的信用主体在融资授信、费率利率、贷款偿还等方面给予优惠或者便利"⟩
theorem rule_ad1ef6f1b9bd_21 (e : Evidence) (c : Claim) :
    review check_ad1ef6f1b9bd_21 e c = .matchesText ↔ applies check_ad1ef6f1b9bd_21 e c :=
  matches_iff check_ad1ef6f1b9bd_21 e c
example : tests check_ad1ef6f1b9bd_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第七条（节选）　支持社会力量兴办科普事业。
支持事项
-/
def check_60c958db5407_7 : Rule := ⟨.support, "", none, "社会力量兴办科普事业"⟩
theorem rule_60c958db5407_7 (e : Evidence) (c : Claim) :
    review check_60c958db5407_7 e c = .matchesText ↔ applies check_60c958db5407_7 e c :=
  matches_iff check_60c958db5407_7 e c
example : tests check_60c958db5407_7 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第十二条（节选）　鼓励社会力量投资建设的科普设施向公众免费或者优惠开放。
鼓励事项
-/
def check_60c958db5407_12 : Rule := ⟨.encourage, "", none, "社会力量投资建设的科普设施向公众免费或者优惠开放"⟩
theorem rule_60c958db5407_12 (e : Evidence) (c : Claim) :
    review check_60c958db5407_12 e c = .matchesText ↔ applies check_60c958db5407_12 e c :=
  matches_iff check_60c958db5407_12 e c
example : tests check_60c958db5407_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第六条（节选）　鼓励和支持高等学校、科研机构、企业以及其他组织和个人开展科技创新活动。
鼓励与支持事项
-/
def check_934c12544aa9_6 : Rule := ⟨.both, "", none, "高等学校、科研机构、企业以及其他组织和个人开展科技创新活动"⟩
theorem rule_934c12544aa9_6 (e : Evidence) (c : Claim) :
    review check_934c12544aa9_6 e c = .matchesText ↔ applies check_934c12544aa9_6 e c :=
  matches_iff check_934c12544aa9_6 e c
example : tests check_934c12544aa9_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第七条（节选）　鼓励社会力量在本市依法设立科技创新奖项。
鼓励事项
-/
def check_934c12544aa9_7 : Rule := ⟨.encourage, "", none, "社会力量在本市依法设立科技创新奖项"⟩
theorem rule_934c12544aa9_7 (e : Evidence) (c : Claim) :
    review check_934c12544aa9_7 e c = .matchesText ↔ applies check_934c12544aa9_7 e c :=
  matches_iff check_934c12544aa9_7 e c
example : tests check_934c12544aa9_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第十四条（节选）　支持科研类事业单位推进管理制度改革。
支持事项
-/
def check_934c12544aa9_14 : Rule := ⟨.support, "", none, "科研类事业单位推进管理制度改革"⟩
theorem rule_934c12544aa9_14 (e : Evidence) (c : Claim) :
    review check_934c12544aa9_14 e c = .matchesText ↔ applies check_934c12544aa9_14 e c :=
  matches_iff check_934c12544aa9_14 e c
example : tests check_934c12544aa9_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第十五条（节选）　支持企业和其他社会力量通过自行设立或者与自然科学基金联合设立基金、捐赠等方式资助开展基础研究、应用基础研究。
支持事项
-/
def check_934c12544aa9_15 : Rule := ⟨.support, "", none, "企业和其他社会力量通过自行设立或者与自然科学基金联合设立基金、捐赠等方式资助开展基础研究、应用基础研究"⟩
theorem rule_934c12544aa9_15 (e : Evidence) (c : Claim) :
    review check_934c12544aa9_15 e c = .matchesText ↔ applies check_934c12544aa9_15 e c :=
  matches_iff check_934c12544aa9_15 e c
example : tests check_934c12544aa9_15 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第三十八条（节选）　支持用人单位按照规定自主开展职称评聘和人才认定。
支持事项
-/
def check_934c12544aa9_38 : Rule := ⟨.support, "", none, "用人单位按照规定自主开展职称评聘和人才认定"⟩
theorem rule_934c12544aa9_38 (e : Evidence) (c : Claim) :
    review check_934c12544aa9_38 e c = .matchesText ↔ applies check_934c12544aa9_38 e c :=
  matches_iff check_934c12544aa9_38 e c
example : tests check_934c12544aa9_38 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第五十一条（节选）　鼓励融资担保、融资租赁、商业保理等机构为企业科技创新活动提供各类金融服务。
鼓励事项
-/
def check_934c12544aa9_51 : Rule := ⟨.encourage, "", none, "融资担保、融资租赁、商业保理等机构为企业科技创新活动提供各类金融服务"⟩
theorem rule_934c12544aa9_51 (e : Evidence) (c : Claim) :
    review check_934c12544aa9_51 e c = .matchesText ↔ applies check_934c12544aa9_51 e c :=
  matches_iff check_934c12544aa9_51 e c
example : tests check_934c12544aa9_51 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第四条（节选）　鼓励单位和个人对精神卫生事业进行捐赠。
鼓励事项
-/
def check_37398e1d1bef_4 : Rule := ⟨.encourage, "", none, "单位和个人对精神卫生事业进行捐赠"⟩
theorem rule_37398e1d1bef_4 (e : Evidence) (c : Claim) :
    review check_37398e1d1bef_4 e c = .matchesText ↔ applies check_37398e1d1bef_4 e c :=
  matches_iff check_37398e1d1bef_4 e c
example : tests check_37398e1d1bef_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第四十二条（节选）　鼓励企业将适合精神障碍者生产的产品安排给社区精神康复机构生产。
鼓励事项
-/
def check_37398e1d1bef_42 : Rule := ⟨.encourage, "", none, "企业将适合精神障碍者生产的产品安排给社区精神康复机构生产"⟩
theorem rule_37398e1d1bef_42 (e : Evidence) (c : Claim) :
    review check_37398e1d1bef_42 e c = .matchesText ↔ applies check_37398e1d1bef_42 e c :=
  matches_iff check_37398e1d1bef_42 e c
example : tests check_37398e1d1bef_42 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第八条（节选）　鼓励专家、学者以及具有专业知识和特殊技能的市民为终身教育提供志愿服务。
鼓励事项
-/
def check_c6d7483ef278_8 : Rule := ⟨.encourage, "", none, "专家、学者以及具有专业知识和特殊技能的市民为终身教育提供志愿服务"⟩
theorem rule_c6d7483ef278_8 (e : Evidence) (c : Claim) :
    review check_c6d7483ef278_8 e c = .matchesText ↔ applies check_c6d7483ef278_8 e c :=
  matches_iff check_c6d7483ef278_8 e c
example : tests check_c6d7483ef278_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文节选
第六条（节选）　鼓励社会力量积极参与职业技能培训工作。
鼓励事项
-/
def check_f6abd23a9fe9_6 : Rule := ⟨.encourage, "", none, "社会力量积极参与职业技能培训工作"⟩
theorem rule_f6abd23a9fe9_6 (e : Evidence) (c : Claim) :
    review check_f6abd23a9fe9_6 e c = .matchesText ↔ applies check_f6abd23a9fe9_6 e c :=
  matches_iff check_f6abd23a9fe9_6 e c
example : tests check_f6abd23a9fe9_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文节选
第十二条（节选）　支持行业龙头企业、大型企业面向产业链上下游企业、同行业中小微企业开展职业技能培训。
支持事项
-/
def check_f6abd23a9fe9_12 : Rule := ⟨.support, "", none, "行业龙头企业、大型企业面向产业链上下游企业、同行业中小微企业开展职业技能培训"⟩
theorem rule_f6abd23a9fe9_12 (e : Evidence) (c : Claim) :
    review check_f6abd23a9fe9_12 e c = .matchesText ↔ applies check_f6abd23a9fe9_12 e c :=
  matches_iff check_f6abd23a9fe9_12 e c
example : tests check_f6abd23a9fe9_12 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文节选
第十四条（节选）　支持职业学校、职业技能培训机构引进、聘请有实践经验的专业技术人员、高技能人才担任专职或者兼职专业课教师。
支持事项
-/
def check_f6abd23a9fe9_14 : Rule := ⟨.support, "", none, "职业学校、职业技能培训机构引进、聘请有实践经验的专业技术人员、高技能人才担任专职或者兼职专业课教师"⟩
theorem rule_f6abd23a9fe9_14 (e : Evidence) (c : Claim) :
    review check_f6abd23a9fe9_14 e c = .matchesText ↔ applies check_f6abd23a9fe9_14 e c :=
  matches_iff check_f6abd23a9fe9_14 e c
example : tests check_f6abd23a9fe9_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文节选
第三十四条（节选）　鼓励企业实行职业技能培训与考核评价、工资待遇相结合的激励机制。
鼓励事项
-/
def check_f6abd23a9fe9_34 : Rule := ⟨.encourage, "", none, "企业实行职业技能培训与考核评价、工资待遇相结合的激励机制"⟩
theorem rule_f6abd23a9fe9_34 (e : Evidence) (c : Claim) :
    review check_f6abd23a9fe9_34 e c = .matchesText ↔ applies check_f6abd23a9fe9_34 e c :=
  matches_iff check_f6abd23a9fe9_34 e c
example : tests check_f6abd23a9fe9_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bf15db7379ad
原文节选
第十条（节选）　鼓励企业、行业组织采取独资、合资、合作等方式依法举办或者参与举办职业院校。
鼓励事项
-/
def check_e16403980e23_10 : Rule := ⟨.encourage, "", none, "企业、行业组织采取独资、合资、合作等方式依法举办或者参与举办职业院校"⟩
theorem rule_e16403980e23_10 (e : Evidence) (c : Claim) :
    review check_e16403980e23_10 e c = .matchesText ↔ applies check_e16403980e23_10 e c :=
  matches_iff check_e16403980e23_10 e c
example : tests check_e16403980e23_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第七条（节选）　鼓励和支持开发利用新能源、可再生能源。
鼓励与支持事项
-/
def check_1787aa1f89ec_7 : Rule := ⟨.both, "", none, "开发利用新能源、可再生能源"⟩
theorem rule_1787aa1f89ec_7 (e : Evidence) (c : Claim) :
    review check_1787aa1f89ec_7 e c = .matchesText ↔ applies check_1787aa1f89ec_7 e c :=
  matches_iff check_1787aa1f89ec_7 e c
example : tests check_1787aa1f89ec_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第十三条（节选）　鼓励企业参与国家、行业和地方节能标准的制定。
鼓励事项
-/
def check_1787aa1f89ec_13 : Rule := ⟨.encourage, "", none, "企业参与国家、行业和地方节能标准的制定"⟩
theorem rule_1787aa1f89ec_13 (e : Evidence) (c : Claim) :
    review check_1787aa1f89ec_13 e c = .matchesText ↔ applies check_1787aa1f89ec_13 e c :=
  matches_iff check_1787aa1f89ec_13 e c
example : tests check_1787aa1f89ec_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第十七条（节选）　鼓励行业协会在行业节能规划、行业节能标准制定和实施、行业节能技术推广、节能宣传培训、信息咨询等方面发挥作用。
鼓励事项
-/
def check_1787aa1f89ec_17 : Rule := ⟨.encourage, "", none, "行业协会在行业节能规划、行业节能标准制定和实施、行业节能技术推广、节能宣传培训、信息咨询等方面发挥作用"⟩
theorem rule_1787aa1f89ec_17 (e : Evidence) (c : Claim) :
    review check_1787aa1f89ec_17 e c = .matchesText ↔ applies check_1787aa1f89ec_17 e c :=
  matches_iff check_1787aa1f89ec_17 e c
example : tests check_1787aa1f89ec_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第六条（节选）　鼓励和支持社会力量通过依法举办机构和捐赠、资助、志愿服务等方式参与院前医疗急救服务活动。
鼓励与支持事项
-/
def check_459dbc8a5f25_6 : Rule := ⟨.both, "", none, "社会力量通过依法举办机构和捐赠、资助、志愿服务等方式参与院前医疗急救服务活动"⟩
theorem rule_459dbc8a5f25_6 (e : Evidence) (c : Claim) :
    review check_459dbc8a5f25_6 e c = .matchesText ↔ applies check_459dbc8a5f25_6 e c :=
  matches_iff check_459dbc8a5f25_6 e c
example : tests check_459dbc8a5f25_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第十二条（节选）　鼓励有条件的地区配备或者利用航空器、医疗船开展院前医疗急救服务。
鼓励事项
-/
def check_459dbc8a5f25_12 : Rule := ⟨.encourage, "", some "有条件的", "地区配备或者利用航空器、医疗船开展院前医疗急救服务"⟩
theorem rule_459dbc8a5f25_12 (e : Evidence) (c : Claim) :
    review check_459dbc8a5f25_12 e c = .matchesText ↔ applies check_459dbc8a5f25_12 e c :=
  matches_iff check_459dbc8a5f25_12 e c
example : tests check_459dbc8a5f25_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第二十六条（节选）　鼓励个人或者志愿服务组织、志愿服务团队参与院前医疗急救服务公益性宣传、急救知识普及等志愿服务活动。
鼓励事项
-/
def check_459dbc8a5f25_26 : Rule := ⟨.encourage, "", none, "个人或者志愿服务组织、志愿服务团队参与院前医疗急救服务公益性宣传、急救知识普及等志愿服务活动"⟩
theorem rule_459dbc8a5f25_26 (e : Evidence) (c : Claim) :
    review check_459dbc8a5f25_26 e c = .matchesText ↔ applies check_459dbc8a5f25_26 e c :=
  matches_iff check_459dbc8a5f25_26 e c
example : tests check_459dbc8a5f25_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文节选
第二十八条（节选）　鼓励非机动车所有人或者使用人投保车辆第三者责任保险、财产损失保险和驾乘人员人身意外伤害保险。
鼓励事项
-/
def check_019cb12078a6_28 : Rule := ⟨.encourage, "", none, "非机动车所有人或者使用人投保车辆第三者责任保险、财产损失保险和驾乘人员人身意外伤害保险"⟩
theorem rule_019cb12078a6_28 (e : Evidence) (c : Claim) :
    review check_019cb12078a6_28 e c = .matchesText ↔ applies check_019cb12078a6_28 e c :=
  matches_iff check_019cb12078a6_28 e c
example : tests check_019cb12078a6_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文节选
第二十九条（节选）　鼓励电动自行车生产企业、销售者和维修单位采取以旧换新、折价回购等方式回收废旧蓄电池。
鼓励事项
-/
def check_019cb12078a6_29 : Rule := ⟨.encourage, "", none, "电动自行车生产企业、销售者和维修单位采取以旧换新、折价回购等方式回收废旧蓄电池"⟩
theorem rule_019cb12078a6_29 (e : Evidence) (c : Claim) :
    review check_019cb12078a6_29 e c = .matchesText ↔ applies check_019cb12078a6_29 e c :=
  matches_iff check_019cb12078a6_29 e c
example : tests check_019cb12078a6_29 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第三十条（节选）　鼓励、支持社会组织和个人通过捐赠、志愿服务等方式开展家庭关系指导和矛盾化解、法律政策和心理健康咨询、心理辅导、庇护救助等服务。
鼓励与支持事项
-/
def check_12ca3594e2e8_30 : Rule := ⟨.both, "", none, "社会组织和个人通过捐赠、志愿服务等方式开展家庭关系指导和矛盾化解、法律政策和心理健康咨询、心理辅导、庇护救助等服务"⟩
theorem rule_12ca3594e2e8_30 (e : Evidence) (c : Claim) :
    review check_12ca3594e2e8_30 e c = .matchesText ↔ applies check_12ca3594e2e8_30 e c :=
  matches_iff check_12ca3594e2e8_30 e c
example : tests check_12ca3594e2e8_30 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第三十一条（节选）　鼓励、支持企业单位设立爱心岗位,为受害人创造就业机会。
鼓励与支持事项
-/
def check_12ca3594e2e8_31 : Rule := ⟨.both, "", none, "企业单位设立爱心岗位,为受害人创造就业机会"⟩
theorem rule_12ca3594e2e8_31 (e : Evidence) (c : Claim) :
    review check_12ca3594e2e8_31 e c = .matchesText ↔ applies check_12ca3594e2e8_31 e c :=
  matches_iff check_12ca3594e2e8_31 e c
example : tests check_12ca3594e2e8_31 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
