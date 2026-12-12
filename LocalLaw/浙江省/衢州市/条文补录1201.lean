import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《衢州市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9
原文节选
第十条（节选）　市、县（市、区）人大常委会应当按照国家和省有关规定开展人大代表联络站业务数据的归集、共享、互通等工作，
依指定依据办理
-/
def check_599152f2ac93_10 : Rule := ⟨.basis, "市、县（市、区）人大常委会", "按照国家和省有关规定", "开展人大代表联络站业务数据的归集、共享、互通等工作"⟩
theorem rule_599152f2ac93_10 (e : Evidence) :
    review check_599152f2ac93_10 e = .complete ↔ fulfilled check_599152f2ac93_10 e :=
  complete_iff check_599152f2ac93_10 e
example : tests check_599152f2ac93_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9
原文节选
第十九条（节选）　市、县（市、区）人大常委会和乡（镇）人大主席团、人大街道工委应当定期组织人大代表进站开展专题学习、交流履职经验。
周期办理
-/
def check_599152f2ac93_19 : Rule := ⟨.period, "市、县（市、区）人大常委会和乡（镇）人大主席团、人大街道工委", "定期", "组织人大代表进站开展专题学习、交流履职经验"⟩
theorem rule_599152f2ac93_19 (e : Evidence) :
    review check_599152f2ac93_19 e = .complete ↔ fulfilled check_599152f2ac93_19 e :=
  complete_iff check_599152f2ac93_19 e
example : tests check_599152f2ac93_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市人大代表联络站工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533c107717cb9
原文节选
第二十二条（节选）　县（市、区）人大常委会应当每年组织人大代表联络站工作人员参加业务培训。
逐年办理
-/
def check_599152f2ac93_22 : Rule := ⟨.period, "县（市、区）人大常委会", "每年", "组织人大代表联络站工作人员参加业务培训"⟩
theorem rule_599152f2ac93_22 (e : Evidence) :
    review check_599152f2ac93_22 e = .complete ↔ fulfilled check_599152f2ac93_22 e :=
  complete_iff check_599152f2ac93_22 e
example : tests check_599152f2ac93_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市信安湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b09eca55da
原文节选
第十二条（节选）　监测结果应当定期报告市人民政府并向社会公布。
周期办理
-/
def check_13b9d075f0b8_12 : Rule := ⟨.period, "监测结果", "定期", "报告市人民政府并向社会公布"⟩
theorem rule_13b9d075f0b8_12 (e : Evidence) :
    review check_13b9d075f0b8_12 e = .complete ↔ fulfilled check_13b9d075f0b8_12 e :=
  complete_iff check_13b9d075f0b8_12 e
example : tests check_13b9d075f0b8_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第二十九条（节选）　市、县（市）住房和城乡建设部门应当会同同级文物、自然资源和规划部门编制历史建筑保护图则，
会同办理
-/
def check_4b0f51f78fb4_29 : Rule := ⟨.joint, "市、县（市）住房和城乡建设部门", "会同同级文物、自然资源和规划部门", "编制历史建筑保护图则"⟩
theorem rule_4b0f51f78fb4_29 (e : Evidence) :
    review check_4b0f51f78fb4_29 e = .complete ↔ fulfilled check_4b0f51f78fb4_29 e :=
  complete_iff check_4b0f51f78fb4_29 e
example : tests check_4b0f51f78fb4_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第十八条（节选）　市、县（市、区）教育主管部门应当会同体育主管部门制定学校围棋教育师资培养计划，
会同办理
-/
def check_1c458dddcc82_18 : Rule := ⟨.joint, "市、县（市、区）教育主管部门", "会同体育主管部门", "制定学校围棋教育师资培养计划"⟩
theorem rule_1c458dddcc82_18 (e : Evidence) :
    review check_1c458dddcc82_18 e = .complete ↔ fulfilled check_1c458dddcc82_18 e :=
  complete_iff check_1c458dddcc82_18 e
example : tests check_1c458dddcc82_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第二十九条（节选）　市、县（市、区）体育主管部门应当会同教育主管部门制定覆盖幼儿园、小学、初中和高中全阶段的校园围棋年度赛事计划，
会同办理
-/
def check_1c458dddcc82_29 : Rule := ⟨.joint, "市、县（市、区）体育主管部门", "会同教育主管部门", "制定覆盖幼儿园、小学、初中和高中全阶段的校园围棋年度赛事计划"⟩
theorem rule_1c458dddcc82_29 (e : Evidence) :
    review check_1c458dddcc82_29 e = .complete ↔ fulfilled check_1c458dddcc82_29 e :=
  complete_iff check_1c458dddcc82_29 e
example : tests check_1c458dddcc82_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b
原文节选
第十六条（节选）　联村（社区）服务团队应当定期到所联系的村、社区、网格开展指导和服务工作，
周期办理
-/
def check_5846782de0c8_16 : Rule := ⟨.period, "联村（社区）服务团队", "定期", "到所联系的村、社区、网格开展指导和服务工作"⟩
theorem rule_5846782de0c8_16 (e : Evidence) :
    review check_5846782de0c8_16 e = .complete ↔ fulfilled check_5846782de0c8_16 e :=
  complete_iff check_5846782de0c8_16 e
example : tests check_5846782de0c8_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b
原文节选
第十九条（节选）　市、县（市、区）人民政府及有关部门、单位应当按照国家和省有关规定开展城乡网格化服务管理有关业务信息的采集、交互、共享、加工、研判等工作，
依指定依据办理
-/
def check_5846782de0c8_19 : Rule := ⟨.basis, "市、县（市、区）人民政府及有关部门、单位", "按照国家和省有关规定", "开展城乡网格化服务管理有关业务信息的采集、交互、共享、加工、研判等工作"⟩
theorem rule_5846782de0c8_19 (e : Evidence) :
    review check_5846782de0c8_19 e = .complete ↔ fulfilled check_5846782de0c8_19 e :=
  complete_iff check_5846782de0c8_19 e
example : tests check_5846782de0c8_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第三十九条（节选）　民政部门应当会同有关部门建立居家养老服务机构及其从业人员信用管理制度，
会同办理
-/
def check_e7d352b9b692_39 : Rule := ⟨.joint, "民政部门", "会同有关部门", "建立居家养老服务机构及其从业人员信用管理制度"⟩
theorem rule_e7d352b9b692_39 (e : Evidence) :
    review check_e7d352b9b692_39 e = .complete ↔ fulfilled check_e7d352b9b692_39 e :=
  complete_iff check_e7d352b9b692_39 e
example : tests check_e7d352b9b692_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文节选
第九条（节选）　市、县（市、区）残疾人联合会及其所属的残疾人就业服务机构应当定期开展免费职业技能培训。
周期办理
-/
def check_fd92070b0ad0_9 : Rule := ⟨.period, "市、县（市、区）残疾人联合会及其所属的残疾人就业服务机构", "定期", "开展免费职业技能培训"⟩
theorem rule_fd92070b0ad0_9 (e : Evidence) :
    review check_fd92070b0ad0_9 e = .complete ↔ fulfilled check_fd92070b0ad0_9 e :=
  complete_iff check_fd92070b0ad0_9 e
example : tests check_fd92070b0ad0_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文节选
第十一条（节选）　残疾人联合会应当定期举办残疾人专场招聘活动。
周期办理
-/
def check_fd92070b0ad0_11 : Rule := ⟨.period, "残疾人联合会", "定期", "举办残疾人专场招聘活动"⟩
theorem rule_fd92070b0ad0_11 (e : Evidence) :
    review check_fd92070b0ad0_11 e = .complete ↔ fulfilled check_fd92070b0ad0_11 e :=
  complete_iff check_fd92070b0ad0_11 e
example : tests check_fd92070b0ad0_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文节选
第十三条（节选）　市、县（市、区）残疾人联合会应当会同民政、财政等主管部门加强残疾人庇护产品的推广和宣传，
会同办理
-/
def check_fd92070b0ad0_13 : Rule := ⟨.joint, "市、县（市、区）残疾人联合会", "会同民政、财政等主管部门", "加强残疾人庇护产品的推广和宣传"⟩
theorem rule_fd92070b0ad0_13 (e : Evidence) :
    review check_fd92070b0ad0_13 e = .complete ↔ fulfilled check_fd92070b0ad0_13 e :=
  complete_iff check_fd92070b0ad0_13 e
example : tests check_fd92070b0ad0_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文节选
第十五条（节选）　市、县（市、区）残疾人联合会应当会同住房和城乡建设、民政主管部门指导残疾人居家环境改造。
会同办理
-/
def check_fd92070b0ad0_15 : Rule := ⟨.joint, "市、县（市、区）残疾人联合会", "会同住房和城乡建设、民政主管部门", "指导残疾人居家环境改造"⟩
theorem rule_fd92070b0ad0_15 (e : Evidence) :
    review check_fd92070b0ad0_15 e = .complete ↔ fulfilled check_fd92070b0ad0_15 e :=
  complete_iff check_fd92070b0ad0_15 e
example : tests check_fd92070b0ad0_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文节选
第二十三条（节选）　市残疾人联合会应当会同志愿者工作的主管部门组织建立健全助残志愿服务组织培育机制，
会同办理
-/
def check_fd92070b0ad0_23 : Rule := ⟨.joint, "市残疾人联合会", "会同志愿者工作的主管部门", "组织建立健全助残志愿服务组织培育机制"⟩
theorem rule_fd92070b0ad0_23 (e : Evidence) :
    review check_fd92070b0ad0_23 e = .complete ↔ fulfilled check_fd92070b0ad0_23 e :=
  complete_iff check_fd92070b0ad0_23 e
example : tests check_fd92070b0ad0_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a9397073958
原文节选
第二十五条（节选）　住房和城乡建设主管部门应当会同有关部门对相关设计、施工图审查、施工、监理等单位相关工作人员开展免费业务培训。
会同办理
-/
def check_bf81089d071e_25 : Rule := ⟨.joint, "住房和城乡建设主管部门", "会同有关部门", "对相关设计、施工图审查、施工、监理等单位相关工作人员开展免费业务培训"⟩
theorem rule_bf81089d071e_25 (e : Evidence) :
    review check_bf81089d071e_25 e = .complete ↔ fulfilled check_bf81089d071e_25 e :=
  complete_iff check_bf81089d071e_25 e
example : tests check_bf81089d071e_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第三十三条（节选）　市物业主管部门应当会同相关部门制定物业服务等级标准，
会同办理
-/
def check_40bd46e35bce_33 : Rule := ⟨.joint, "市物业主管部门", "会同相关部门", "制定物业服务等级标准"⟩
theorem rule_40bd46e35bce_33 (e : Evidence) :
    review check_40bd46e35bce_33 e = .complete ↔ fulfilled check_40bd46e35bce_33 e :=
  complete_iff check_40bd46e35bce_33 e
example : tests check_40bd46e35bce_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce0c9aed3c1b
原文节选
第四十九条（节选）　设置于专有部分的共用设施设备发生损坏或者无法正常使用时，业主应当及时告知物业服务人或者有关专业单位，
及时办理
-/
def check_40bd46e35bce_49 : Rule := ⟨.time, "设置于专有部分的共用设施设备发生损坏或者无法正常使用时，业主", "及时", "告知物业服务人或者有关专业单位"⟩
theorem rule_40bd46e35bce_49 (e : Evidence) :
    review check_40bd46e35bce_49 e = .complete ↔ fulfilled check_40bd46e35bce_49 e :=
  complete_iff check_40bd46e35bce_49 e
example : tests check_40bd46e35bce_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第二十八条（节选）　人民法院对不适宜调解、当事人不愿调解或者调解不成的纠纷，应当及时将案件转入审理程序。
及时办理
-/
def check_f84fb5fab109_28 : Rule := ⟨.time, "人民法院对不适宜调解、当事人不愿调解或者调解不成的纠纷，", "及时", "将案件转入审理程序"⟩
theorem rule_f84fb5fab109_28 (e : Evidence) :
    review check_f84fb5fab109_28 e = .complete ↔ fulfilled check_f84fb5fab109_28 e :=
  complete_iff check_f84fb5fab109_28 e
example : tests check_f84fb5fab109_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第三十条（节选）　各级人民政府及有关部门、人民法院、人民检察院、群团组织等单位，对在日常工作中发现的属于本单位职责范围内的矛盾纠纷，应当及时组织化解；
及时办理
-/
def check_f84fb5fab109_30 : Rule := ⟨.time, "各级人民政府及有关部门、人民法院、人民检察院、群团组织等单位，对在日常工作中发现的属于本单位职责范围内的矛盾纠纷，", "及时", "组织化解"⟩
theorem rule_f84fb5fab109_30 (e : Evidence) :
    review check_f84fb5fab109_30 e = .complete ↔ fulfilled check_f84fb5fab109_30 e :=
  complete_iff check_f84fb5fab109_30 e
example : tests check_f84fb5fab109_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市碳账户建设和应用条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdab5f004762f
原文节选
第十五条（节选）　年综合能源消费总量五千吨标准煤以上的新设立工业企业，应当按照国家有关规定配备具有在线传输功能的三级能源计量器具。
依指定依据办理
-/
def check_4d16a80d1738_15 : Rule := ⟨.basis, "年综合能源消费总量五千吨标准煤以上的新设立工业企业，", "按照国家有关规定", "配备具有在线传输功能的三级能源计量器具"⟩
theorem rule_4d16a80d1738_15 (e : Evidence) :
    review check_4d16a80d1738_15 e = .complete ↔ fulfilled check_4d16a80d1738_15 e :=
  complete_iff check_4d16a80d1738_15 e
example : tests check_4d16a80d1738_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第二十三条（节选）　科学技术主管部门应当会同有关部门组织科创平台开展成果发布与推介、项目路演与对接、成果交易与竞拍等活动，
会同办理
-/
def check_0cd8da420cc0_23 : Rule := ⟨.joint, "科学技术主管部门", "会同有关部门", "组织科创平台开展成果发布与推介、项目路演与对接、成果交易与竞拍等活动"⟩
theorem rule_0cd8da420cc0_23 (e : Evidence) :
    review check_0cd8da420cc0_23 e = .complete ↔ fulfilled check_0cd8da420cc0_23 e :=
  complete_iff check_0cd8da420cc0_23 e
example : tests check_0cd8da420cc0_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当会同司法机关加强科创平台科技成果的知识产权保护，
会同办理
-/
def check_0cd8da420cc0_32 : Rule := ⟨.joint, "市、县（市、区）人民政府", "会同司法机关", "加强科创平台科技成果的知识产权保护"⟩
theorem rule_0cd8da420cc0_32 (e : Evidence) :
    review check_0cd8da420cc0_32 e = .complete ↔ fulfilled check_0cd8da420cc0_32 e :=
  complete_iff check_0cd8da420cc0_32 e
example : tests check_0cd8da420cc0_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
