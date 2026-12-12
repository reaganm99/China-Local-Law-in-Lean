import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第十二条（节选）　政府采购应当优先采购具有本国自主专利技术的产品。
履行方式限定核对
-/
def check_507b1c70ffe5_12 : Rule :=
  ⟨"政府采购应当", "采购具有本国自主专利技术的产品", .priority, none⟩
theorem rule_507b1c70ffe5_12 (e : Evidence) :
    review check_507b1c70ffe5_12 e = .met ↔ fulfilled check_507b1c70ffe5_12 e :=
  met_iff check_507b1c70ffe5_12 e
example : tests check_507b1c70ffe5_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第三十四条（节选）　乡镇人民代表大会代表资格审查委员会组成人员出现缺额时应当及时补充。
履行时间限定核对
-/
def check_771f7932214d_34 : Rule :=
  ⟨"乡镇人民代表大会代表资格审查委员会组成人员出现缺额时应当", "补充", .timely, none⟩
theorem rule_771f7932214d_34 (e : Evidence) :
    review check_771f7932214d_34 e = .met ↔ fulfilled check_771f7932214d_34 e :=
  met_iff check_771f7932214d_34 e
example : tests check_771f7932214d_34 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第三十四条（节选）　开展集体协商，职工方与企业发生争议的，企业方面代表组织应当及时介入，
履行时间限定核对
-/
def check_bc12a371715c_34 : Rule :=
  ⟨"开展集体协商，职工方与企业发生争议的，企业方面代表组织应当", "介入", .timely, none⟩
theorem rule_bc12a371715c_34 (e : Evidence) :
    review check_bc12a371715c_34 e = .met ↔ fulfilled check_bc12a371715c_34 e :=
  met_iff check_bc12a371715c_34 e
example : tests check_bc12a371715c_34 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文节选
第三十二条（节选）　任何单位和个人有权劝阻和向水行政、生态环境、卫生健康等有关主管部门举报污染水源、破坏或者损坏农村供水工程设施、危害农村供水工程正常运行等行为，有关部门应当及时处理。
履行时间限定核对
-/
def check_941dbcbe1aaf_32 : Rule :=
  ⟨"任何单位和个人有权劝阻和向水行政、生态环境、卫生健康等有关主管部门举报污染水源、破坏或者损坏农村供水工程设施、危害农村供水工程正常运行等行为，有关部门应当", "处理", .timely, none⟩
theorem rule_941dbcbe1aaf_32 (e : Evidence) :
    review check_941dbcbe1aaf_32 e = .met ↔ fulfilled check_941dbcbe1aaf_32 e :=
  met_iff check_941dbcbe1aaf_32 e
example : tests check_941dbcbe1aaf_32 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第二十二条（节选）　人力资源社会保障行政部门应当主动对用人单位开展日常巡视检查，
履行方式限定核对
-/
def check_65bb8addd3c0_22 : Rule :=
  ⟨"人力资源社会保障行政部门应当", "对用人单位开展日常巡视检查", .proactive, none⟩
theorem rule_65bb8addd3c0_22 (e : Evidence) :
    review check_65bb8addd3c0_22 e = .met ↔ fulfilled check_65bb8addd3c0_22 e :=
  met_iff check_65bb8addd3c0_22 e
example : tests check_65bb8addd3c0_22 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第四十三条（节选）　候选人不愿意接受提名的，应当书面向主席团提出，
履行方式限定核对
-/
def check_de57a38d7235_43 : Rule :=
  ⟨"候选人不愿意接受提名的，应当", "向主席团提出", .written, none⟩
theorem rule_de57a38d7235_43 (e : Evidence) :
    review check_de57a38d7235_43 e = .met ↔ fulfilled check_de57a38d7235_43 e :=
  met_iff check_de57a38d7235_43 e
example : tests check_de57a38d7235_43 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《广东省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164397ed569767b
原文节选
第十三条（节选）　由县级以上人民政府地方志工作机构或者乡镇人民政府、街道办事处组织编纂的志书、年鉴、地方史，其内容和编纂过程应当公开听取公民、法人或者其他组织的意见、建议,并及时反馈采纳情况。
履行方式限定核对
-/
def check_86e00acbdc40_13 : Rule :=
  ⟨"由县级以上人民政府地方志工作机构或者乡镇人民政府、街道办事处组织编纂的志书、年鉴、地方史，其内容和编纂过程应当", "听取公民、法人或者其他组织的意见、建议,并及时反馈采纳情况", .publicly, none⟩
theorem rule_86e00acbdc40_13 (e : Evidence) :
    review check_86e00acbdc40_13 e = .met ↔ fulfilled check_86e00acbdc40_13 e :=
  met_iff check_86e00acbdc40_13 e
example : tests check_86e00acbdc40_13 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第七十条（节选）　根据法律、行政法规制定、修改、废止的情况，或者本省地方性法规执法检查、立法后评估的情况，或者省人民代表大会常务委员会工作机构的建议，省人民代表大会常务委员会应当及时组织对部分地方性法规进行集中修改、废止。
履行时间限定核对
-/
def check_a9ef6a47ad76_70 : Rule :=
  ⟨"根据法律、行政法规制定、修改、废止的情况，或者本省地方性法规执法检查、立法后评估的情况，或者省人民代表大会常务委员会工作机构的建议，省人民代表大会常务委员会应当", "组织对部分地方性法规进行集中修改、废止", .timely, none⟩
theorem rule_a9ef6a47ad76_70 (e : Evidence) :
    review check_a9ef6a47ad76_70 e = .met ↔ fulfilled check_a9ef6a47ad76_70 e :=
  met_iff check_a9ef6a47ad76_70 e
example : tests check_a9ef6a47ad76_70 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省基本农田保护区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fdc440faa
原文节选
第六条（节选）　根据土地利用总体规划，铁路、公路等交通沿线以及城市和村庄、集镇建设用地周边的耕地，应当优先划入基本农田保护区；
履行方式限定核对
-/
def check_7d307a6cf9f1_6 : Rule :=
  ⟨"根据土地利用总体规划，铁路、公路等交通沿线以及城市和村庄、集镇建设用地周边的耕地，应当", "划入基本农田保护区", .priority, none⟩
theorem rule_7d307a6cf9f1_6 (e : Evidence) :
    review check_7d307a6cf9f1_6 e = .met ↔ fulfilled check_7d307a6cf9f1_6 e :=
  met_iff check_7d307a6cf9f1_6 e
example : tests check_7d307a6cf9f1_6 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第三十二条（节选）　燃油加油机维修需要破坏检定封印的，经营者应当及时告知当地计量行政主管部门，
履行时间限定核对
-/
def check_ee598fe0c04e_32 : Rule :=
  ⟨"燃油加油机维修需要破坏检定封印的，经营者应当", "告知当地计量行政主管部门", .timely, none⟩
theorem rule_ee598fe0c04e_32 (e : Evidence) :
    review check_ee598fe0c04e_32 e = .met ↔ fulfilled check_ee598fe0c04e_32 e :=
  met_iff check_ee598fe0c04e_32 e
example : tests check_ee598fe0c04e_32 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168a7e7c5b209bb
原文节选
第二条（节选）　本省各级人民代表大会及县级以上各级人民代表大会常务委员会选举或者决定任命的国家工作人员，以及各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当公开进行宪法宣誓。
履行方式限定核对
-/
def check_d806900a1916_2 : Rule :=
  ⟨"本省各级人民代表大会及县级以上各级人民代表大会常务委员会选举或者决定任命的国家工作人员，以及各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当", "进行宪法宣誓", .publicly, none⟩
theorem rule_d806900a1916_2 (e : Evidence) :
    review check_d806900a1916_2 e = .met ↔ fulfilled check_d806900a1916_2 e :=
  met_iff check_d806900a1916_2 e
example : tests check_d806900a1916_2 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文节选
第三十三条（节选）　省人民政府、珠江三角洲地区地级以上市人民政府应当每年向同级人民代表大会及其常务委员会报告实施规划纲要的工作情况和实施本条例的情况，
履行时间限定核对
-/
def check_7ac62ae1d96d_33 : Rule :=
  ⟨"省人民政府、珠江三角洲地区地级以上市人民政府应当", "向同级人民代表大会及其常务委员会报告实施规划纲要的工作情况和实施本条例的情况", .annual, none⟩
theorem rule_7ac62ae1d96d_33 (e : Evidence) :
    review check_7ac62ae1d96d_33 e = .met ↔ fulfilled check_7ac62ae1d96d_33 e :=
  met_iff check_7ac62ae1d96d_33 e
example : tests check_7ac62ae1d96d_33 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省归侨侨眷权益保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fe24c0faf
原文节选
第十四条（节选）　报考侨务部门主管的学校及华侨、港澳居民捐资兴办的学校，应当优先录取。
履行方式限定核对
-/
def check_a17c065ff8c9_14 : Rule :=
  ⟨"报考侨务部门主管的学校及华侨、港澳居民捐资兴办的学校，应当", "录取", .priority, none⟩
theorem rule_a17c065ff8c9_14 (e : Evidence) :
    review check_a17c065ff8c9_14 e = .met ↔ fulfilled check_a17c065ff8c9_14 e :=
  met_iff check_a17c065ff8c9_14 e
example : tests check_a17c065ff8c9_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055ab37e78eb
原文节选
第十一条（节选）　在民族乡从事森林、水力、矿产等资源开发的企事业单位和个人，在同等条件下，应当优先招收或者录用当地少数民族人员。
履行方式限定核对
-/
def check_6476eff2df5f_11 : Rule :=
  ⟨"在民族乡从事森林、水力、矿产等资源开发的企事业单位和个人，在同等条件下，应当", "招收或者录用当地少数民族人员", .priority, none⟩
theorem rule_6476eff2df5f_11 (e : Evidence) :
    review check_6476eff2df5f_11 e = .met ↔ fulfilled check_6476eff2df5f_11 e :=
  met_iff check_6476eff2df5f_11 e
example : tests check_6476eff2df5f_11 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第三十条（节选）　投票结束后，每个票箱应当当场密封，
履行时间限定核对
-/
def check_d7af62f10d57_30 : Rule :=
  ⟨"投票结束后，每个票箱应当", "密封", .onSite, none⟩
theorem rule_d7af62f10d57_30 (e : Evidence) :
    review check_d7af62f10d57_30 e = .met ↔ fulfilled check_d7af62f10d57_30 e :=
  met_iff check_d7af62f10d57_30 e
example : tests check_d7af62f10d57_30 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第三十一条（节选）　任何单位和个人发现森林火灾，应当立即报告。
履行时间限定核对
-/
def check_c93d9065b1c4_31 : Rule :=
  ⟨"任何单位和个人发现森林火灾，应当", "报告", .immediate, none⟩
theorem rule_c93d9065b1c4_31 (e : Evidence) :
    review check_c93d9065b1c4_31 e = .met ↔ fulfilled check_c93d9065b1c4_31 e :=
  met_iff check_c93d9065b1c4_31 e
example : tests check_c93d9065b1c4_31 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《广东省气象管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d778021673
原文节选
第十四条（节选）　外国、境外的组织或个人单独或与境内的组织、个人合作，在我省行政区域及我省管辖的其他海域从事气象活动，须由省气象主管机构会同有关主管部门审核，报经国务院气象主管机构批准，获取的气象资料必须定期汇交给省气象主管机构。
履行时间限定核对
-/
def check_0a929c6257c0_14 : Rule :=
  ⟨"外国、境外的组织或个人单独或与境内的组织、个人合作，在我省行政区域及我省管辖的其他海域从事气象活动，须由省气象主管机构会同有关主管部门审核，报经国务院气象主管机构批准，获取的气象资料必须", "汇交给省气象主管机构", .periodic, none⟩
theorem rule_0a929c6257c0_14 (e : Evidence) :
    review check_0a929c6257c0_14 e = .met ↔ fulfilled check_0a929c6257c0_14 e :=
  met_iff check_0a929c6257c0_14 e
example : tests check_0a929c6257c0_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文节选
第十八条（节选）　总河长会议应当定期召开，
履行时间限定核对
-/
def check_acca8ae37184_18 : Rule :=
  ⟨"总河长会议应当", "召开", .periodic, none⟩
theorem rule_acca8ae37184_18 (e : Evidence) :
    review check_acca8ae37184_18 e = .met ↔ fulfilled check_acca8ae37184_18 e :=
  met_iff check_acca8ae37184_18 e
example : tests check_acca8ae37184_18 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第三十六条（节选）　组织和个人对海域使用权人掠夺性开发海洋资源，或者严重破坏海域生态环境等行为，有权向县级以上人民政府有关部门举报，有关部门应当及时核实、处理。
履行时间限定核对
-/
def check_fc170a2f30e4_36 : Rule :=
  ⟨"组织和个人对海域使用权人掠夺性开发海洋资源，或者严重破坏海域生态环境等行为，有权向县级以上人民政府有关部门举报，有关部门应当", "核实、处理", .timely, none⟩
theorem rule_fc170a2f30e4_36 (e : Evidence) :
    review check_fc170a2f30e4_36 e = .met ↔ fulfilled check_fc170a2f30e4_36 e :=
  met_iff check_fc170a2f30e4_36 e
example : tests check_fc170a2f30e4_36 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第五十一条（节选）　县级以上人民政府开发的公益性岗位，应当优先安置最低生活保障家庭有劳动能力但未就业的成员，
履行方式限定核对
-/
def check_8df9b92c80c1_51 : Rule :=
  ⟨"县级以上人民政府开发的公益性岗位，应当", "安置最低生活保障家庭有劳动能力但未就业的成员", .priority, none⟩
theorem rule_8df9b92c80c1_51 (e : Evidence) :
    review check_8df9b92c80c1_51 e = .met ↔ fulfilled check_8df9b92c80c1_51 e :=
  met_iff check_8df9b92c80c1_51 e
example : tests check_8df9b92c80c1_51 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第三十一条（节选）　能够当场改正的，行政执法主体应当当场改正。
履行时间限定核对
-/
def check_c63a87e21e80_31 : Rule :=
  ⟨"能够当场改正的，行政执法主体应当", "改正", .onSite, none⟩
theorem rule_c63a87e21e80_31 (e : Evidence) :
    review check_c63a87e21e80_31 e = .met ↔ fulfilled check_c63a87e21e80_31 e :=
  met_iff check_c63a87e21e80_31 e
example : tests check_c63a87e21e80_31 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第四十条（节选）　食品小作坊和食品摊贩发生食品安全事故时，应当立即处置，
履行时间限定核对
-/
def check_3a2b557dc59b_40 : Rule :=
  ⟨"食品小作坊和食品摊贩发生食品安全事故时，应当", "处置", .immediate, none⟩
theorem rule_3a2b557dc59b_40 (e : Evidence) :
    review check_3a2b557dc59b_40 e = .met ↔ fulfilled check_3a2b557dc59b_40 e :=
  met_iff check_3a2b557dc59b_40 e
example : tests check_3a2b557dc59b_40 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
