import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第三十条（节选）　人力资源服务机构接受用人单位委托招聘人员，应当要求用人单位提供招聘简章、营业执照或者有关部门批准设立的文件、经办人的身份证件、用人单位的委托证明，并对所提供材料的真实性、合法性进行审查。
同案两步履行核对
-/
def check_0d5e7ec4a0ea_30 : Rule :=
  ⟨"人力资源服务机构接受用人单位委托招聘人员，应当", "要求用人单位提供招聘简章、营业执照或者有关部门批准设立的文件、经办人的身份证件、用人单位的委托证明", "并", "对所提供材料的真实性、合法性进行审查", .must⟩
theorem rule_0d5e7ec4a0ea_30 (e : Evidence) :
    review check_0d5e7ec4a0ea_30 e = .met ↔ complete check_0d5e7ec4a0ea_30 e :=
  met_iff check_0d5e7ec4a0ea_30 e
example : tests check_0d5e7ec4a0ea_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第十六条（节选）　〔提交与报告〕企业应当将属于职工代表大会或者职工大会职权范围内的事项提交职工代表大会或者职工大会审议或者通过，并报告决议的执行情况。
同案两步履行核对
-/
def check_e69b71c6de7d_16 : Rule :=
  ⟨"〔提交与报告〕企业应当", "将属于职工代表大会或者职工大会职权范围内的事项提交职工代表大会或者职工大会审议或者通过", "并", "报告决议的执行情况", .must⟩
theorem rule_e69b71c6de7d_16 (e : Evidence) :
    review check_e69b71c6de7d_16 e = .met ↔ complete check_e69b71c6de7d_16 e :=
  met_iff check_e69b71c6de7d_16 e
example : tests check_e69b71c6de7d_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第十条（节选）　政府及其有关部门在政府资金安排、土地供应、税费减免、资质许可、标准制定、项目申报、职称评定、人力资源政策等方面，应当依法平等对待各类市场主体，不得制定或者实施歧视性政策措施。
同案履行及禁止核对
-/
def check_7d5f79c19065_10 : Rule :=
  ⟨"政府及其有关部门在政府资金安排、土地供应、税费减免、资质许可、标准制定、项目申报、职称评定、人力资源政策等方面，应当", "依法平等对待各类市场主体", "不得", "制定或者实施歧视性政策措施", .mustNot⟩
theorem rule_7d5f79c19065_10 (e : Evidence) :
    review check_7d5f79c19065_10 e = .met ↔ complete check_7d5f79c19065_10 e :=
  met_iff check_7d5f79c19065_10 e
example : tests check_7d5f79c19065_10 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c569ba0640
原文节选
第二条（节选）　公民举报应当尊重事实，不得捏造或者歪曲事实进行诬告陷害。
同案履行及禁止核对
-/
def check_b7a54b5d0b4a_2 : Rule :=
  ⟨"公民举报应当", "尊重事实", "不得", "捏造或者歪曲事实进行诬告陷害", .mustNot⟩
theorem rule_b7a54b5d0b4a_2 (e : Evidence) :
    review check_b7a54b5d0b4a_2 e = .met ↔ complete check_b7a54b5d0b4a_2 e :=
  met_iff check_b7a54b5d0b4a_2 e
example : tests check_b7a54b5d0b4a_2 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文节选
第十三条（节选）　车站、机场、广场、城乡集贸市场等公共场所，应当配备必要的设施设备，提供便利的公共文化服务。
并列行动分别核对
-/
def check_4856bd18d1e6_13 : Rule :=
  ⟨"车站、机场、广场、城乡集贸市场等公共场所，应当", "配备必要的设施设备", "", "提供便利的公共文化服务", .must⟩
theorem rule_4856bd18d1e6_13 (e : Evidence) :
    review check_4856bd18d1e6_13 e = .met ↔ complete check_4856bd18d1e6_13 e :=
  met_iff check_4856bd18d1e6_13 e
example : tests check_4856bd18d1e6_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第三十九条（节选）　车辆载运不可解体物品，车货总体的外廓尺寸或者总质量超过公路、公路桥梁、公路隧道的限载、限高、限宽、限长标准的，从事运输的单位和个人应当向交通运输主管部门申请公路超限运输许可，并按国家规定提供相关材料。
同案两步履行核对
-/
def check_d932bb9df816_39 : Rule :=
  ⟨"车辆载运不可解体物品，车货总体的外廓尺寸或者总质量超过公路、公路桥梁、公路隧道的限载、限高、限宽、限长标准的，从事运输的单位和个人应当", "向交通运输主管部门申请公路超限运输许可", "并", "按国家规定提供相关材料", .must⟩
theorem rule_d932bb9df816_39 (e : Evidence) :
    review check_d932bb9df816_39 e = .met ↔ complete check_d932bb9df816_39 e :=
  met_iff check_d932bb9df816_39 e
example : tests check_d932bb9df816_39 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第六十条（节选）　农村公路养护工程费应当全额用于农村公路养护工程，不得改变计划、截留、侵占和挪作他用。
同案履行及禁止核对
-/
def check_d932bb9df816_60 : Rule :=
  ⟨"农村公路养护工程费应当", "全额用于农村公路养护工程", "不得", "改变计划、截留、侵占和挪作他用", .mustNot⟩
theorem rule_d932bb9df816_60 (e : Evidence) :
    review check_d932bb9df816_60 e = .met ↔ complete check_d932bb9df816_60 e :=
  met_iff check_d932bb9df816_60 e
example : tests check_d932bb9df816_60 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第九条（节选）　司法鉴定机构和司法鉴定人应当遵守法律、法规，遵守职业道德、执业纪律、程序规则、技术标准和操作规范。
并列行动分别核对
-/
def check_081fce7e2528_9 : Rule :=
  ⟨"司法鉴定机构和司法鉴定人应当", "遵守法律、法规", "", "遵守职业道德、执业纪律、程序规则、技术标准和操作规范", .must⟩
theorem rule_081fce7e2528_9 (e : Evidence) :
    review check_081fce7e2528_9 e = .met ↔ complete check_081fce7e2528_9 e :=
  met_iff check_081fce7e2528_9 e
example : tests check_081fce7e2528_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第二十九条（节选）　已取得供水经营权的供水单位，经审查符合本条例第二十八条第一款规定的，设区的市或者县（市、区）供水行政主管部门应当与其签订特许经营协议，并报上级主管部门备案。
同案两步履行核对
-/
def check_d676c5667999_29 : Rule :=
  ⟨"已取得供水经营权的供水单位，经审查符合本条例第二十八条第一款规定的，设区的市或者县（市、区）供水行政主管部门应当", "与其签订特许经营协议", "并", "报上级主管部门备案", .must⟩
theorem rule_d676c5667999_29 (e : Evidence) :
    review check_d676c5667999_29 e = .met ↔ complete check_d676c5667999_29 e :=
  met_iff check_d676c5667999_29 e
example : tests check_d676c5667999_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第三十八条（节选）　城市公共场所的阅报栏、信息栏、条幅、布幔、旗帜、充气装置、实物造型应当在规定的时间、地点设置，并与周围景观相协调。
同案两步履行核对
-/
def check_36bb073df22f_38 : Rule :=
  ⟨"城市公共场所的阅报栏、信息栏、条幅、布幔、旗帜、充气装置、实物造型应当", "在规定的时间、地点设置", "并", "与周围景观相协调", .must⟩
theorem rule_36bb073df22f_38 (e : Evidence) :
    review check_36bb073df22f_38 e = .met ↔ complete check_36bb073df22f_38 e :=
  met_iff check_36bb073df22f_38 e
example : tests check_36bb073df22f_38 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第五十三条（节选）　地下管线建设单位和产权、管理单位向城市城建档案管理机构移交的地下管线工程档案应当真实、准确、完整，不得涂改、伪造。
同案履行及禁止核对
-/
def check_9243aba48f93_53 : Rule :=
  ⟨"地下管线建设单位和产权、管理单位向城市城建档案管理机构移交的地下管线工程档案应当", "真实、准确、完整", "不得", "涂改、伪造", .mustNot⟩
theorem rule_9243aba48f93_53 (e : Evidence) :
    review check_9243aba48f93_53 e = .met ↔ complete check_9243aba48f93_53 e :=
  met_iff check_9243aba48f93_53 e
example : tests check_9243aba48f93_53 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第二十三条（节选）　城市管理综合执法人员在执法过程中应当全面、客观、公正收集相关证据，并完整保存。
同案两步履行核对
-/
def check_472d861e4bd9_23 : Rule :=
  ⟨"城市管理综合执法人员在执法过程中应当", "全面、客观、公正收集相关证据", "并", "完整保存", .must⟩
theorem rule_472d861e4bd9_23 (e : Evidence) :
    review check_472d861e4bd9_23 e = .met ↔ complete check_472d861e4bd9_23 e :=
  met_iff check_472d861e4bd9_23 e
example : tests check_472d861e4bd9_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第二十二条（节选）　城镇应当发展垂直绿化、屋顶绿化等多种形式的立体绿化，鼓励对既有建筑进行立体绿化改造。
并列行动分别核对
-/
def check_71781dd3b785_22 : Rule :=
  ⟨"城镇应当", "发展垂直绿化、屋顶绿化等多种形式的立体绿化", "", "鼓励对既有建筑进行立体绿化改造", .must⟩
theorem rule_71781dd3b785_22 (e : Evidence) :
    review check_71781dd3b785_22 e = .met ↔ complete check_71781dd3b785_22 e :=
  met_iff check_71781dd3b785_22 e
example : tests check_71781dd3b785_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第五十九条（节选）　运输煤炭、水泥、石灰、石膏、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆和船舶应当采取密闭或者其他有效措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。
同案两步履行核对
-/
def check_580eaeaf8397_59 : Rule :=
  ⟨"运输煤炭、水泥、石灰、石膏、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆和船舶应当", "采取密闭或者其他有效措施防止物料遗撒造成扬尘污染", "并", "按照规定路线行驶", .must⟩
theorem rule_580eaeaf8397_59 (e : Evidence) :
    review check_580eaeaf8397_59 e = .met ↔ complete check_580eaeaf8397_59 e :=
  met_iff check_580eaeaf8397_59 e
example : tests check_580eaeaf8397_59 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第三十四条（节选）　宗教团体、宗教院校、宗教活动场所按照国家有关规定接受境内外组织或者个人的捐赠，应当用于与该宗教团体、宗教院校、宗教活动场所宗旨相符的活动，不得私分或者挪用。
同案履行及禁止核对
-/
def check_c35710361adb_34 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所按照国家有关规定接受境内外组织或者个人的捐赠，应当", "用于与该宗教团体、宗教院校、宗教活动场所宗旨相符的活动", "不得", "私分或者挪用", .mustNot⟩
theorem rule_c35710361adb_34 (e : Evidence) :
    review check_c35710361adb_34 e = .met ↔ complete check_c35710361adb_34 e :=
  met_iff check_c35710361adb_34 e
example : tests check_c35710361adb_34 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第四十一条（节选）　一切组织和个人都必须尊重代表的权利，支持代表执行代表职务。
并列行动分别核对
-/
def check_b2b4f1052571_41 : Rule :=
  ⟨"一切组织和个人都必须", "尊重代表的权利", "", "支持代表执行代表职务", .must⟩
theorem rule_b2b4f1052571_41 (e : Evidence) :
    review check_b2b4f1052571_41 e = .met ↔ complete check_b2b4f1052571_41 e :=
  met_iff check_b2b4f1052571_41 e
example : tests check_b2b4f1052571_41 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第二十九条（节选）　农民专业合作社对于财政直接补助形成的财产和他人捐赠的财产，应当建立单独的台账，并接受有关部门的审计或者捐赠人的监督。
同案两步履行核对
-/
def check_b9076149f48b_29 : Rule :=
  ⟨"农民专业合作社对于财政直接补助形成的财产和他人捐赠的财产，应当", "建立单独的台账", "并", "接受有关部门的审计或者捐赠人的监督", .must⟩
theorem rule_b9076149f48b_29 (e : Evidence) :
    review check_b9076149f48b_29 e = .met ↔ complete check_b9076149f48b_29 e :=
  met_iff check_b9076149f48b_29 e
example : tests check_b9076149f48b_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第十三条（节选）　县级以上发展改革、财政、生态环境、住房和城乡建设、水利、农业农村、林业、统计等有关部门，乡（镇）人民政府、街道办事处，农村集体经济组织、村（居）民委员会、村民小组以及相关组织或者个人应当配合土地调查工作，如实提供相关资料。
并列行动分别核对
-/
def check_1882bff3fd14_13 : Rule :=
  ⟨"县级以上发展改革、财政、生态环境、住房和城乡建设、水利、农业农村、林业、统计等有关部门，乡（镇）人民政府、街道办事处，农村集体经济组织、村（居）民委员会、村民小组以及相关组织或者个人应当", "配合土地调查工作", "", "如实提供相关资料", .must⟩
theorem rule_1882bff3fd14_13 (e : Evidence) :
    review check_1882bff3fd14_13 e = .met ↔ complete check_1882bff3fd14_13 e :=
  met_iff check_1882bff3fd14_13 e
example : tests check_1882bff3fd14_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第三十八条（节选）　工会应当维护董事会、监事会中职工代表的合法权益，支持其履行职责。
并列行动分别核对
-/
def check_1e5dcf0eaa52_38 : Rule :=
  ⟨"工会应当", "维护董事会、监事会中职工代表的合法权益", "", "支持其履行职责", .must⟩
theorem rule_1e5dcf0eaa52_38 (e : Evidence) :
    review check_1e5dcf0eaa52_38 e = .met ↔ complete check_1e5dcf0eaa52_38 e :=
  met_iff check_1e5dcf0eaa52_38 e
example : tests check_1e5dcf0eaa52_38 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第十九条（节选）　普通高等学校、普通高级中学、中等职业学校、特殊教育机构职业高中班（部）就读的残疾学生，学校和特殊教育机构应当减少或者免除其学费和其他费用，并给予生活资助。
同案两步履行核对
-/
def check_bed25dc007e5_19 : Rule :=
  ⟨"普通高等学校、普通高级中学、中等职业学校、特殊教育机构职业高中班（部）就读的残疾学生，学校和特殊教育机构应当", "减少或者免除其学费和其他费用", "并", "给予生活资助", .must⟩
theorem rule_bed25dc007e5_19 (e : Evidence) :
    review check_bed25dc007e5_19 e = .met ↔ complete check_bed25dc007e5_19 e :=
  met_iff check_bed25dc007e5_19 e
example : tests check_bed25dc007e5_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第二十一条（节选）　普通高级中学、中等职业学校、高等院校必须招收符合国家规定录取标准的残疾考生入学，不得因其残疾而拒绝招收；
同案履行及禁止核对
-/
def check_bed25dc007e5_21 : Rule :=
  ⟨"普通高级中学、中等职业学校、高等院校必须", "招收符合国家规定录取标准的残疾考生入学", "不得", "因其残疾而拒绝招收", .mustNot⟩
theorem rule_bed25dc007e5_21 (e : Evidence) :
    review check_bed25dc007e5_21 e = .met ↔ complete check_bed25dc007e5_21 e :=
  met_iff check_bed25dc007e5_21 e
example : tests check_bed25dc007e5_21 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第五十三条（节选）　大型企业向中小民营经济组织采购货物、工程、服务等，应当合理约定付款期限并及时支付账款，不得以收到第三方付款作为向中小民营经济组织支付账款的条件。
同案履行及禁止核对
-/
def check_5824505e4a11_53 : Rule :=
  ⟨"大型企业向中小民营经济组织采购货物、工程、服务等，应当", "合理约定付款期限并及时支付账款", "不得", "以收到第三方付款作为向中小民营经济组织支付账款的条件", .mustNot⟩
theorem rule_5824505e4a11_53 (e : Evidence) :
    review check_5824505e4a11_53 e = .met ↔ complete check_5824505e4a11_53 e :=
  met_iff check_5824505e4a11_53 e
example : tests check_5824505e4a11_53 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第三十九条（节选）　县级以上人民政府及其有关部门，应当做好自然灾害、事故灾难和公共卫生事件的监测工作，及时报告异常信息。
并列行动分别核对
-/
def check_8aee92e0b832_39 : Rule :=
  ⟨"县级以上人民政府及其有关部门，应当", "做好自然灾害、事故灾难和公共卫生事件的监测工作", "", "及时报告异常信息", .must⟩
theorem rule_8aee92e0b832_39 (e : Evidence) :
    review check_8aee92e0b832_39 e = .met ↔ complete check_8aee92e0b832_39 e :=
  met_iff check_8aee92e0b832_39 e
example : tests check_8aee92e0b832_39 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第四十三条（节选）　受到自然灾害危害或者发生事故灾难、公共卫生事件的单位，应当启动本单位的应急预案进行先期处置，同时上报相关情况。
同案两步履行核对
-/
def check_8aee92e0b832_43 : Rule :=
  ⟨"受到自然灾害危害或者发生事故灾难、公共卫生事件的单位，应当", "启动本单位的应急预案进行先期处置", "同时", "上报相关情况", .must⟩
theorem rule_8aee92e0b832_43 (e : Evidence) :
    review check_8aee92e0b832_43 e = .met ↔ complete check_8aee92e0b832_43 e :=
  met_iff check_8aee92e0b832_43 e
example : tests check_8aee92e0b832_43 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第六十五条（节选）　人民法院和有关部门，对侵犯老年人合法权益的申诉、控告和检举，应当依法及时受理，不得推诿、拖延。
同案履行及禁止核对
-/
def check_d8db80da7842_65 : Rule :=
  ⟨"人民法院和有关部门，对侵犯老年人合法权益的申诉、控告和检举，应当", "依法及时受理", "不得", "推诿、拖延", .mustNot⟩
theorem rule_d8db80da7842_65 (e : Evidence) :
    review check_d8db80da7842_65 e = .met ↔ complete check_d8db80da7842_65 e :=
  met_iff check_d8db80da7842_65 e
example : tests check_d8db80da7842_65 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第二十三条（节选）　非机动车牌证丢失，车辆所有人应当持身份证明到原发证机关申请补领，并交验车辆。
同案两步履行核对
-/
def check_d4eb0b0ee6bd_23 : Rule :=
  ⟨"非机动车牌证丢失，车辆所有人应当", "持身份证明到原发证机关申请补领", "并", "交验车辆", .must⟩
theorem rule_d4eb0b0ee6bd_23 (e : Evidence) :
    review check_d4eb0b0ee6bd_23 e = .met ↔ complete check_d4eb0b0ee6bd_23 e :=
  met_iff check_d4eb0b0ee6bd_23 e
example : tests check_d4eb0b0ee6bd_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第十一条（节选）　修改防洪规划，应当报经原批准机关批准，不得擅自修改。
同案履行及禁止核对
-/
def check_0fe6b905fee2_11 : Rule :=
  ⟨"修改防洪规划，应当", "报经原批准机关批准", "不得", "擅自修改", .mustNot⟩
theorem rule_0fe6b905fee2_11 (e : Evidence) :
    review check_0fe6b905fee2_11 e = .met ↔ complete check_0fe6b905fee2_11 e :=
  met_iff check_0fe6b905fee2_11 e
example : tests check_0fe6b905fee2_11 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第三十条（节选）　对刑满释放的未成年人，未成年犯管教所应当提前通知其父母或者其他监护人按时将其接回，并协助落实安置帮教措施；
同案两步履行核对
-/
def check_77f92a76a749_30 : Rule :=
  ⟨"对刑满释放的未成年人，未成年犯管教所应当", "提前通知其父母或者其他监护人按时将其接回", "并", "协助落实安置帮教措施", .must⟩
theorem rule_77f92a76a749_30 (e : Evidence) :
    review check_77f92a76a749_30 e = .met ↔ complete check_77f92a76a749_30 e :=
  met_iff check_77f92a76a749_30 e
example : tests check_77f92a76a749_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第五十三条（节选）　资源开采型城市和独立工矿区应当发展与市场需求相适应的产业，引导劳动者转移就业。
并列行动分别核对
-/
def check_561be661a124_53 : Rule :=
  ⟨"资源开采型城市和独立工矿区应当", "发展与市场需求相适应的产业", "", "引导劳动者转移就业", .must⟩
theorem rule_561be661a124_53 (e : Evidence) :
    review check_561be661a124_53 e = .met ↔ complete check_561be661a124_53 e :=
  met_iff check_561be661a124_53 e
example : tests check_561be661a124_53 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
原文节选
第十五条（节选）　县级以上总工会，产业工会，区域性、行业性工会联合会，新业态平台企业工会以及关联企业工会等，应当加强对新业态平台企业以及关联企业遵守劳动法律法规情况的监督，督促企业在制定规章制度等重大事项中遵守劳动法律法规。
并列行动分别核对
-/
def check_30978083a6d0_15 : Rule :=
  ⟨"县级以上总工会，产业工会，区域性、行业性工会联合会，新业态平台企业工会以及关联企业工会等，应当", "加强对新业态平台企业以及关联企业遵守劳动法律法规情况的监督", "", "督促企业在制定规章制度等重大事项中遵守劳动法律法规", .must⟩
theorem rule_30978083a6d0_15 (e : Evidence) :
    review check_30978083a6d0_15 e = .met ↔ complete check_30978083a6d0_15 e :=
  met_iff check_30978083a6d0_15 e
example : tests check_30978083a6d0_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第二十九条（节选）　为公共利益的需要，征收国有土地上单位、个人的建筑，应当给予被征收人公平补偿，并严格按照法定程序拆除所征收的建筑。
同案两步履行核对
-/
def check_08393770acca_29 : Rule :=
  ⟨"为公共利益的需要，征收国有土地上单位、个人的建筑，应当", "给予被征收人公平补偿", "并", "严格按照法定程序拆除所征收的建筑", .must⟩
theorem rule_08393770acca_29 (e : Evidence) :
    review check_08393770acca_29 e = .met ↔ complete check_08393770acca_29 e :=
  met_iff check_08393770acca_29 e
example : tests check_08393770acca_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第四条（节选）　交易各方必须遵守法律、法规，不得损害国家利益、社会公共利益以及其他单位和个人的合法权益。
同案履行及禁止核对
-/
def check_7e62a9b07b49_4 : Rule :=
  ⟨"交易各方必须", "遵守法律、法规", "不得", "损害国家利益、社会公共利益以及其他单位和个人的合法权益", .mustNot⟩
theorem rule_7e62a9b07b49_4 (e : Evidence) :
    review check_7e62a9b07b49_4 e = .met ↔ complete check_7e62a9b07b49_4 e :=
  met_iff check_7e62a9b07b49_4 e
example : tests check_7e62a9b07b49_4 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第六十条（节选）　建设工程质量安全监督机构发现有未履行基本建设程序而擅自开工的建设工程，应当责令立即停工，并依法处理。
同案两步履行核对
-/
def check_942a65b11222_60 : Rule :=
  ⟨"建设工程质量安全监督机构发现有未履行基本建设程序而擅自开工的建设工程，应当", "责令立即停工", "并", "依法处理", .must⟩
theorem rule_942a65b11222_60 (e : Evidence) :
    review check_942a65b11222_60 e = .met ↔ complete check_942a65b11222_60 e :=
  met_iff check_942a65b11222_60 e
example : tests check_942a65b11222_60 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第十条（节选）　县级以上人民政府及有关部门对单位和个人的意见建议、举报投诉，应当及时处理，并给予答复。
同案两步履行核对
-/
def check_3d8e0b707c23_10 : Rule :=
  ⟨"县级以上人民政府及有关部门对单位和个人的意见建议、举报投诉，应当", "及时处理", "并", "给予答复", .must⟩
theorem rule_3d8e0b707c23_10 (e : Evidence) :
    review check_3d8e0b707c23_10 e = .met ↔ complete check_3d8e0b707c23_10 e :=
  met_iff check_3d8e0b707c23_10 e
example : tests check_3d8e0b707c23_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第十四条（节选）　单位或者个人持有本省尚未登记保存的果树种质资源的，应当送交省级种质资源库（圃）登记保存或者由当地果业行政主管部门、果业科研机构转交果树种质资源库（圃）登记保存，并给予持有人适当的经济补偿。
同案两步履行核对
-/
def check_b0d0a0fc89a5_14 : Rule :=
  ⟨"单位或者个人持有本省尚未登记保存的果树种质资源的，应当", "送交省级种质资源库（圃）登记保存或者由当地果业行政主管部门、果业科研机构转交果树种质资源库（圃）登记保存", "并", "给予持有人适当的经济补偿", .must⟩
theorem rule_b0d0a0fc89a5_14 (e : Evidence) :
    review check_b0d0a0fc89a5_14 e = .met ↔ complete check_b0d0a0fc89a5_14 e :=
  met_iff check_b0d0a0fc89a5_14 e
example : tests check_b0d0a0fc89a5_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第十八条（节选）　经过审定的果树新品种的名称，应当体现文化内涵和地域特色，并与相同或者相近的植物属或者种中已知品种的名称相区别。
同案两步履行核对
-/
def check_b0d0a0fc89a5_18 : Rule :=
  ⟨"经过审定的果树新品种的名称，应当", "体现文化内涵和地域特色", "并", "与相同或者相近的植物属或者种中已知品种的名称相区别", .must⟩
theorem rule_b0d0a0fc89a5_18 (e : Evidence) :
    review check_b0d0a0fc89a5_18 e = .met ↔ complete check_b0d0a0fc89a5_18 e :=
  met_iff check_b0d0a0fc89a5_18 e
example : tests check_b0d0a0fc89a5_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省档案条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01743413e92f7cff
原文节选
第三十四条（节选）　单位和个人利用档案时应当遵守查阅档案的有关规定，不得损毁、丢失、抽取、涂改、伪造或者擅自抄录、复制和公布档案。
同案履行及禁止核对
-/
def check_39788490fa08_34 : Rule :=
  ⟨"单位和个人利用档案时应当", "遵守查阅档案的有关规定", "不得", "损毁、丢失、抽取、涂改、伪造或者擅自抄录、复制和公布档案", .mustNot⟩
theorem rule_39788490fa08_34 (e : Evidence) :
    review check_39788490fa08_34 e = .met ↔ complete check_39788490fa08_34 e :=
  met_iff check_39788490fa08_34 e
example : tests check_39788490fa08_34 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第十五条（节选）　建设用地规划条件中应当明确绿色建筑等级、能源、能耗、装配式建筑适用标准，并作为国有土地使用权出让合同或者国有土地划拨决定书的组成部分。
同案两步履行核对
-/
def check_60dc079f50f2_15 : Rule :=
  ⟨"建设用地规划条件中应当", "明确绿色建筑等级、能源、能耗、装配式建筑适用标准", "并", "作为国有土地使用权出让合同或者国有土地划拨决定书的组成部分", .must⟩
theorem rule_60dc079f50f2_15 (e : Evidence) :
    review check_60dc079f50f2_15 e = .met ↔ complete check_60dc079f50f2_15 e :=
  met_iff check_60dc079f50f2_15 e
example : tests check_60dc079f50f2_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第二十一条（节选）　国有小型水工程、集体水工程实行拍卖或股份制改造的，其资产必须进行评估，并依照有关规定申报审批。
同案两步履行核对
-/
def check_7b5cea3799a4_21 : Rule :=
  ⟨"国有小型水工程、集体水工程实行拍卖或股份制改造的，其资产必须", "进行评估", "并", "依照有关规定申报审批", .must⟩
theorem rule_7b5cea3799a4_21 (e : Evidence) :
    review check_7b5cea3799a4_21 e = .met ↔ complete check_7b5cea3799a4_21 e :=
  met_iff check_7b5cea3799a4_21 e
example : tests check_7b5cea3799a4_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第三条（节选）　消费者合法权益的保护应当遵循国家保护、经营者自律、消费者维护自身权益与社会监督相结合的原则，保障和方便消费者行使权利。
并列行动分别核对
-/
def check_79513a30ca8f_3 : Rule :=
  ⟨"消费者合法权益的保护应当", "遵循国家保护、经营者自律、消费者维护自身权益与社会监督相结合的原则", "", "保障和方便消费者行使权利", .must⟩
theorem rule_79513a30ca8f_3 (e : Evidence) :
    review check_79513a30ca8f_3 e = .met ↔ complete check_79513a30ca8f_3 e :=
  met_iff check_79513a30ca8f_3 e
example : tests check_79513a30ca8f_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第五十一条（节选）　各级人民政府、有关部门在履行消防工作职责中发现火灾隐患，应当通知有关单位或者个人立即采取措施消除火灾隐患，并进行复查。
同案两步履行核对
-/
def check_a983eb2c3aed_51 : Rule :=
  ⟨"各级人民政府、有关部门在履行消防工作职责中发现火灾隐患，应当", "通知有关单位或者个人立即采取措施消除火灾隐患", "并", "进行复查", .must⟩
theorem rule_a983eb2c3aed_51 (e : Evidence) :
    review check_a983eb2c3aed_51 e = .met ↔ complete check_a983eb2c3aed_51 e :=
  met_iff check_a983eb2c3aed_51 e
example : tests check_a983eb2c3aed_51 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省生态环境监测服务监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fee6514672aab
原文节选
第九条（节选）　需要分包生态环境监测服务项目的，接受分包的生态环境监测服务机构应当具备相应的条件和能力，并事先取得委托人对分包的生态环境监测服务项目的书面同意。
同案两步履行核对
-/
def check_459b02bc5b9d_9 : Rule :=
  ⟨"需要分包生态环境监测服务项目的，接受分包的生态环境监测服务机构应当", "具备相应的条件和能力", "并", "事先取得委托人对分包的生态环境监测服务项目的书面同意", .must⟩
theorem rule_459b02bc5b9d_9 (e : Evidence) :
    review check_459b02bc5b9d_9 e = .met ↔ complete check_459b02bc5b9d_9 e :=
  met_iff check_459b02bc5b9d_9 e
example : tests check_459b02bc5b9d_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第十五条（节选）　石峁遗址保护规划应当纳入当地城乡建设发展规划，并与土地利用总体规划等相衔接。
同案两步履行核对
-/
def check_e26d9d33de57_15 : Rule :=
  ⟨"石峁遗址保护规划应当", "纳入当地城乡建设发展规划", "并", "与土地利用总体规划等相衔接", .must⟩
theorem rule_e26d9d33de57_15 (e : Evidence) :
    review check_e26d9d33de57_15 e = .met ↔ complete check_e26d9d33de57_15 e :=
  met_iff check_e26d9d33de57_15 e
example : tests check_e26d9d33de57_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第三十四条（节选）　探矿权人、采矿权人转让探矿权、采矿权应当符合国务院《探矿权采矿权转让管理办法》规定的情形和条件，并经依法批准。
同案两步履行核对
-/
def check_eca64a133a9b_34 : Rule :=
  ⟨"探矿权人、采矿权人转让探矿权、采矿权应当", "符合国务院《探矿权采矿权转让管理办法》规定的情形和条件", "并", "经依法批准", .must⟩
theorem rule_eca64a133a9b_34 (e : Evidence) :
    review check_eca64a133a9b_34 e = .met ↔ complete check_eca64a133a9b_34 e :=
  met_iff check_eca64a133a9b_34 e
example : tests check_eca64a133a9b_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbda000c25
原文节选
第二十二条（节选）　股份合作企业股东会和董事会研究决定有关涉及优先股股东权益的问题，应当事先征得优先股股东的同意，并邀请优先股股东列席会议。
同案两步履行核对
-/
def check_10fc39ce3a38_22 : Rule :=
  ⟨"股份合作企业股东会和董事会研究决定有关涉及优先股股东权益的问题，应当", "事先征得优先股股东的同意", "并", "邀请优先股股东列席会议", .must⟩
theorem rule_10fc39ce3a38_22 (e : Evidence) :
    review check_10fc39ce3a38_22 e = .met ↔ complete check_10fc39ce3a38_22 e :=
  met_iff check_10fc39ce3a38_22 e
example : tests check_10fc39ce3a38_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第二十四条（节选）　收到书面报告的地震工作主管部门，应当及时登记，并出具接收凭证。
同案两步履行核对
-/
def check_0e4ea36d8450_24 : Rule :=
  ⟨"收到书面报告的地震工作主管部门，应当", "及时登记", "并", "出具接收凭证", .must⟩
theorem rule_0e4ea36d8450_24 (e : Evidence) :
    review check_0e4ea36d8450_24 e = .met ↔ complete check_0e4ea36d8450_24 e :=
  met_iff check_0e4ea36d8450_24 e
example : tests check_0e4ea36d8450_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第十三条（节选）　开展非物质文化遗产调查，应当客观、真实记录非物质文化遗产的形态和传承脉络，不得编造歪曲调查信息。
同案履行及禁止核对
-/
def check_cd97ca87bbe7_13 : Rule :=
  ⟨"开展非物质文化遗产调查，应当", "客观、真实记录非物质文化遗产的形态和传承脉络", "不得", "编造歪曲调查信息", .mustNot⟩
theorem rule_cd97ca87bbe7_13 (e : Evidence) :
    review check_cd97ca87bbe7_13 e = .met ↔ complete check_cd97ca87bbe7_13 e :=
  met_iff check_cd97ca87bbe7_13 e
example : tests check_cd97ca87bbe7_13 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第二十四条（节选）　县级以上文化主管部门认定非物质文化遗产代表性传承人，应当按照本条例有关非物质文化遗产代表性项目评审的规定进行认定，并将所认定的代表性传承人名单予以公布。
同案两步履行核对
-/
def check_cd97ca87bbe7_24 : Rule :=
  ⟨"县级以上文化主管部门认定非物质文化遗产代表性传承人，应当", "按照本条例有关非物质文化遗产代表性项目评审的规定进行认定", "并", "将所认定的代表性传承人名单予以公布", .must⟩
theorem rule_cd97ca87bbe7_24 (e : Evidence) :
    review check_cd97ca87bbe7_24 e = .met ↔ complete check_cd97ca87bbe7_24 e :=
  met_iff check_cd97ca87bbe7_24 e
example : tests check_cd97ca87bbe7_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第三十五条（节选）　如因规划变更，指定区域不再用作食品摊贩经营的，食品摊贩经营者应当配合登记备案部门办理登记卡注销，并退出该经营区域。
同案两步履行核对
-/
def check_24bcf4fbd2f5_35 : Rule :=
  ⟨"如因规划变更，指定区域不再用作食品摊贩经营的，食品摊贩经营者应当", "配合登记备案部门办理登记卡注销", "并", "退出该经营区域", .must⟩
theorem rule_24bcf4fbd2f5_35 (e : Evidence) :
    review check_24bcf4fbd2f5_35 e = .met ↔ complete check_24bcf4fbd2f5_35 e :=
  met_iff check_24bcf4fbd2f5_35 e
example : tests check_24bcf4fbd2f5_35 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
