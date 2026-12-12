import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《贵阳市产业工人队伍服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060d399bd0189
原文节选
第五条（节选）　鼓励和支持各类社会组织为产业工人提供个性化、多样化服务。
鼓励与支持事项
-/
def check_4877aba88b40_5 : Rule := ⟨.both, "", none, "各类社会组织为产业工人提供个性化、多样化服务"⟩
theorem rule_4877aba88b40_5 (e : Evidence) (c : Claim) :
    review check_4877aba88b40_5 e c = .matchesText ↔ applies check_4877aba88b40_5 e c :=
  matches_iff check_4877aba88b40_5 e c
example : tests check_4877aba88b40_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市产业工人队伍服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060d399bd0189
原文节选
第十四条（节选）　支持企业建立基于岗位价值、能力素质、创新创造、业绩贡献的薪酬分配机制。
支持事项
-/
def check_4877aba88b40_14 : Rule := ⟨.support, "", none, "企业建立基于岗位价值、能力素质、创新创造、业绩贡献的薪酬分配机制"⟩
theorem rule_4877aba88b40_14 (e : Evidence) (c : Claim) :
    review check_4877aba88b40_14 e c = .matchesText ↔ applies check_4877aba88b40_14 e c :=
  matches_iff check_4877aba88b40_14 e c
example : tests check_4877aba88b40_14 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文节选
第十一条（节选）　鼓励租赁当事人使用住房租赁合同示范文本。
鼓励事项
-/
def check_ced654bb83db_11 : Rule := ⟨.encourage, "", none, "租赁当事人使用住房租赁合同示范文本"⟩
theorem rule_ced654bb83db_11 (e : Evidence) (c : Claim) :
    review check_ced654bb83db_11 e c = .matchesText ↔ applies check_ced654bb83db_11 e c :=
  matches_iff check_ced654bb83db_11 e c
example : tests check_ced654bb83db_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市促进旅游业发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d20e047661
原文节选
第十二条（节选）　鼓励市外、境外企业通过投资、兼并、参股、收购、迁移总部等方式来本市开展旅游经营活动。
鼓励事项
-/
def check_fbcf66140d21_12 : Rule := ⟨.encourage, "", none, "市外、境外企业通过投资、兼并、参股、收购、迁移总部等方式来本市开展旅游经营活动"⟩
theorem rule_fbcf66140d21_12 (e : Evidence) (c : Claim) :
    review check_fbcf66140d21_12 e c = .matchesText ↔ applies check_fbcf66140d21_12 e c :=
  matches_iff check_fbcf66140d21_12 e c
example : tests check_fbcf66140d21_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市健康医疗大数据应用发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d4510f76a0
原文节选
第十六条（节选）　鼓励有条件的卫生健康机构应用健康医疗大数据开展辅助诊疗、慢性非传染性疾病诊疗和康复护理等专业服务。
鼓励事项
-/
def check_704c7a13bc7c_16 : Rule := ⟨.encourage, "", some "有条件的", "卫生健康机构应用健康医疗大数据开展辅助诊疗、慢性非传染性疾病诊疗和康复护理等专业服务"⟩
theorem rule_704c7a13bc7c_16 (e : Evidence) (c : Claim) :
    review check_704c7a13bc7c_16 e c = .matchesText ↔ applies check_704c7a13bc7c_16 e c :=
  matches_iff check_704c7a13bc7c_16 e c
example : tests check_704c7a13bc7c_16 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市健康医疗大数据应用发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d4510f76a0
原文节选
第二十四条（节选）　鼓励教学科研机构与卫生健康等有关主管部门、卫生健康机构和健康医疗服务企业合作,开展健康医疗大数据应用发展技术研究和成果转化,建立健康医疗大数据应用创新创业、教育培训和应用示范基地。
鼓励事项
-/
def check_704c7a13bc7c_24 : Rule := ⟨.encourage, "", none, "教学科研机构与卫生健康等有关主管部门、卫生健康机构和健康医疗服务企业合作,开展健康医疗大数据应用发展技术研究和成果转化,建立健康医疗大数据应用创新创业、教育培训和应用示范基地"⟩
theorem rule_704c7a13bc7c_24 (e : Evidence) (c : Claim) :
    review check_704c7a13bc7c_24 e c = .matchesText ↔ applies check_704c7a13bc7c_24 e c :=
  matches_iff check_704c7a13bc7c_24 e c
example : tests check_704c7a13bc7c_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第二十二条（节选）　鼓励利用广场、学校操场、城市绿地等地下空间进行停车场、污水处理厂等市政公共服务设施的开发建设。
鼓励事项
-/
def check_6af9e89ced0c_22 : Rule := ⟨.encourage, "", none, "利用广场、学校操场、城市绿地等地下空间进行停车场、污水处理厂等市政公共服务设施的开发建设"⟩
theorem rule_6af9e89ced0c_22 (e : Evidence) (c : Claim) :
    review check_6af9e89ced0c_22 e c = .matchesText ↔ applies check_6af9e89ced0c_22 e c :=
  matches_iff check_6af9e89ced0c_22 e c
example : tests check_6af9e89ced0c_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文节选
第三十二条（节选）　鼓励动物诊疗机构、宠物训练机构开展科学养犬专业服务。
鼓励事项
-/
def check_36189ff49cb2_32 : Rule := ⟨.encourage, "", none, "动物诊疗机构、宠物训练机构开展科学养犬专业服务"⟩
theorem rule_36189ff49cb2_32 (e : Evidence) (c : Claim) :
    review check_36189ff49cb2_32 e c = .matchesText ↔ applies check_36189ff49cb2_32 e c :=
  matches_iff check_36189ff49cb2_32 e c
example : tests check_36189ff49cb2_32 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文节选
第三十七条（节选）　鼓励单位和个人领养健康的无主犬只。
鼓励事项
-/
def check_36189ff49cb2_37 : Rule := ⟨.encourage, "", none, "单位和个人领养健康的无主犬只"⟩
theorem rule_36189ff49cb2_37 (e : Evidence) (c : Claim) :
    review check_36189ff49cb2_37 e c = .matchesText ↔ applies check_36189ff49cb2_37 e c :=
  matches_iff check_36189ff49cb2_37 e c
example : tests check_36189ff49cb2_37 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第十条（节选）　鼓励社会资本参与生活垃圾分类设施建设。
鼓励事项
-/
def check_2e9920133357_10 : Rule := ⟨.encourage, "", none, "社会资本参与生活垃圾分类设施建设"⟩
theorem rule_2e9920133357_10 (e : Evidence) (c : Claim) :
    review check_2e9920133357_10 e c = .matchesText ↔ applies check_2e9920133357_10 e c :=
  matches_iff check_2e9920133357_10 e c
example : tests check_2e9920133357_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第十八条（节选）　鼓励寄件人使用可降解、可重复和易回收的环保包装物。
鼓励事项
-/
def check_2e9920133357_18 : Rule := ⟨.encourage, "", none, "寄件人使用可降解、可重复和易回收的环保包装物"⟩
theorem rule_2e9920133357_18 (e : Evidence) (c : Claim) :
    review check_2e9920133357_18 e c = .matchesText ↔ applies check_2e9920133357_18 e c :=
  matches_iff check_2e9920133357_18 e c
example : tests check_2e9920133357_18 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文节选
第六条（节选）　鼓励、支持公众参与大气污染防治和对管理、服务、执法等活动的监督。
鼓励与支持事项
-/
def check_660c78b131a2_6 : Rule := ⟨.both, "", none, "公众参与大气污染防治和对管理、服务、执法等活动的监督"⟩
theorem rule_660c78b131a2_6 (e : Evidence) (c : Claim) :
    review check_660c78b131a2_6 e c = .matchesText ↔ applies check_660c78b131a2_6 e c :=
  matches_iff check_660c78b131a2_6 e c
example : tests check_660c78b131a2_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d40e7279f2
原文节选
第七条（节选）　鼓励行政机关在政府数据共享开放工作中先行先试、探索创新。
鼓励事项
-/
def check_d1a988b059d1_7 : Rule := ⟨.encourage, "", none, "行政机关在政府数据共享开放工作中先行先试、探索创新"⟩
theorem rule_d1a988b059d1_7 (e : Evidence) (c : Claim) :
    review check_d1a988b059d1_7 e c = .matchesText ↔ applies check_d1a988b059d1_7 e c :=
  matches_iff check_d1a988b059d1_7 e c
example : tests check_d1a988b059d1_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第八条（节选）　鼓励民用建筑项目采用太阳能、地热能、地表水源热能、污水源热能等可再生能源。
鼓励事项
-/
def check_83ead596ad44_8 : Rule := ⟨.encourage, "", none, "民用建筑项目采用太阳能、地热能、地表水源热能、污水源热能等可再生能源"⟩
theorem rule_83ead596ad44_8 (e : Evidence) (c : Claim) :
    review check_83ead596ad44_8 e c = .matchesText ↔ applies check_83ead596ad44_8 e c :=
  matches_iff check_83ead596ad44_8 e c
example : tests check_83ead596ad44_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第十二条（节选）　鼓励具备条件的民用建筑采用集中供暖制冷方式。
鼓励事项
-/
def check_83ead596ad44_12 : Rule := ⟨.encourage, "", some "具备条件的", "民用建筑采用集中供暖制冷方式"⟩
theorem rule_83ead596ad44_12 (e : Evidence) (c : Claim) :
    review check_83ead596ad44_12 e c = .matchesText ↔ applies check_83ead596ad44_12 e c :=
  matches_iff check_83ead596ad44_12 e c
example : tests check_83ead596ad44_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文节选
第五条（节选）　鼓励、支持社会力量开展消防公益宣传、火灾预防、消防安全救助等消防志愿服务活动。
鼓励与支持事项
-/
def check_cf892b4be120_5 : Rule := ⟨.both, "", none, "社会力量开展消防公益宣传、火灾预防、消防安全救助等消防志愿服务活动"⟩
theorem rule_cf892b4be120_5 (e : Evidence) (c : Claim) :
    review check_cf892b4be120_5 e c = .matchesText ↔ applies check_cf892b4be120_5 e c :=
  matches_iff check_cf892b4be120_5 e c
example : tests check_cf892b4be120_5 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市环城林带建设保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655c2e181d7f
原文节选
第六条（节选）　鼓励社会各界投资建设、保护环城林带。
鼓励事项
-/
def check_3fda07564dcd_6 : Rule := ⟨.encourage, "", none, "社会各界投资建设、保护环城林带"⟩
theorem rule_3fda07564dcd_6 (e : Evidence) (c : Claim) :
    review check_3fda07564dcd_6 e c = .matchesText ↔ applies check_3fda07564dcd_6 e c :=
  matches_iff check_3fda07564dcd_6 e c
example : tests check_3fda07564dcd_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第二十二条（节选）　鼓励实行居（村）民委员会与业主委员会交叉任职。
鼓励事项
-/
def check_9eca3a134421_22 : Rule := ⟨.encourage, "", none, "实行居（村）民委员会与业主委员会交叉任职"⟩
theorem rule_9eca3a134421_22 (e : Evidence) (c : Claim) :
    review check_9eca3a134421_22 e c = .matchesText ↔ applies check_9eca3a134421_22 e c :=
  matches_iff check_9eca3a134421_22 e c
example : tests check_9eca3a134421_22 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第二十三条（节选）　鼓励、支持有条件的驻社区单位整合内部设施资源向社区居民开放。
鼓励与支持事项
-/
def check_9eca3a134421_23 : Rule := ⟨.both, "", some "有条件的", "驻社区单位整合内部设施资源向社区居民开放"⟩
theorem rule_9eca3a134421_23 (e : Evidence) (c : Claim) :
    review check_9eca3a134421_23 e c = .matchesText ↔ applies check_9eca3a134421_23 e c :=
  matches_iff check_9eca3a134421_23 e c
example : tests check_9eca3a134421_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163
原文节选
第九条（节选）　支持有关社会组织、企业事业单位和科技人员进行科普研究、科普创作和科普推广；
支持事项
-/
def check_c61c8de13d92_9 : Rule := ⟨.support, "", none, "有关社会组织、企业事业单位和科技人员进行科普研究、科普创作和科普推广"⟩
theorem rule_c61c8de13d92_9 (e : Evidence) (c : Claim) :
    review check_c61c8de13d92_9 e c = .matchesText ↔ applies check_c61c8de13d92_9 e c :=
  matches_iff check_c61c8de13d92_9 e c
example : tests check_c61c8de13d92_9 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197b0e612f90208
原文节选
第十六条（节选）　鼓励、支持企业单独或者联合科研机构、高等学校等申报、承担国家、省、市科技计划项目。
鼓励与支持事项
-/
def check_8cbb6ac70293_16 : Rule := ⟨.both, "", none, "企业单独或者联合科研机构、高等学校等申报、承担国家、省、市科技计划项目"⟩
theorem rule_8cbb6ac70293_16 (e : Evidence) (c : Claim) :
    review check_8cbb6ac70293_16 e c = .matchesText ↔ applies check_8cbb6ac70293_16 e c :=
  matches_iff check_8cbb6ac70293_16 e c
example : tests check_8cbb6ac70293_16 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市算力产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197b0b0941c54e0
原文节选
第十八条（节选）　支持算力企业采用成熟的自主可控软硬件产品。
支持事项
-/
def check_3df7a14eb5b1_18 : Rule := ⟨.support, "", none, "算力企业采用成熟的自主可控软硬件产品"⟩
theorem rule_3df7a14eb5b1_18 (e : Evidence) (c : Claim) :
    review check_3df7a14eb5b1_18 e c = .matchesText ↔ applies check_3df7a14eb5b1_18 e c :=
  matches_iff check_3df7a14eb5b1_18 e c
example : tests check_3df7a14eb5b1_18 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市算力产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197b0b0941c54e0
原文节选
第二十八条（节选）　鼓励、支持算力企业与高等学校、职业学校、科研机构共建人才实习实训基地、科研中心等。
鼓励与支持事项
-/
def check_3df7a14eb5b1_28 : Rule := ⟨.both, "", none, "算力企业与高等学校、职业学校、科研机构共建人才实习实训基地、科研中心等"⟩
theorem rule_3df7a14eb5b1_28 (e : Evidence) (c : Claim) :
    review check_3df7a14eb5b1_28 e c = .matchesText ↔ applies check_3df7a14eb5b1_28 e c :=
  matches_iff check_3df7a14eb5b1_28 e c
example : tests check_3df7a14eb5b1_28 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市算力产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197b0b0941c54e0
原文节选
第三十条（节选）　鼓励算力企业参加国内外算力高端展会、赛事、论坛等活动。
鼓励事项
-/
def check_3df7a14eb5b1_30 : Rule := ⟨.encourage, "", none, "算力企业参加国内外算力高端展会、赛事、论坛等活动"⟩
theorem rule_3df7a14eb5b1_30 (e : Evidence) (c : Claim) :
    review check_3df7a14eb5b1_30 e c = .matchesText ↔ applies check_3df7a14eb5b1_30 e c :=
  matches_iff check_3df7a14eb5b1_30 e c
example : tests check_3df7a14eb5b1_30 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第六条（节选）　鼓励自然人、法人和其他组织参与绿化的建设和保护。
鼓励事项
-/
def check_43158a6b936e_6 : Rule := ⟨.encourage, "", none, "自然人、法人和其他组织参与绿化的建设和保护"⟩
theorem rule_43158a6b936e_6 (e : Evidence) (c : Claim) :
    review check_43158a6b936e_6 e c = .matchesText ↔ applies check_43158a6b936e_6 e c :=
  matches_iff check_43158a6b936e_6 e c
example : tests check_43158a6b936e_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳综合保税区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3c7a7769b
原文节选
第十八条（节选）　鼓励、支持跨国公司在综保区设立总部和集贸易、物流、结算等功能为一体的运营中心。
鼓励与支持事项
-/
def check_61a23c41406f_18 : Rule := ⟨.both, "", none, "跨国公司在综保区设立总部和集贸易、物流、结算等功能为一体的运营中心"⟩
theorem rule_61a23c41406f_18 (e : Evidence) (c : Claim) :
    review check_61a23c41406f_18 e c = .matchesText ↔ applies check_61a23c41406f_18 e c :=
  matches_iff check_61a23c41406f_18 e c
example : tests check_61a23c41406f_18 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《贵阳高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d
原文节选
第十条（节选）　鼓励和支持金融、现代物流、服务外包、网络信息、创意设计等现代服务业以及为高新技术产业服务的其他产业的发展。
鼓励与支持事项
-/
def check_fbb5fd33cf3d_10 : Rule := ⟨.both, "", none, "金融、现代物流、服务外包、网络信息、创意设计等现代服务业以及为高新技术产业服务的其他产业的发展"⟩
theorem rule_fbb5fd33cf3d_10 (e : Evidence) (c : Claim) :
    review check_fbb5fd33cf3d_10 e c = .matchesText ↔ applies check_fbb5fd33cf3d_10 e c :=
  matches_iff check_fbb5fd33cf3d_10 e c
example : tests check_fbb5fd33cf3d_10 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
