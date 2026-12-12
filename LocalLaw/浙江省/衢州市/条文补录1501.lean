import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文节选
第七条（节选）　鼓励公民、法人和其他组织通过捐赠、资助和志愿服务等形式参与信安湖保护活动。
鼓励事项
-/
def check_13b9d075f0b8_7 : Rule := ⟨.encourage, "", none, "公民、法人和其他组织通过捐赠、资助和志愿服务等形式参与信安湖保护活动"⟩
theorem rule_13b9d075f0b8_7 (e : Evidence) (c : Claim) :
    review check_13b9d075f0b8_7 e c = .matchesText ↔ applies check_13b9d075f0b8_7 e c :=
  matches_iff check_13b9d075f0b8_7 e c
example : tests check_13b9d075f0b8_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第八条（节选）　鼓励单位和个人参与南孔文化传承发展工作。
鼓励事项
-/
def check_a7216d840af1_8 : Rule := ⟨.encourage, "", none, "单位和个人参与南孔文化传承发展工作"⟩
theorem rule_a7216d840af1_8 (e : Evidence) (c : Claim) :
    review check_a7216d840af1_8 e c = .matchesText ↔ applies check_a7216d840af1_8 e c :=
  matches_iff check_a7216d840af1_8 e c
example : tests check_a7216d840af1_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第二十六条（节选）　鼓励各级各类学校将南孔文化融入教学活动、社会实践和校园建设。
鼓励事项
-/
def check_a7216d840af1_26 : Rule := ⟨.encourage, "", none, "各级各类学校将南孔文化融入教学活动、社会实践和校园建设"⟩
theorem rule_a7216d840af1_26 (e : Evidence) (c : Claim) :
    review check_a7216d840af1_26 e c = .matchesText ↔ applies check_a7216d840af1_26 e c :=
  matches_iff check_a7216d840af1_26 e c
example : tests check_a7216d840af1_26 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第七条（节选）　鼓励组织和个人设立乡镇（街道）、村（社区）围棋协会。
鼓励事项
-/
def check_1c458dddcc82_7 : Rule := ⟨.encourage, "", none, "组织和个人设立乡镇（街道）、村（社区）围棋协会"⟩
theorem rule_1c458dddcc82_7 (e : Evidence) (c : Claim) :
    review check_1c458dddcc82_7 e c = .matchesText ↔ applies check_1c458dddcc82_7 e c :=
  matches_iff check_1c458dddcc82_7 e c
example : tests check_1c458dddcc82_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第十二条（节选）　鼓励组织和个人创作体现衢州烂柯围棋文化元素的文学、美术、书法、音乐、舞蹈、影视、戏剧、游戏和动漫等文化艺术作品。
鼓励事项
-/
def check_1c458dddcc82_12 : Rule := ⟨.encourage, "", none, "组织和个人创作体现衢州烂柯围棋文化元素的文学、美术、书法、音乐、舞蹈、影视、戏剧、游戏和动漫等文化艺术作品"⟩
theorem rule_1c458dddcc82_12 (e : Evidence) (c : Claim) :
    review check_1c458dddcc82_12 e c = .matchesText ↔ applies check_1c458dddcc82_12 e c :=
  matches_iff check_1c458dddcc82_12 e c
example : tests check_1c458dddcc82_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第十七条（节选）　鼓励学校成立围棋社团和组建围棋队伍。
鼓励事项
-/
def check_1c458dddcc82_17 : Rule := ⟨.encourage, "", none, "学校成立围棋社团和组建围棋队伍"⟩
theorem rule_1c458dddcc82_17 (e : Evidence) (c : Claim) :
    review check_1c458dddcc82_17 e c = .matchesText ↔ applies check_1c458dddcc82_17 e c :=
  matches_iff check_1c458dddcc82_17 e c
example : tests check_1c458dddcc82_17 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第二十五条（节选）　支持组建围棋队伍代表衢州参加全国性围棋赛事。
支持事项
-/
def check_1c458dddcc82_25 : Rule := ⟨.support, "", none, "组建围棋队伍代表衢州参加全国性围棋赛事"⟩
theorem rule_1c458dddcc82_25 (e : Evidence) (c : Claim) :
    review check_1c458dddcc82_25 e c = .matchesText ↔ applies check_1c458dddcc82_25 e c :=
  matches_iff check_1c458dddcc82_25 e c
example : tests check_1c458dddcc82_25 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第三十三条（节选）　鼓励各类公共服务机构为围棋企业提供创业培训与辅导、知识产权保护、信用服务、人才引进和对外合作等服务。
鼓励事项
-/
def check_1c458dddcc82_33 : Rule := ⟨.encourage, "", none, "各类公共服务机构为围棋企业提供创业培训与辅导、知识产权保护、信用服务、人才引进和对外合作等服务"⟩
theorem rule_1c458dddcc82_33 (e : Evidence) (c : Claim) :
    review check_1c458dddcc82_33 e c = .matchesText ↔ applies check_1c458dddcc82_33 e c :=
  matches_iff check_1c458dddcc82_33 e c
example : tests check_1c458dddcc82_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第三十四条（节选）　鼓励社会力量投资烂柯围棋文化产业。
鼓励事项
-/
def check_1c458dddcc82_34 : Rule := ⟨.encourage, "", none, "社会力量投资烂柯围棋文化产业"⟩
theorem rule_1c458dddcc82_34 (e : Evidence) (c : Claim) :
    review check_1c458dddcc82_34 e c = .matchesText ↔ applies check_1c458dddcc82_34 e c :=
  matches_iff check_1c458dddcc82_34 e c
example : tests check_1c458dddcc82_34 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第三十五条（节选）　鼓励银行业金融机构开展围棋企业应收账款、知识产权等质押贷款创新。
鼓励事项
-/
def check_1c458dddcc82_35 : Rule := ⟨.encourage, "", none, "银行业金融机构开展围棋企业应收账款、知识产权等质押贷款创新"⟩
theorem rule_1c458dddcc82_35 (e : Evidence) (c : Claim) :
    review check_1c458dddcc82_35 e c = .matchesText ↔ applies check_1c458dddcc82_35 e c :=
  matches_iff check_1c458dddcc82_35 e c
example : tests check_1c458dddcc82_35 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第三十六条（节选）　鼓励围棋企业与高等院校、科研机构合作建立围棋产品研发中心。
鼓励事项
-/
def check_1c458dddcc82_36 : Rule := ⟨.encourage, "", none, "围棋企业与高等院校、科研机构合作建立围棋产品研发中心"⟩
theorem rule_1c458dddcc82_36 (e : Evidence) (c : Claim) :
    review check_1c458dddcc82_36 e c = .matchesText ↔ applies check_1c458dddcc82_36 e c :=
  matches_iff check_1c458dddcc82_36 e c
example : tests check_1c458dddcc82_36 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第三十九条（节选）　支持围棋企业和个人通过技术研发和创新形成自主知识产权。
支持事项
-/
def check_1c458dddcc82_39 : Rule := ⟨.support, "", none, "围棋企业和个人通过技术研发和创新形成自主知识产权"⟩
theorem rule_1c458dddcc82_39 (e : Evidence) (c : Claim) :
    review check_1c458dddcc82_39 e c = .matchesText ↔ applies check_1c458dddcc82_39 e c :=
  matches_iff check_1c458dddcc82_39 e c
example : tests check_1c458dddcc82_39 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第二十八条（节选）　鼓励旅游经营者参与开发有本地特色的历史文化名城名镇名村、传统村落、历史文化街区旅游路线和旅游产品。
鼓励事项
-/
def check_6479b605db2b_28 : Rule := ⟨.encourage, "", none, "旅游经营者参与开发有本地特色的历史文化名城名镇名村、传统村落、历史文化街区旅游路线和旅游产品"⟩
theorem rule_6479b605db2b_28 (e : Evidence) (c : Claim) :
    review check_6479b605db2b_28 e c = .matchesText ↔ applies check_6479b605db2b_28 e c :=
  matches_iff check_6479b605db2b_28 e c
example : tests check_6479b605db2b_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第三十三条（节选）　鼓励志愿者、志愿者服务组织参与生态环境保护、文化宣传、全民健身、全民绿化等国际花园城市促进相关的志愿服务工作。
鼓励事项
-/
def check_6479b605db2b_33 : Rule := ⟨.encourage, "", none, "志愿者、志愿者服务组织参与生态环境保护、文化宣传、全民健身、全民绿化等国际花园城市促进相关的志愿服务工作"⟩
theorem rule_6479b605db2b_33 (e : Evidence) (c : Claim) :
    review check_6479b605db2b_33 e c = .matchesText ↔ applies check_6479b605db2b_33 e c :=
  matches_iff check_6479b605db2b_33 e c
example : tests check_6479b605db2b_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第四十四条（节选）　鼓励、支持海绵城市、儿童友好城市、无障碍城市、无废城市等城市建设工作。
鼓励与支持事项
-/
def check_6479b605db2b_44 : Rule := ⟨.both, "", none, "海绵城市、儿童友好城市、无障碍城市、无废城市等城市建设工作"⟩
theorem rule_6479b605db2b_44 (e : Evidence) (c : Claim) :
    review check_6479b605db2b_44 e c = .matchesText ↔ applies check_6479b605db2b_44 e c :=
  matches_iff check_6479b605db2b_44 e c
example : tests check_6479b605db2b_44 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文节选
第五条（节选）　鼓励机场、车站、码头、旅游景区等公共场所的经营或者管理单位加强市容和环境卫生方面的宣传教育。
鼓励事项
-/
def check_982e4f2c8726_5 : Rule := ⟨.encourage, "", none, "机场、车站、码头、旅游景区等公共场所的经营或者管理单位加强市容和环境卫生方面的宣传教育"⟩
theorem rule_982e4f2c8726_5 (e : Evidence) (c : Claim) :
    review check_982e4f2c8726_5 e c = .matchesText ↔ applies check_982e4f2c8726_5 e c :=
  matches_iff check_982e4f2c8726_5 e c
example : tests check_982e4f2c8726_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6165a6ae016168bb8283008b
原文节选
第四条（节选）　鼓励设立公益性基金。
鼓励事项
-/
def check_18d95c5a4659_4 : Rule := ⟨.encourage, "", none, "设立公益性基金"⟩
theorem rule_18d95c5a4659_4 (e : Evidence) (c : Claim) :
    review check_18d95c5a4659_4 e c = .matchesText ↔ applies check_18d95c5a4659_4 e c :=
  matches_iff check_18d95c5a4659_4 e c
example : tests check_18d95c5a4659_4 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第十四条（节选）　鼓励农村集体经济组织依法使用集体所有土地为本组织成员建设非营利性居家养老服务用房。
鼓励事项
-/
def check_e7d352b9b692_14 : Rule := ⟨.encourage, "", none, "农村集体经济组织依法使用集体所有土地为本组织成员建设非营利性居家养老服务用房"⟩
theorem rule_e7d352b9b692_14 (e : Evidence) (c : Claim) :
    review check_e7d352b9b692_14 e c = .matchesText ↔ applies check_e7d352b9b692_14 e c :=
  matches_iff check_e7d352b9b692_14 e c
example : tests check_e7d352b9b692_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第三十二条（节选）　鼓励用人单位在同等条件下优先招用有良好志愿服务记录的志愿者。
鼓励事项
-/
def check_e7d352b9b692_32 : Rule := ⟨.encourage, "", none, "用人单位在同等条件下优先招用有良好志愿服务记录的志愿者"⟩
theorem rule_e7d352b9b692_32 (e : Evidence) (c : Claim) :
    review check_e7d352b9b692_32 e c = .matchesText ↔ applies check_e7d352b9b692_32 e c :=
  matches_iff check_e7d352b9b692_32 e c
example : tests check_e7d352b9b692_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市工业固体废物管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215ab6fb81f58
原文节选
第八条（节选）　鼓励社会力量依法投资、建设、运营工业危险废物收集转运中心和一般工业固体废物二次分拣中心。
鼓励事项
-/
def check_411f5f8d79e5_8 : Rule := ⟨.encourage, "", none, "社会力量依法投资、建设、运营工业危险废物收集转运中心和一般工业固体废物二次分拣中心"⟩
theorem rule_411f5f8d79e5_8 (e : Evidence) (c : Claim) :
    review check_411f5f8d79e5_8 e c = .matchesText ↔ applies check_411f5f8d79e5_8 e c :=
  matches_iff check_411f5f8d79e5_8 e c
example : tests check_411f5f8d79e5_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市市区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
原文节选
第二十三条（节选）　鼓励电动自行车销售者、所有人或者使用人投保车辆第三者责任保险、驾乘人员人身意外伤害保险、盗抢险等险种。
鼓励事项
-/
def check_1fa2ea23285b_23 : Rule := ⟨.encourage, "", none, "电动自行车销售者、所有人或者使用人投保车辆第三者责任保险、驾乘人员人身意外伤害保险、盗抢险等险种"⟩
theorem rule_1fa2ea23285b_23 (e : Evidence) (c : Claim) :
    review check_1fa2ea23285b_23 e c = .matchesText ↔ applies check_1fa2ea23285b_23 e c :=
  matches_iff check_1fa2ea23285b_23 e c
example : tests check_1fa2ea23285b_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第二十三条（节选）　鼓励有关单位为志愿服务组织和志愿者开展志愿服务工作提供便利和保障。
鼓励事项
-/
def check_96feec3a0e45_23 : Rule := ⟨.encourage, "", none, "有关单位为志愿服务组织和志愿者开展志愿服务工作提供便利和保障"⟩
theorem rule_96feec3a0e45_23 (e : Evidence) (c : Claim) :
    review check_96feec3a0e45_23 e c = .matchesText ↔ applies check_96feec3a0e45_23 e c :=
  matches_iff check_96feec3a0e45_23 e c
example : tests check_96feec3a0e45_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文节选
第八条（节选）　支持社会化心理健康服务机构为残疾人及其家属提供心理健康服务。
支持事项
-/
def check_fd92070b0ad0_8 : Rule := ⟨.support, "", none, "社会化心理健康服务机构为残疾人及其家属提供心理健康服务"⟩
theorem rule_fd92070b0ad0_8 (e : Evidence) (c : Claim) :
    review check_fd92070b0ad0_8 e c = .matchesText ↔ applies check_fd92070b0ad0_8 e c :=
  matches_iff check_fd92070b0ad0_8 e c
example : tests check_fd92070b0ad0_8 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文节选
第十四条（节选）　鼓励医疗机构设置盲人医疗按摩岗位。
鼓励事项
-/
def check_fd92070b0ad0_14 : Rule := ⟨.encourage, "", none, "医疗机构设置盲人医疗按摩岗位"⟩
theorem rule_fd92070b0ad0_14 (e : Evidence) (c : Claim) :
    review check_fd92070b0ad0_14 e c = .matchesText ↔ applies check_fd92070b0ad0_14 e c :=
  matches_iff check_fd92070b0ad0_14 e c
example : tests check_fd92070b0ad0_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5
原文节选
第七条（节选）　鼓励电梯制造、销售、安装、使用、维护保养等单位投保电梯安全责任保险；
鼓励事项
-/
def check_3bfcc3faa787_7 : Rule := ⟨.encourage, "", none, "电梯制造、销售、安装、使用、维护保养等单位投保电梯安全责任保险"⟩
theorem rule_3bfcc3faa787_7 (e : Evidence) (c : Claim) :
    review check_3bfcc3faa787_7 e c = .matchesText ↔ applies check_3bfcc3faa787_7 e c :=
  matches_iff check_3bfcc3faa787_7 e c
example : tests check_3bfcc3faa787_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第二十六条（节选）　支持中国人民银行驻衢机构参与个人碳账户系统建设。
支持事项
-/
def check_4d16a80d1738_26 : Rule := ⟨.support, "", none, "中国人民银行驻衢机构参与个人碳账户系统建设"⟩
theorem rule_4d16a80d1738_26 (e : Evidence) (c : Claim) :
    review check_4d16a80d1738_26 e c = .matchesText ↔ applies check_4d16a80d1738_26 e c :=
  matches_iff check_4d16a80d1738_26 e c
example : tests check_4d16a80d1738_26 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第十六条（节选）　支持科创平台结合产业需求引进高层次科学技术人才。
支持事项
-/
def check_0cd8da420cc0_16 : Rule := ⟨.support, "", none, "科创平台结合产业需求引进高层次科学技术人才"⟩
theorem rule_0cd8da420cc0_16 (e : Evidence) (c : Claim) :
    review check_0cd8da420cc0_16 e c = .matchesText ↔ applies check_0cd8da420cc0_16 e c :=
  matches_iff check_0cd8da420cc0_16 e c
example : tests check_0cd8da420cc0_16 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第二十八条（节选）　鼓励商业银行等金融机构在科创平台集聚区域或者产业孵化园设立科技支行等特色机构；
鼓励事项
-/
def check_0cd8da420cc0_28 : Rule := ⟨.encourage, "", none, "商业银行等金融机构在科创平台集聚区域或者产业孵化园设立科技支行等特色机构"⟩
theorem rule_0cd8da420cc0_28 (e : Evidence) (c : Claim) :
    review check_0cd8da420cc0_28 e c = .matchesText ↔ applies check_0cd8da420cc0_28 e c :=
  matches_iff check_0cd8da420cc0_28 e c
example : tests check_0cd8da420cc0_28 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
