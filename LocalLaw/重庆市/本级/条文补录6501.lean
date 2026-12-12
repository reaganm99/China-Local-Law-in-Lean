import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第十二条（节选）　乡、民族乡、镇人民代表大会每次会议举行预备会议，预备会议由主席团主持，
明示承办与办理环节
-/
def check_2469a33f4d6e_12 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会每次会议举行预备会议，预备会议", false, .presidium, "主席团", .operation, "主持"⟩
theorem rule_2469a33f4d6e_12 (e : Evidence) :
    review check_2469a33f4d6e_12 e = .matched ↔ confirmed check_2469a33f4d6e_12 e :=
  matched_iff check_2469a33f4d6e_12 e
example : tests check_2469a33f4d6e_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第九条（节选）　对举报产品质量违法行为有功的单位和个人，有关部门应当给予奖励，奖励的具体办法由市人民政府制定。
明示承办与办理环节
-/
def check_0dd2d8b7571c_9 : Rule :=
  ⟨"对举报产品质量违法行为有功的单位和个人，有关部门应当给予奖励，奖励的具体办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_0dd2d8b7571c_9 (e : Evidence) :
    review check_0dd2d8b7571c_9 e = .matched ↔ confirmed check_0dd2d8b7571c_9 e :=
  matched_iff check_0dd2d8b7571c_9 e
example : tests check_0dd2d8b7571c_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第十八条（节选）　大会主席团决定列入本次会议议程的代表议案，在审议中有重大问题需要进一步研究的，经大会主席团提出，由市人民代表大会全体会议决定，
明示承办与办理环节
-/
def check_60e5784da9e6_18 : Rule :=
  ⟨"大会主席团决定列入本次会议议程的代表议案，在审议中有重大问题需要进一步研究的，经大会主席团提出，", false, .meeting, "市人民代表大会全体会议", .decision, "决定"⟩
theorem rule_60e5784da9e6_18 (e : Evidence) :
    review check_60e5784da9e6_18 e = .matched ↔ confirmed check_60e5784da9e6_18 e :=
  matched_iff check_60e5784da9e6_18 e
example : tests check_60e5784da9e6_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第四条（节选）　每届市人民代表大会第一次会议，在该届代表选举完成后的两个月内，由上届市人大常委会召集。
明示承办与办理环节
-/
def check_d51fe30272d4_4 : Rule :=
  ⟨"每届市人民代表大会第一次会议，在该届代表选举完成后的两个月内，", false, .standing, "上届市人大常委会", .operation, "召集"⟩
theorem rule_d51fe30272d4_4 (e : Evidence) :
    review check_d51fe30272d4_4 e = .matched ↔ confirmed check_d51fe30272d4_4 e :=
  matched_iff check_d51fe30272d4_4 e
example : tests check_d51fe30272d4_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第三十条（节选）　主席团、市人大常委会、市人民代表大会各专门委员会、市人民政府、市监察委员会、市高级人民法院、市人民检察院向市人民代表大会提出的议案，由主席团决定列入会议议程。
明示承办与办理环节
-/
def check_d51fe30272d4_30 : Rule :=
  ⟨"主席团、市人大常委会、市人民代表大会各专门委员会、市人民政府、市监察委员会、市高级人民法院、市人民检察院向市人民代表大会提出的议案，", false, .presidium, "主席团", .decision, "决定列入会议议程"⟩
theorem rule_d51fe30272d4_30 (e : Evidence) :
    review check_d51fe30272d4_30 e = .matched ↔ confirmed check_d51fe30272d4_30 e :=
  matched_iff check_d51fe30272d4_30 e
example : tests check_d51fe30272d4_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第四十四条（节选）　大会主席团提出各项报告的决议草案，经各代表团审议后，由主席团提请市人民代表大会全体会议表决。
明示承办与办理环节
-/
def check_d51fe30272d4_44 : Rule :=
  ⟨"大会主席团提出各项报告的决议草案，经各代表团审议后，", false, .presidium, "主席团", .submission, "提请市人民代表大会全体会议表决"⟩
theorem rule_d51fe30272d4_44 (e : Evidence) :
    review check_d51fe30272d4_44 e = .matched ↔ confirmed check_d51fe30272d4_44 e :=
  matched_iff check_d51fe30272d4_44 e
example : tests check_d51fe30272d4_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第四十九条（节选）　市人民代表大会各次会议的选举办法，由主席团提出草案，
明示承办与办理环节
-/
def check_d51fe30272d4_49 : Rule :=
  ⟨"市人民代表大会各次会议的选举办法，", false, .presidium, "主席团", .drafting, "提出草案"⟩
theorem rule_d51fe30272d4_49 (e : Evidence) :
    review check_d51fe30272d4_49 e = .matched ↔ confirmed check_d51fe30272d4_49 e :=
  matched_iff check_d51fe30272d4_49 e
example : tests check_d51fe30272d4_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第七十八条（节选）　本规则在市人民代表大会会议期间，由主席团解释；
明示承办与办理环节
-/
def check_d51fe30272d4_78 : Rule :=
  ⟨"本规则在市人民代表大会会议期间，", false, .presidium, "主席团", .response, "解释"⟩
theorem rule_d51fe30272d4_78 (e : Evidence) :
    review check_d51fe30272d4_78 e = .matched ↔ confirmed check_d51fe30272d4_78 e :=
  matched_iff check_d51fe30272d4_78 e
example : tests check_d51fe30272d4_78 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第五十四条（节选）　违反本条例第二十四条第一款规定，供电企业为用电人指定设计单位、施工单位、设备材料供应单位的，由工商行政管理部门依法处理。
明示承办与办理环节
-/
def check_9b38fdc929af_54 : Rule :=
  ⟨"违反本条例第二十四条第一款规定，供电企业为用电人指定设计单位、施工单位、设备材料供应单位的，", false, .department, "工商行政管理部门", .response, "依法处理"⟩
theorem rule_9b38fdc929af_54 (e : Evidence) :
    review check_9b38fdc929af_54 e = .matched ↔ confirmed check_9b38fdc929af_54 e :=
  matched_iff check_9b38fdc929af_54 e
example : tests check_9b38fdc929af_54 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第二十八条（节选）　乡镇人民代表大会受理的信访事项由乡镇人民代表大会主席团及时处理。
明示承办与办理环节
-/
def check_1c2cf33144fc_28 : Rule :=
  ⟨"乡镇人民代表大会受理的信访事项", false, .presidium, "乡镇人民代表大会主席团", .response, "及时处理"⟩
theorem rule_1c2cf33144fc_28 (e : Evidence) :
    review check_1c2cf33144fc_28 e = .matched ↔ confirmed check_1c2cf33144fc_28 e :=
  matched_iff check_1c2cf33144fc_28 e
example : tests check_1c2cf33144fc_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第九条（节选）　城市规划区范围以外的由区县（自治县）城市园林绿化主管部门审查，
明示承办与办理环节
-/
def check_52d3e02b61e6_9 : Rule :=
  ⟨"城市规划区范围以外的", false, .department, "区县（自治县）城市园林绿化主管部门", .approval, "审查"⟩
theorem rule_52d3e02b61e6_9 (e : Evidence) :
    review check_52d3e02b61e6_9 e = .matched ↔ confirmed check_52d3e02b61e6_9 e :=
  matched_iff check_52d3e02b61e6_9 e
example : tests check_52d3e02b61e6_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第六十条（节选）　违反本条例第二十六条规定的，由公路管理机构责令限期恢复原状或者拆除；
明示承办与办理环节
-/
def check_bd6e978d743a_60 : Rule :=
  ⟨"违反本条例第二十六条规定的，", false, .agency, "公路管理机构", .order, "责令限期恢复原状或者拆除"⟩
theorem rule_bd6e978d743a_60 (e : Evidence) :
    review check_bd6e978d743a_60 e = .matched ↔ confirmed check_bd6e978d743a_60 e :=
  matched_iff check_bd6e978d743a_60 e
example : tests check_bd6e978d743a_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4ac2e73e0669
原文节选
第二十三条（节选）　在江河、湖泊、水库等水域发现的死亡畜禽，由所在地区县（自治县）人民政府组织水域环境卫生责任单位和农业农村、生态环境、水利等部门收集、处理并溯源。
明示承办与办理环节
-/
def check_366746c519ba_23 : Rule :=
  ⟨"在江河、湖泊、水库等水域发现的死亡畜禽，", false, .government, "所在地区县（自治县）人民政府", .operation, "组织水域环境卫生责任单位和农业农村、生态环境、水利等部门收集、处理并溯源"⟩
theorem rule_366746c519ba_23 (e : Evidence) :
    review check_366746c519ba_23 e = .matched ↔ confirmed check_366746c519ba_23 e :=
  matched_iff check_366746c519ba_23 e
example : tests check_366746c519ba_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第五十五条（节选）　办案机关依法设立的司法鉴定机构及其司法鉴定人，由其登记机关负责监督管理，
明示承办与办理环节
-/
def check_7ec003e486ca_55 : Rule :=
  ⟨"办案机关依法设立的司法鉴定机构及其司法鉴定人，", false, .body, "其登记机关", .supervision, "负责监督管理"⟩
theorem rule_7ec003e486ca_55 (e : Evidence) :
    review check_7ec003e486ca_55 e = .matched ↔ confirmed check_7ec003e486ca_55 e :=
  matched_iff check_7ec003e486ca_55 e
example : tests check_7ec003e486ca_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第二十五条（节选）　经人大常委会决定任免、任免、批准任免、撤销职务或者接受辞职的国家机关工作人员，由人大常委会予以公告，
明示承办与办理环节
-/
def check_d247b3f1c772_25 : Rule :=
  ⟨"经人大常委会决定任免、任免、批准任免、撤销职务或者接受辞职的国家机关工作人员，", false, .standing, "人大常委会", .publication, "予以公告"⟩
theorem rule_d247b3f1c772_25 (e : Evidence) :
    review check_d247b3f1c772_25 e = .matched ↔ confirmed check_d247b3f1c772_25 e :=
  matched_iff check_d247b3f1c772_25 e
example : tests check_d247b3f1c772_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第四十一条（节选）　区县（自治县）人民政府履行征地补偿安置协议义务后，被征收土地所有权人、使用权人在征地补偿安置协议约定的期限内不腾退房屋、不交出土地的，由区县（自治县）人民政府责令交出土地；
明示承办与办理环节
-/
def check_22e4e7aa1373_41 : Rule :=
  ⟨"区县（自治县）人民政府履行征地补偿安置协议义务后，被征收土地所有权人、使用权人在征地补偿安置协议约定的期限内不腾退房屋、不交出土地的，", false, .government, "区县（自治县）人民政府", .order, "责令交出土地"⟩
theorem rule_22e4e7aa1373_41 (e : Evidence) :
    review check_22e4e7aa1373_41 e = .matched ↔ confirmed check_22e4e7aa1373_41 e :=
  matched_iff check_22e4e7aa1373_41 e
example : tests check_22e4e7aa1373_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第四十四条（节选）　征收农用地的土地补偿费、安置补助费的分配办法，征收农用地以外的其他土地、地上附着物和青苗等的补偿标准，被征地农民社会保障费用的筹集、管理和使用办法，由市人民政府制定。
明示承办与办理环节
-/
def check_22e4e7aa1373_44 : Rule :=
  ⟨"征收农用地的土地补偿费、安置补助费的分配办法，征收农用地以外的其他土地、地上附着物和青苗等的补偿标准，被征地农民社会保障费用的筹集、管理和使用办法，", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_22e4e7aa1373_44 (e : Evidence) :
    review check_22e4e7aa1373_44 e = .matched ↔ confirmed check_22e4e7aa1373_44 e :=
  matched_iff check_22e4e7aa1373_44 e
example : tests check_22e4e7aa1373_44 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第七十一条（节选）　违反本条例规定，擅自将未利用地改为建设用地的，由规划自然资源主管部门责令退还非法占用的土地，
明示承办与办理环节
-/
def check_22e4e7aa1373_71 : Rule :=
  ⟨"违反本条例规定，擅自将未利用地改为建设用地的，", false, .department, "规划自然资源主管部门", .order, "责令退还非法占用的土地"⟩
theorem rule_22e4e7aa1373_71 (e : Evidence) :
    review check_22e4e7aa1373_71 e = .matched ↔ confirmed check_22e4e7aa1373_71 e :=
  matched_iff check_22e4e7aa1373_71 e
example : tests check_22e4e7aa1373_71 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市城乡居民最低生活保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
原文节选
第十条（节选）　最低生活保障家庭的收入状况、财产状况应当结合消费支出状况综合认定，具体认定办法由市人民政府制定。
明示承办与办理环节
-/
def check_5d91112b9b8a_10 : Rule :=
  ⟨"最低生活保障家庭的收入状况、财产状况应当结合消费支出状况综合认定，具体认定办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_5d91112b9b8a_10 (e : Evidence) :
    review check_5d91112b9b8a_10 e = .matched ↔ confirmed check_5d91112b9b8a_10 e :=
  matched_iff check_5d91112b9b8a_10 e
example : tests check_5d91112b9b8a_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第十九条（节选）　主城区的控制性详细规划，由市城乡规划主管部门组织编制，
明示承办与办理环节
-/
def check_be7bfb6ca5d0_19 : Rule :=
  ⟨"主城区的控制性详细规划，", false, .department, "市城乡规划主管部门", .operation, "组织编制"⟩
theorem rule_be7bfb6ca5d0_19 (e : Evidence) :
    review check_be7bfb6ca5d0_19 e = .matched ↔ confirmed check_be7bfb6ca5d0_19 e :=
  matched_iff check_be7bfb6ca5d0_19 e
example : tests check_be7bfb6ca5d0_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第二十二条（节选）　其中，市域及主城区的专业规划由市级有关部门组织编制，
明示承办与办理环节
-/
def check_be7bfb6ca5d0_22 : Rule :=
  ⟨"其中，市域及主城区的专业规划", false, .department, "市级有关部门", .operation, "组织编制"⟩
theorem rule_be7bfb6ca5d0_22 (e : Evidence) :
    review check_be7bfb6ca5d0_22 e = .matched ↔ confirmed check_be7bfb6ca5d0_22 e :=
  matched_iff check_be7bfb6ca5d0_22 e
example : tests check_be7bfb6ca5d0_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第五十七条（节选）　违反本条例第十四条规定，房地产开发企业未取得商品房预售许可预售商品房的，由住房城乡建设主管部门责令其停止预售活动，
明示承办与办理环节
-/
def check_5ac1555f3637_57 : Rule :=
  ⟨"违反本条例第十四条规定，房地产开发企业未取得商品房预售许可预售商品房的，", false, .department, "住房城乡建设主管部门", .order, "责令其停止预售活动"⟩
theorem rule_5ac1555f3637_57 (e : Evidence) :
    review check_5ac1555f3637_57 e = .matched ↔ confirmed check_5ac1555f3637_57 e :=
  matched_iff check_5ac1555f3637_57 e
example : tests check_5ac1555f3637_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第五十九条（节选）　违反本条例第十九条规定，房地产开发企业未按规定办理商品房预售合同登记备案的，由住房城乡建设主管部门责令其补办登记备案手续；
明示承办与办理环节
-/
def check_5ac1555f3637_59 : Rule :=
  ⟨"违反本条例第十九条规定，房地产开发企业未按规定办理商品房预售合同登记备案的，", false, .department, "住房城乡建设主管部门", .order, "责令其补办登记备案手续"⟩
theorem rule_5ac1555f3637_59 (e : Evidence) :
    review check_5ac1555f3637_59 e = .matched ↔ confirmed check_5ac1555f3637_59 e :=
  matched_iff check_5ac1555f3637_59 e
example : tests check_5ac1555f3637_59 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第六十四条（节选）　违反本条例第四十三条规定，从事房地产中介服务未按照规定申请备案的，由住房城乡建设主管部门责令限期补办备案，
明示承办与办理环节
-/
def check_5ac1555f3637_64 : Rule :=
  ⟨"违反本条例第四十三条规定，从事房地产中介服务未按照规定申请备案的，", false, .department, "住房城乡建设主管部门", .order, "责令限期补办备案"⟩
theorem rule_5ac1555f3637_64 (e : Evidence) :
    review check_5ac1555f3637_64 e = .matched ↔ confirmed check_5ac1555f3637_64 e :=
  matched_iff check_5ac1555f3637_64 e
example : tests check_5ac1555f3637_64 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第六十七条（节选）　房地产开发企业违反本条例规定挪用或者侵占商品房预售资金的，由住房城乡建设主管部门责令其停止预售活动，
明示承办与办理环节
-/
def check_5ac1555f3637_67 : Rule :=
  ⟨"房地产开发企业违反本条例规定挪用或者侵占商品房预售资金的，", false, .department, "住房城乡建设主管部门", .order, "责令其停止预售活动"⟩
theorem rule_5ac1555f3637_67 (e : Evidence) :
    review check_5ac1555f3637_67 e = .matched ↔ confirmed check_5ac1555f3637_67 e :=
  matched_iff check_5ac1555f3637_67 e
example : tests check_5ac1555f3637_67 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市大综合一体化行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193999e47e526e1
原文节选
第二十六条（节选）　行政执法部门违反本条例规定的，由本级人民政府予以通报；
明示承办与办理环节
-/
def check_e4b13ef22c8d_26 : Rule :=
  ⟨"行政执法部门违反本条例规定的，", false, .government, "本级人民政府", .publication, "予以通报"⟩
theorem rule_e4b13ef22c8d_26 (e : Evidence) :
    review check_e4b13ef22c8d_26 e = .matched ↔ confirmed check_e4b13ef22c8d_26 e :=
  matched_iff check_e4b13ef22c8d_26 e
example : tests check_e4b13ef22c8d_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文节选
第十一条（节选）　大足石刻保护范围和建设控制地带内，不符合保护规划、危害文物安全、破坏文物历史风貌、污染环境的建筑物、构筑物，由大足区人民政府责令相关单位和个人限期治理；
明示承办与办理环节
-/
def check_b84bd87824c1_11 : Rule :=
  ⟨"大足石刻保护范围和建设控制地带内，不符合保护规划、危害文物安全、破坏文物历史风貌、污染环境的建筑物、构筑物，", false, .government, "大足区人民政府", .order, "责令相关单位和个人限期治理"⟩
theorem rule_b84bd87824c1_11 (e : Evidence) :
    review check_b84bd87824c1_11 e = .matched ↔ confirmed check_b84bd87824c1_11 e :=
  matched_iff check_b84bd87824c1_11 e
example : tests check_b84bd87824c1_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第四十五条（节选）　本条例未作具体规定的有关办法和标准等由市人民政府另行制定。
明示承办与办理环节
-/
def check_e06597f54209_45 : Rule :=
  ⟨"本条例未作具体规定的有关办法和标准等", false, .government, "市人民政府", .drafting, "另行制定"⟩
theorem rule_e06597f54209_45 (e : Evidence) :
    review check_e06597f54209_45 e = .matched ↔ confirmed check_e06597f54209_45 e :=
  matched_iff check_e06597f54209_45 e
example : tests check_e06597f54209_45 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第五十八条（节选）　乡、民族乡、镇人民代表大会主席、副主席的代表职务被罢免的，其主席、副主席的职务相应撤销，由主席团予以公告。
明示承办与办理环节
-/
def check_2a1150c521ab_58 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会主席、副主席的代表职务被罢免的，其主席、副主席的职务相应撤销，", false, .presidium, "主席团", .publication, "予以公告"⟩
theorem rule_2a1150c521ab_58 (e : Evidence) :
    review check_2a1150c521ab_58 e = .matched ↔ confirmed check_2a1150c521ab_58 e :=
  matched_iff check_2a1150c521ab_58 e
example : tests check_2a1150c521ab_58 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第六十条（节选）　市和区县（自治县）人民代表大会常务委员会组成人员、人民代表大会专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、代表资格审查委员会成员、专门委员会成员的职务相应终止，由常务委员会予以公告。
明示承办与办理环节
-/
def check_2a1150c521ab_60 : Rule :=
  ⟨"市和区县（自治县）人民代表大会常务委员会组成人员、人民代表大会专门委员会成员，辞去代表职务的请求被接受的，其常务委员会组成人员、代表资格审查委员会成员、专门委员会成员的职务相应终止，", false, .standing, "常务委员会", .publication, "予以公告"⟩
theorem rule_2a1150c521ab_60 (e : Evidence) :
    review check_2a1150c521ab_60 e = .matched ↔ confirmed check_2a1150c521ab_60 e :=
  matched_iff check_2a1150c521ab_60 e
example : tests check_2a1150c521ab_60 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第六十九条（节选）　如果会议期间无法查清的，由主任会议决定中止审议、继续调查或者组织关于特定问题的调查委员会，
明示承办与办理环节
-/
def check_5da8a2c44507_69 : Rule :=
  ⟨"如果会议期间无法查清的，", false, .meeting, "主任会议", .decision, "决定中止审议、继续调查或者组织关于特定问题的调查委员会"⟩
theorem rule_5da8a2c44507_69 (e : Evidence) :
    review check_5da8a2c44507_69 e = .matched ↔ confirmed check_5da8a2c44507_69 e :=
  matched_iff check_5da8a2c44507_69 e
example : tests check_5da8a2c44507_69 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第四十八条（节选）　被聘请人员违反本条例第十四条规定，在参加审计工作中不执行法律、法规和国家审计准则、不遵守审计工作纪律的，由审计机关依法予以纠正；
明示承办与办理环节
-/
def check_81c1be8200d1_48 : Rule :=
  ⟨"被聘请人员违反本条例第十四条规定，在参加审计工作中不执行法律、法规和国家审计准则、不遵守审计工作纪律的，", false, .body, "审计机关", .response, "依法予以纠正"⟩
theorem rule_81c1be8200d1_48 (e : Evidence) :
    review check_81c1be8200d1_48 e = .matched ↔ confirmed check_81c1be8200d1_48 e :=
  matched_iff check_81c1be8200d1_48 e
example : tests check_81c1be8200d1_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第四十九条（节选）　用人单位违反第三十条第一款规定的，由人力资源和社会保障行政部门责令限期办理用工备案。
明示承办与办理环节
-/
def check_e3ea40d64a96_49 : Rule :=
  ⟨"用人单位违反第三十条第一款规定的，", false, .department, "人力资源和社会保障行政部门", .order, "责令限期办理用工备案"⟩
theorem rule_e3ea40d64a96_49 (e : Evidence) :
    review check_e3ea40d64a96_49 e = .matched ↔ confirmed check_e3ea40d64a96_49 e :=
  matched_iff check_e3ea40d64a96_49 e
example : tests check_e3ea40d64a96_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第十七条（节选）　基层工会专职工作人员的劳动报酬和其他福利待遇与单位同级人员等同，由所在单位承担。
明示承办与办理环节
-/
def check_bbaa37f8d789_17 : Rule :=
  ⟨"基层工会专职工作人员的劳动报酬和其他福利待遇与单位同级人员等同，", false, .unit, "所在单位", .operation, "承担"⟩
theorem rule_bbaa37f8d789_17 (e : Evidence) :
    review check_bbaa37f8d789_17 e = .matched ↔ confirmed check_bbaa37f8d789_17 e :=
  matched_iff check_bbaa37f8d789_17 e
example : tests check_bbaa37f8d789_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第十三条（节选）　城乡结合部或者行政辖区的接壤地区责任不清的，以及对责任单位的确定存在争议的，由共同的上一级人民政府的市容环境卫生主管部门确定。
明示承办与办理环节
-/
def check_2d3be3925d68_13 : Rule :=
  ⟨"城乡结合部或者行政辖区的接壤地区责任不清的，以及对责任单位的确定存在争议的，", false, .department, "共同的上一级人民政府的市容环境卫生主管部门", .decision, "确定"⟩
theorem rule_2d3be3925d68_13 (e : Evidence) :
    review check_2d3be3925d68_13 e = .matched ↔ confirmed check_2d3be3925d68_13 e :=
  matched_iff check_2d3be3925d68_13 e
example : tests check_2d3be3925d68_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第十九条（节选）　临时占道摊区的清扫保洁、垃圾处置由区县（自治县）市容环境卫生主管部门统一负责管理。
明示承办与办理环节
-/
def check_2d3be3925d68_19 : Rule :=
  ⟨"临时占道摊区的清扫保洁、垃圾处置", false, .department, "区县（自治县）市容环境卫生主管部门", .operation, "统一负责管理"⟩
theorem rule_2d3be3925d68_19 (e : Evidence) :
    review check_2d3be3925d68_19 e = .matched ↔ confirmed check_2d3be3925d68_19 e :=
  matched_iff check_2d3be3925d68_19 e
example : tests check_2d3be3925d68_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第五十三条（节选）　人民团体、企业事业单位和其他组织违反本条例规定，未依法履行平安建设义务的，由相关部门依法处理。
明示承办与办理环节
-/
def check_0efdf1de99bd_53 : Rule :=
  ⟨"人民团体、企业事业单位和其他组织违反本条例规定，未依法履行平安建设义务的，", false, .department, "相关部门", .response, "依法处理"⟩
theorem rule_0efdf1de99bd_53 (e : Evidence) :
    review check_0efdf1de99bd_53 e = .matched ↔ confirmed check_0efdf1de99bd_53 e :=
  matched_iff check_0efdf1de99bd_53 e
example : tests check_0efdf1de99bd_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5c4ab60652
原文节选
第三十一条（节选）　市、区县（自治县）人民政府应当对民用建筑节能项目给予优惠或补助，具体办法由市人民政府另行制定。
明示承办与办理环节
-/
def check_16d9b2888cc0_31 : Rule :=
  ⟨"市、区县（自治县）人民政府应当对民用建筑节能项目给予优惠或补助，具体办法", false, .government, "市人民政府", .drafting, "另行制定"⟩
theorem rule_16d9b2888cc0_31 (e : Evidence) :
    review check_16d9b2888cc0_31 e = .matched ↔ confirmed check_16d9b2888cc0_31 e :=
  matched_iff check_16d9b2888cc0_31 e
example : tests check_16d9b2888cc0_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128762272340a
原文节选
第十一条（节选）　民族乡的设立以及合并、撤销，由区县（自治县）人民政府报请市人民政府审批。
明示承办与办理环节
-/
def check_e64bb3ae9cd4_11 : Rule :=
  ⟨"民族乡的设立以及合并、撤销，", false, .government, "区县（自治县）人民政府", .submission, "报请市人民政府审批"⟩
theorem rule_e64bb3ae9cd4_11 (e : Evidence) :
    review check_e64bb3ae9cd4_11 e = .matched ↔ confirmed check_e64bb3ae9cd4_11 e :=
  matched_iff check_e64bb3ae9cd4_11 e
example : tests check_e64bb3ae9cd4_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第十七条（节选）　具体办法由市人民政府制定。
明示承办与办理环节
-/
def check_1130839cb8ba_17 : Rule :=
  ⟨"具体办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_1130839cb8ba_17 (e : Evidence) :
    review check_1130839cb8ba_17 e = .matched ↔ confirmed check_1130839cb8ba_17 e :=
  matched_iff check_1130839cb8ba_17 e
example : tests check_1130839cb8ba_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第三十九条（节选）　申报名镇、名村，由所在地区县（自治县）人民政府提出申请。
明示承办与办理环节
-/
def check_1130839cb8ba_39 : Rule :=
  ⟨"申报名镇、名村，", false, .government, "所在地区县（自治县）人民政府", .drafting, "提出申请"⟩
theorem rule_1130839cb8ba_39 (e : Evidence) :
    review check_1130839cb8ba_39 e = .matched ↔ confirmed check_1130839cb8ba_39 e :=
  matched_iff check_1130839cb8ba_39 e
example : tests check_1130839cb8ba_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第九条（节选）　国家所有和集体所有的森林、林木和林地，个人所有的林木和使用的林地，由不动产登记机构依法登记造册，
明示承办与办理环节
-/
def check_2e959ad86fb5_9 : Rule :=
  ⟨"国家所有和集体所有的森林、林木和林地，个人所有的林木和使用的林地，", false, .agency, "不动产登记机构", .operation, "依法登记造册"⟩
theorem rule_2e959ad86fb5_9 (e : Evidence) :
    review check_2e959ad86fb5_9 e = .matched ↔ confirmed check_2e959ad86fb5_9 e :=
  matched_iff check_2e959ad86fb5_9 e
example : tests check_2e959ad86fb5_9 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第二十五条（节选）　市级专业森林火灾扑救队伍的建立和撤并由市人民政府批准；
明示承办与办理环节
-/
def check_d4537728a74d_25 : Rule :=
  ⟨"市级专业森林火灾扑救队伍的建立和撤并", false, .government, "市人民政府", .approval, "批准"⟩
theorem rule_d4537728a74d_25 (e : Evidence) :
    review check_d4537728a74d_25 e = .matched ↔ confirmed check_d4537728a74d_25 e :=
  matched_iff check_d4537728a74d_25 e
example : tests check_d4537728a74d_25 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第四十二条（节选）　森林火灾肇事单位、个人或者承担森林防火责任的单位、个人确实无力支付的部分，由所在区县（自治县）人民政府支付。
明示承办与办理环节
-/
def check_d4537728a74d_42 : Rule :=
  ⟨"森林火灾肇事单位、个人或者承担森林防火责任的单位、个人确实无力支付的部分，", false, .government, "所在区县（自治县）人民政府", .response, "支付"⟩
theorem rule_d4537728a74d_42 (e : Evidence) :
    review check_d4537728a74d_42 e = .matched ↔ confirmed check_d4537728a74d_42 e :=
  matched_iff check_d4537728a74d_42 e
example : tests check_d4537728a74d_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第六条（节选）　实行火葬和允许土葬的地区划定，由区县（自治县）民政部门提出意见，
明示承办与办理环节
-/
def check_30103694f75a_6 : Rule :=
  ⟨"实行火葬和允许土葬的地区划定，", false, .department, "区县（自治县）民政部门", .drafting, "提出意见"⟩
theorem rule_30103694f75a_6 (e : Evidence) :
    review check_30103694f75a_6 e = .matched ↔ confirmed check_30103694f75a_6 e :=
  matched_iff check_30103694f75a_6 e
example : tests check_30103694f75a_6 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第三十条（节选）　违反本条例，属于违反市场监管、农业、林业、规划、土地、建设、卫生等管理方面法律、法规和规章的，由有关主管部门依法处理。
明示承办与办理环节
-/
def check_30103694f75a_30 : Rule :=
  ⟨"违反本条例，属于违反市场监管、农业、林业、规划、土地、建设、卫生等管理方面法律、法规和规章的，", false, .department, "有关主管部门", .response, "依法处理"⟩
theorem rule_30103694f75a_30 (e : Evidence) :
    review check_30103694f75a_30 e = .matched ↔ confirmed check_30103694f75a_30 e :=
  matched_iff check_30103694f75a_30 e
example : tests check_30103694f75a_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第三十二条（节选）　因工程建设致使水文测站改建的，所需经费由建设单位承担。
明示承办与办理环节
-/
def check_0a720ed8e961_32 : Rule :=
  ⟨"因工程建设致使水文测站改建的，所需经费", false, .unit, "建设单位", .operation, "承担"⟩
theorem rule_0a720ed8e961_32 (e : Evidence) :
    review check_0a720ed8e961_32 e = .matched ↔ confirmed check_0a720ed8e961_32 e :=
  matched_iff check_0a720ed8e961_32 e
example : tests check_0a720ed8e961_32 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第四条（节选）　本条例由各级人民政府负责组织实施。
明示承办与办理环节
-/
def check_04601ef9c3f2_4 : Rule :=
  ⟨"本条例", false, .government, "各级人民政府", .operation, "负责组织实施"⟩
theorem rule_04601ef9c3f2_4 (e : Evidence) :
    review check_04601ef9c3f2_4 e = .matched ↔ confirmed check_04601ef9c3f2_4 e :=
  matched_iff check_04601ef9c3f2_4 e
example : tests check_04601ef9c3f2_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文节选
第十六条（节选）　申请改建、扩建液化气储配站或瓶装供应站（点）的液化气经营者，在改建、扩建期间应当中止经营活动，由发证机关收回燃气经营许可证和气瓶充装许可证。
明示承办与办理环节
-/
def check_cd55c1200222_16 : Rule :=
  ⟨"申请改建、扩建液化气储配站或瓶装供应站（点）的液化气经营者，在改建、扩建期间应当中止经营活动，", false, .body, "发证机关", .response, "收回燃气经营许可证和气瓶充装许可证"⟩
theorem rule_cd55c1200222_16 (e : Evidence) :
    review check_cd55c1200222_16 e = .matched ↔ confirmed check_cd55c1200222_16 e :=
  matched_iff check_cd55c1200222_16 e
example : tests check_cd55c1200222_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市液化石油气经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d52b09f0528
原文节选
第三十条（节选）　违反本条例规定，擅自设立液化气储配站或瓶装供应站（点）的，由区县（自治县）燃气管理部门责令撤除违法建筑，
明示承办与办理环节
-/
def check_cd55c1200222_30 : Rule :=
  ⟨"违反本条例规定，擅自设立液化气储配站或瓶装供应站（点）的，", false, .department, "区县（自治县）燃气管理部门", .order, "责令撤除违法建筑"⟩
theorem rule_cd55c1200222_30 (e : Evidence) :
    review check_cd55c1200222_30 e = .matched ↔ confirmed check_cd55c1200222_30 e :=
  matched_iff check_cd55c1200222_30 e
example : tests check_cd55c1200222_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第二十四条（节选）　未签订安全管理协议或者责任主体约定不明确的，由场地的经营管理单位承担使用管理责任。
明示承办与办理环节
-/
def check_27101f8a98b3_24 : Rule :=
  ⟨"未签订安全管理协议或者责任主体约定不明确的，", false, .unit, "场地的经营管理单位", .operation, "承担使用管理责任"⟩
theorem rule_27101f8a98b3_24 (e : Evidence) :
    review check_27101f8a98b3_24 e = .matched ↔ confirmed check_27101f8a98b3_24 e :=
  matched_iff check_27101f8a98b3_24 e
example : tests check_27101f8a98b3_24 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第二十三条（节选）　市、区县（自治县）人民政府应当根据本地实际，通过购买商业保险等方式，对献血者和无过错用血感染人员开展关爱与救助活动，具体办法由市人民政府制定。
明示承办与办理环节
-/
def check_fb96d22bf72a_23 : Rule :=
  ⟨"市、区县（自治县）人民政府应当根据本地实际，通过购买商业保险等方式，对献血者和无过错用血感染人员开展关爱与救助活动，具体办法", false, .government, "市人民政府", .drafting, "制定"⟩
theorem rule_fb96d22bf72a_23 (e : Evidence) :
    review check_fb96d22bf72a_23 e = .matched ↔ confirmed check_fb96d22bf72a_23 e :=
  matched_iff check_fb96d22bf72a_23 e
example : tests check_fb96d22bf72a_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第五十六条（节选）　未按期缴纳矿业权出让收益或者矿业权占用费的，由规划自然资源主管部门责令限期缴纳，
明示承办与办理环节
-/
def check_6a8481b08d26_56 : Rule :=
  ⟨"未按期缴纳矿业权出让收益或者矿业权占用费的，", false, .department, "规划自然资源主管部门", .order, "责令限期缴纳"⟩
theorem rule_6a8481b08d26_56 (e : Evidence) :
    review check_6a8481b08d26_56 e = .matched ↔ confirmed check_6a8481b08d26_56 e :=
  matched_iff check_6a8481b08d26_56 e
example : tests check_6a8481b08d26_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e
原文节选
第八条（节选）　两个以上区县（自治县）人民政府对红色资源权属有争议的，由市人民政府指定。
明示承办与办理环节
-/
def check_460a103c8bc2_8 : Rule :=
  ⟨"两个以上区县（自治县）人民政府对红色资源权属有争议的，", false, .government, "市人民政府", .decision, "指定"⟩
theorem rule_460a103c8bc2_8 (e : Evidence) :
    review check_460a103c8bc2_8 e = .matched ↔ confirmed check_460a103c8bc2_8 e :=
  matched_iff check_460a103c8bc2_8 e
example : tests check_460a103c8bc2_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第五十八条（节选）　违反本条例第九条、第二十四条规定，未办理用工备案或者招用未成年工未备案的，由人力社保行政部门责令限期备案。
明示承办与办理环节
-/
def check_a8a6f7291199_58 : Rule :=
  ⟨"违反本条例第九条、第二十四条规定，未办理用工备案或者招用未成年工未备案的，", false, .department, "人力社保行政部门", .order, "责令限期备案"⟩
theorem rule_a8a6f7291199_58 (e : Evidence) :
    review check_a8a6f7291199_58 e = .matched ↔ confirmed check_a8a6f7291199_58 e :=
  matched_iff check_a8a6f7291199_58 e
example : tests check_a8a6f7291199_58 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b527f1aa8
原文节选
第二十一条（节选）　行政执法主体不按本条例的规定建立行政执法责任制，或者实施行政执法责任制不力的，由其上一级行政机关通报批评，
明示承办与办理环节
-/
def check_a1cf67ed8b99_21 : Rule :=
  ⟨"行政执法主体不按本条例的规定建立行政执法责任制，或者实施行政执法责任制不力的，", false, .body, "其上一级行政机关", .publication, "通报批评"⟩
theorem rule_a1cf67ed8b99_21 (e : Evidence) :
    review check_a1cf67ed8b99_21 e = .matched ↔ confirmed check_a1cf67ed8b99_21 e :=
  matched_iff check_a1cf67ed8b99_21 e
example : tests check_a1cf67ed8b99_21 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《重庆市规范性文件管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d7523ab185b37
原文节选
第三十条（节选）　规范性文件清理、实施情况评估工作由制定机关负责开展，
明示承办与办理环节
-/
def check_4b078fa4f571_30 : Rule :=
  ⟨"规范性文件清理、实施情况评估工作", false, .body, "制定机关", .operation, "负责开展"⟩
theorem rule_4b078fa4f571_30 (e : Evidence) :
    review check_4b078fa4f571_30 e = .matched ↔ confirmed check_4b078fa4f571_30 e :=
  matched_iff check_4b078fa4f571_30 e
example : tests check_4b078fa4f571_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第十九条（节选）　村邮站或者其他接收邮件的场所及其工作人员由村民委员会确定。
明示承办与办理环节
-/
def check_579a902cfc87_19 : Rule :=
  ⟨"村邮站或者其他接收邮件的场所及其工作人员", false, .committee, "村民委员会", .decision, "确定"⟩
theorem rule_579a902cfc87_19 (e : Evidence) :
    review check_579a902cfc87_19 e = .matched ↔ confirmed check_579a902cfc87_19 e :=
  matched_iff check_579a902cfc87_19 e
example : tests check_579a902cfc87_19 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第四条（节选）　本市行政区域内铁路安全监督管理工作依法由国务院铁路行业监督管理部门设立的铁路监督管理机构负责。
明示承办与办理环节
-/
def check_a86ce9b2de09_4 : Rule :=
  ⟨"本市行政区域内铁路安全监督管理工作依法", false, .agency, "国务院铁路行业监督管理部门设立的铁路监督管理机构", .operation, "负责"⟩
theorem rule_a86ce9b2de09_4 (e : Evidence) :
    review check_a86ce9b2de09_4 e = .matched ↔ confirmed check_a86ce9b2de09_4 e :=
  matched_iff check_a86ce9b2de09_4 e
example : tests check_a86ce9b2de09_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第二十八条（节选）　租赁、拍卖集体所有宜林荒山使用权造林的，由享有荒山所有权的集体经济组织依法决定。
明示承办与办理环节
-/
def check_57f5748c07d4_28 : Rule :=
  ⟨"租赁、拍卖集体所有宜林荒山使用权造林的，", false, .organization, "享有荒山所有权的集体经济组织", .decision, "依法决定"⟩
theorem rule_57f5748c07d4_28 (e : Evidence) :
    review check_57f5748c07d4_28 e = .matched ↔ confirmed check_57f5748c07d4_28 e :=
  matched_iff check_57f5748c07d4_28 e
example : tests check_57f5748c07d4_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第四十一条（节选）　本条例规定的行政处罚，由县级以上林业主管部门依法决定。
明示承办与办理环节
-/
def check_57f5748c07d4_41 : Rule :=
  ⟨"本条例规定的行政处罚，", false, .department, "县级以上林业主管部门", .decision, "依法决定"⟩
theorem rule_57f5748c07d4_41 (e : Evidence) :
    review check_57f5748c07d4_41 e = .matched ↔ confirmed check_57f5748c07d4_41 e :=
  matched_iff check_57f5748c07d4_41 e
example : tests check_57f5748c07d4_41 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128085d234a52
原文节选
第三十六条（节选）　违反本条例规定，截留、挪用、挤占非物质文化遗产保护、保存经费的，由文化主管部门责令返还，
明示承办与办理环节
-/
def check_004e049e1fa0_36 : Rule :=
  ⟨"违反本条例规定，截留、挪用、挤占非物质文化遗产保护、保存经费的，", false, .department, "文化主管部门", .order, "责令返还"⟩
theorem rule_004e049e1fa0_36 (e : Evidence) :
    review check_004e049e1fa0_36 e = .matched ↔ confirmed check_004e049e1fa0_36 e :=
  matched_iff check_004e049e1fa0_36 e
example : tests check_004e049e1fa0_36 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第四十三条（节选）　偷逃风景名胜区门票的，由风景名胜区管理机构责令补交门票。
明示承办与办理环节
-/
def check_582f013a7e63_43 : Rule :=
  ⟨"偷逃风景名胜区门票的，", false, .agency, "风景名胜区管理机构", .order, "责令补交门票"⟩
theorem rule_582f013a7e63_43 (e : Evidence) :
    review check_582f013a7e63_43 e = .matched ↔ confirmed check_582f013a7e63_43 e :=
  matched_iff check_582f013a7e63_43 e
example : tests check_582f013a7e63_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
