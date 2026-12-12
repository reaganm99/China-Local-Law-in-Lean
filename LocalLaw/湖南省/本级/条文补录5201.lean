import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第四十二条（节选）　各级人民政府用于乡村应急抢险、救灾的财政资金、物资使用或者发放，按照国家有关规定执行。
单类引用要求核对
-/
def check_a3165bd450e6_42 : Rule :=
  ⟨"各级人民政府用于乡村应急抢险、救灾的财政资金、物资使用或者发放，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_a3165bd450e6_42 (e : Evidence) :
    review check_a3165bd450e6_42 e = .conforms ↔ aligned check_a3165bd450e6_42 e :=
  aligned_iff check_a3165bd450e6_42 e
example : tests check_a3165bd450e6_42 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410ef4a97
原文节选
第二十四条（节选）　质询案的提出和答复，特定问题调查委员会的组织和活动，按照有关法律法规的规定执行。
两类引用要求核对
-/
def check_6c4c3da238b9_24 : Rule :=
  ⟨"质询案的提出和答复，特定问题调查委员会的组织和活动，", "按照有关法律法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_6c4c3da238b9_24 (e : Evidence) :
    review check_6c4c3da238b9_24 e = .conforms ↔ aligned check_6c4c3da238b9_24 e :=
  aligned_iff check_6c4c3da238b9_24 e
example : tests check_6c4c3da238b9_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省促进金融支持科技型中小企业创新发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961433cb5c4fe7
原文节选
第十一条（节选）　对挪作他用的，应当依法追回资金，由财政部门或者金融监督管理机构按照相关法律法规规定进行处理。
两类引用要求核对
-/
def check_1e4949aef3e2_11 : Rule :=
  ⟨"对挪作他用的，应当依法追回资金，由财政部门或者金融监督管理机构", "按照相关法律法规规定", .laws, (some .regulations), "进行处理"⟩
theorem rule_1e4949aef3e2_11 (e : Evidence) :
    review check_1e4949aef3e2_11 e = .conforms ↔ aligned check_1e4949aef3e2_11 e :=
  aligned_iff check_1e4949aef3e2_11 e
example : tests check_1e4949aef3e2_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc00f75b40088
原文节选
第十五条（节选）　各级人民政府按照国家有关规定，将农村可再生能源技术推广纳入农业技术推广体系，建立健全技术服务网络，加强农村可再生能源科学研究、技术指导和培训、信息咨询、安全管理等公益性的服务。
单类引用要求核对
-/
def check_3c4cde2b26c8_15 : Rule :=
  ⟨"各级人民政府", "按照国家有关规定", .national, none, "将农村可再生能源技术推广纳入农业技术推广体系，建立健全技术服务网络，加强农村可再生能源科学研究、技术指导和培训、信息咨询、安全管理等公益性的服务"⟩
theorem rule_3c4cde2b26c8_15 (e : Evidence) :
    review check_3c4cde2b26c8_15 e = .conforms ↔ aligned check_3c4cde2b26c8_15 e :=
  aligned_iff check_3c4cde2b26c8_15 e
example : tests check_3c4cde2b26c8_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640f913ace
原文节选
第三十九条（节选）　劳动安全、卫生的监督检查，由应急管理、卫生健康、市场监督管理等部门按照有关法律、行政法规的规定执行。
两类引用要求核对
-/
def check_869b89dc5a13_39 : Rule :=
  ⟨"劳动安全、卫生的监督检查，由应急管理、卫生健康、市场监督管理等部门", "按照有关法律、行政法规的规定", .laws, (some .administrative), "执行"⟩
theorem rule_869b89dc5a13_39 (e : Evidence) :
    review check_869b89dc5a13_39 e = .conforms ↔ aligned check_869b89dc5a13_39 e :=
  aligned_iff check_869b89dc5a13_39 e
example : tests check_869b89dc5a13_39 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第二十六条（节选）　募捐人按照国家规定享受税收优惠。
单类引用要求核对
-/
def check_34028403cd11_26 : Rule :=
  ⟨"募捐人", "按照国家规定", .national, none, "享受税收优惠"⟩
theorem rule_34028403cd11_26 (e : Evidence) :
    review check_34028403cd11_26 e = .conforms ↔ aligned check_34028403cd11_26 e :=
  aligned_iff check_34028403cd11_26 e
example : tests check_34028403cd11_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第二十七条（节选）　县级以上人民政府及有关部门可以根据国家规定对有关募捐人的工作经费给予补贴，可以向募捐人购买公益服务或者委托募捐人开展公益服务。
单类引用要求核对
-/
def check_34028403cd11_27 : Rule :=
  ⟨"县级以上人民政府及有关部门可以", "根据国家规定", .national, none, "对有关募捐人的工作经费给予补贴，可以向募捐人购买公益服务或者委托募捐人开展公益服务"⟩
theorem rule_34028403cd11_27 (e : Evidence) :
    review check_34028403cd11_27 e = .conforms ↔ aligned check_34028403cd11_27 e :=
  aligned_iff check_34028403cd11_27 e
example : tests check_34028403cd11_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省城镇划拨土地使用权管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768909ba9008b0
原文节选
第十三条（节选）　企业因兼并、改制改组、与外商合资、合作进行技术改造等需要对划拨土地使用权进行处置，其缴纳土地使用权出让金或者土地收益的办法，按照国家有关规定执行。
单类引用要求核对
-/
def check_76d5e200440f_13 : Rule :=
  ⟨"企业因兼并、改制改组、与外商合资、合作进行技术改造等需要对划拨土地使用权进行处置，其缴纳土地使用权出让金或者土地收益的办法，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_76d5e200440f_13 (e : Evidence) :
    review check_76d5e200440f_13 e = .conforms ↔ aligned check_76d5e200440f_13 e :=
  aligned_iff check_76d5e200440f_13 e
example : tests check_76d5e200440f_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省城镇划拨土地使用权管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768909ba9008b0
原文节选
第十四条（节选）　国有企业破产，由原批准用地的机关依法收回其划拨土地使用权，由市、县人民政府依法以拍卖、招标或者协议的方式予以出让，所得划拨土地使用权出让金按照国家有关规定处理。
单类引用要求核对
-/
def check_76d5e200440f_14 : Rule :=
  ⟨"国有企业破产，由原批准用地的机关依法收回其划拨土地使用权，由市、县人民政府依法以拍卖、招标或者协议的方式予以出让，所得划拨土地使用权出让金", "按照国家有关规定", .national, none, "处理"⟩
theorem rule_76d5e200440f_14 (e : Evidence) :
    review check_76d5e200440f_14 e = .conforms ↔ aligned check_76d5e200440f_14 e :=
  aligned_iff check_76d5e200440f_14 e
example : tests check_76d5e200440f_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省城镇划拨土地使用权管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768909ba9008b0
原文节选
第十五条（节选）　出让金和土地收益的具体缴纳标准和办法，按照国家有关规定执行。
单类引用要求核对
-/
def check_76d5e200440f_15 : Rule :=
  ⟨"出让金和土地收益的具体缴纳标准和办法，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_76d5e200440f_15 (e : Evidence) :
    review check_76d5e200440f_15 e = .conforms ↔ aligned check_76d5e200440f_15 e :=
  aligned_iff check_76d5e200440f_15 e
example : tests check_76d5e200440f_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第三十二条（节选）　特殊教育教师和民族地区、边远贫困地区教师，按照国家规定享受补助津贴。
单类引用要求核对
-/
def check_86fa7b368847_32 : Rule :=
  ⟨"特殊教育教师和民族地区、边远贫困地区教师，", "按照国家规定", .national, none, "享受补助津贴"⟩
theorem rule_86fa7b368847_32 (e : Evidence) :
    review check_86fa7b368847_32 e = .conforms ↔ aligned check_86fa7b368847_32 e :=
  aligned_iff check_86fa7b368847_32 e
example : tests check_86fa7b368847_32 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文节选
第二十三条（节选）　农民专业合作社从事种植养殖和农产品初级加工环节的用电，按照国家和本省的有关规定享受涉农电价优惠。
两类引用要求核对
-/
def check_f303f6afd141_23 : Rule :=
  ⟨"农民专业合作社从事种植养殖和农产品初级加工环节的用电，", "按照国家和本省的有关规定", .national, (some .provincial), "享受涉农电价优惠"⟩
theorem rule_f303f6afd141_23 (e : Evidence) :
    review check_f303f6afd141_23 e = .conforms ↔ aligned check_f303f6afd141_23 e :=
  aligned_iff check_f303f6afd141_23 e
example : tests check_f303f6afd141_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文节选
第二十五条（节选）　农民专业合作社整车运输鲜活农产品的车辆，按照国家和本省的有关规定享受道路通行费优惠。
两类引用要求核对
-/
def check_f303f6afd141_25 : Rule :=
  ⟨"农民专业合作社整车运输鲜活农产品的车辆，", "按照国家和本省的有关规定", .national, (some .provincial), "享受道路通行费优惠"⟩
theorem rule_f303f6afd141_25 (e : Evidence) :
    review check_f303f6afd141_25 e = .conforms ↔ aligned check_f303f6afd141_25 e :=
  aligned_iff check_f303f6afd141_25 e
example : tests check_f303f6afd141_25 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第二十六条（节选）　台湾同胞投资者个人的子女和台湾同胞投资企业中的台湾同胞职工的子女可以依照国家有关规定进入本省的幼儿园、小学、中学和高等学校接受教育。
单类引用要求核对
-/
def check_48b801e6f720_26 : Rule :=
  ⟨"台湾同胞投资者个人的子女和台湾同胞投资企业中的台湾同胞职工的子女可以", "依照国家有关规定", .national, none, "进入本省的幼儿园、小学、中学和高等学校接受教育"⟩
theorem rule_48b801e6f720_26 (e : Evidence) :
    review check_48b801e6f720_26 e = .conforms ↔ aligned check_48b801e6f720_26 e :=
  aligned_iff check_48b801e6f720_26 e
example : tests check_48b801e6f720_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bfd06de2265
原文节选
第二十一条（节选）　少数民族语言文字的使用依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_113011d98c25_21 : Rule :=
  ⟨"少数民族语言文字的使用", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_113011d98c25_21 (e : Evidence) :
    review check_113011d98c25_21 e = .conforms ↔ aligned check_113011d98c25_21 e :=
  aligned_iff check_113011d98c25_21 e
example : tests check_113011d98c25_21 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第九条（节选）　失业人员、残疾人从事个体经营的，按照国家规定免除登记类、管理类和证照类等行政事业性收费；
单类引用要求核对
-/
def check_af64e3cfc67c_9 : Rule :=
  ⟨"失业人员、残疾人从事个体经营的，", "按照国家规定", .national, none, "免除登记类、管理类和证照类等行政事业性收费"⟩
theorem rule_af64e3cfc67c_9 (e : Evidence) :
    review check_af64e3cfc67c_9 e = .conforms ↔ aligned check_af64e3cfc67c_9 e :=
  aligned_iff check_af64e3cfc67c_9 e
example : tests check_af64e3cfc67c_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第十五条（节选）　企业招用失业人员、残疾人的，按照国家规定享受税收减免、社会保险补贴、岗位补贴、小额担保贷款扶持等优惠政策。
单类引用要求核对
-/
def check_af64e3cfc67c_15 : Rule :=
  ⟨"企业招用失业人员、残疾人的，", "按照国家规定", .national, none, "享受税收减免、社会保险补贴、岗位补贴、小额担保贷款扶持等优惠政策"⟩
theorem rule_af64e3cfc67c_15 (e : Evidence) :
    review check_af64e3cfc67c_15 e = .conforms ↔ aligned check_af64e3cfc67c_15 e :=
  aligned_iff check_af64e3cfc67c_15 e
example : tests check_af64e3cfc67c_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第二十六条（节选）　工资总额的计算按照国家有关规定执行。
单类引用要求核对
-/
def check_5b42be4ab311_26 : Rule :=
  ⟨"工资总额的计算", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_5b42be4ab311_26 (e : Evidence) :
    review check_5b42be4ab311_26 e = .conforms ↔ aligned check_5b42be4ab311_26 e :=
  aligned_iff check_5b42be4ab311_26 e
example : tests check_5b42be4ab311_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第五条（节选）　涉及国家安全、国家秘密、抢险救灾或者属于利用扶贫资金实行以工代赈、需要使用农民工等特殊情况，不适宜进行招标的项目，以及由村组能够自行建设、生产的小型涉农项目，按照国家有关规定不进行招标。
单类引用要求核对
-/
def check_4067b4996b07_5 : Rule :=
  ⟨"涉及国家安全、国家秘密、抢险救灾或者属于利用扶贫资金实行以工代赈、需要使用农民工等特殊情况，不适宜进行招标的项目，以及由村组能够自行建设、生产的小型涉农项目，", "按照国家有关规定", .national, none, "不进行招标"⟩
theorem rule_4067b4996b07_5 (e : Evidence) :
    review check_4067b4996b07_5 e = .conforms ↔ aligned check_4067b4996b07_5 e :=
  aligned_iff check_4067b4996b07_5 e
example : tests check_4067b4996b07_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e88522cc1
原文节选
第十一条（节选）　本办法第六条至第十条规定招标范围内的各类工程建设项目，必须进行招标的规模标准按照国家的规定执行。
单类引用要求核对
-/
def check_4067b4996b07_11 : Rule :=
  ⟨"本办法第六条至第十条规定招标范围内的各类工程建设项目，必须进行招标的规模标准", "按照国家的规定", .national, none, "执行"⟩
theorem rule_4067b4996b07_11 (e : Evidence) :
    review check_4067b4996b07_11 e = .conforms ↔ aligned check_4067b4996b07_11 e :=
  aligned_iff check_4067b4996b07_11 e
example : tests check_4067b4996b07_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e098ad00b7
原文节选
第十五条（节选）　对到少数民族地区和边远贫困地区从事教育教学的人员，应当按照国家有关规定提前定级、提高工资档次，发给少数民族地区和边远贫困地区补贴。
单类引用要求核对
-/
def check_971b2ff5f8e6_15 : Rule :=
  ⟨"对到少数民族地区和边远贫困地区从事教育教学的人员，应当", "按照国家有关规定", .national, none, "提前定级、提高工资档次，发给少数民族地区和边远贫困地区补贴"⟩
theorem rule_971b2ff5f8e6_15 (e : Evidence) :
    review check_971b2ff5f8e6_15 e = .conforms ↔ aligned check_971b2ff5f8e6_15 e :=
  aligned_iff check_971b2ff5f8e6_15 e
example : tests check_971b2ff5f8e6_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e098ad00b7
原文节选
第十七条（节选）　学校兴办校办产业和开展社会服务所获得的纯收入，可以按照国家有关规定提取一定比例用于改善教师待遇。
单类引用要求核对
-/
def check_971b2ff5f8e6_17 : Rule :=
  ⟨"学校兴办校办产业和开展社会服务所获得的纯收入，可以", "按照国家有关规定", .national, none, "提取一定比例用于改善教师待遇"⟩
theorem rule_971b2ff5f8e6_17 (e : Evidence) :
    review check_971b2ff5f8e6_17 e = .conforms ↔ aligned check_971b2ff5f8e6_17 e :=
  aligned_iff check_971b2ff5f8e6_17 e
example : tests check_971b2ff5f8e6_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e098ad00b7
原文节选
第十八条（节选）　教师住房建设中的市政基础建设配套费等费用的减免，按照国家有关规定执行。
单类引用要求核对
-/
def check_971b2ff5f8e6_18 : Rule :=
  ⟨"教师住房建设中的市政基础建设配套费等费用的减免，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_971b2ff5f8e6_18 (e : Evidence) :
    review check_971b2ff5f8e6_18 e = .conforms ↔ aligned check_971b2ff5f8e6_18 e :=
  aligned_iff check_971b2ff5f8e6_18 e
example : tests check_971b2ff5f8e6_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第十三条（节选）　民办学校出资人可以从办学结余中依法取得合理回报，具体实施办法由省人民政府按照国家规定制定。
单类引用要求核对
-/
def check_72f84cd5052d_13 : Rule :=
  ⟨"民办学校出资人可以从办学结余中依法取得合理回报，具体实施办法由省人民政府", "按照国家规定", .national, none, "制定"⟩
theorem rule_72f84cd5052d_13 (e : Evidence) :
    review check_72f84cd5052d_13 e = .conforms ↔ aligned check_72f84cd5052d_13 e :=
  aligned_iff check_72f84cd5052d_13 e
example : tests check_72f84cd5052d_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第十八条（节选）　县级人民政府委托民办学校承担义务教育任务的，按照国家和本省有关规定，其学生与同类公办学校学生同等享受减免和补贴费用的优惠。
两类引用要求核对
-/
def check_72f84cd5052d_18 : Rule :=
  ⟨"县级人民政府委托民办学校承担义务教育任务的，", "按照国家和本省有关规定", .national, (some .provincial), "其学生与同类公办学校学生同等享受减免和补贴费用的优惠"⟩
theorem rule_72f84cd5052d_18 (e : Evidence) :
    review check_72f84cd5052d_18 e = .conforms ↔ aligned check_72f84cd5052d_18 e :=
  aligned_iff check_72f84cd5052d_18 e
example : tests check_72f84cd5052d_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189fbe203782b4d
原文节选
第七条（节选）　红十字会依法兴办与其宗旨相符的公益事业，按照国家有关规定享受减税、免税的优惠。
单类引用要求核对
-/
def check_d16895b023b7_7 : Rule :=
  ⟨"红十字会依法兴办与其宗旨相符的公益事业，", "按照国家有关规定", .national, none, "享受减税、免税的优惠"⟩
theorem rule_d16895b023b7_7 (e : Evidence) :
    review check_d16895b023b7_7 e = .conforms ↔ aligned check_d16895b023b7_7 e :=
  aligned_iff check_d16895b023b7_7 e
example : tests check_d16895b023b7_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc866017bc02d337d0484
原文节选
第十一条（节选）　堤护岸的林木和水库周围由水利工程管理单位种植的林木依法进行抚育、更新采伐和用于防汛抢险采伐的，依照国家有关规定免缴育林基金。
单类引用要求核对
-/
def check_ec2268f15ef2_11 : Rule :=
  ⟨"堤护岸的林木和水库周围由水利工程管理单位种植的林木依法进行抚育、更新采伐和用于防汛抢险采伐的，", "依照国家有关规定", .national, none, "免缴育林基金"⟩
theorem rule_ec2268f15ef2_11 (e : Evidence) :
    review check_ec2268f15ef2_11 e = .conforms ↔ aligned check_ec2268f15ef2_11 e :=
  aligned_iff check_ec2268f15ef2_11 e
example : tests check_ec2268f15ef2_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287958d936a2
原文节选
第九条（节选）　可能诱发地震的水电站、水库和其他重大建设工程，按照国家规定设置地震监测台网，由建设单位投资和管理，并接受当地人民政府负责管理地震工作的部门或者机构的业务指导。
单类引用要求核对
-/
def check_119536dbe657_9 : Rule :=
  ⟨"可能诱发地震的水电站、水库和其他重大建设工程，", "按照国家规定", .national, none, "设置地震监测台网，由建设单位投资和管理，并接受当地人民政府负责管理地震工作的部门或者机构的业务指导"⟩
theorem rule_119536dbe657_9 (e : Evidence) :
    review check_119536dbe657_9 e = .conforms ↔ aligned check_119536dbe657_9 e :=
  aligned_iff check_119536dbe657_9 e
example : tests check_119536dbe657_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第十四条（节选）　经营场所未设置标志的，由市场监督管理等行政部门依照有关法律、法规的规定予以处罚。
两类引用要求核对
-/
def check_edab4d55ca21_14 : Rule :=
  ⟨"经营场所未设置标志的，由市场监督管理等行政部门", "依照有关法律、法规的规定", .laws, (some .regulations), "予以处罚"⟩
theorem rule_edab4d55ca21_14 (e : Evidence) :
    review check_edab4d55ca21_14 e = .conforms ↔ aligned check_edab4d55ca21_14 e :=
  aligned_iff check_edab4d55ca21_14 e
example : tests check_edab4d55ca21_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第二十八条（节选）　擅自在中小学校园周围二百米范围内开办互联网上网服务营业场所、营业性歌舞厅、营业性电子游戏场所以及其他未成年人不宜进入的场所的，依照有关法律、行政法规的规定予以处罚。
两类引用要求核对
-/
def check_edab4d55ca21_28 : Rule :=
  ⟨"擅自在中小学校园周围二百米范围内开办互联网上网服务营业场所、营业性歌舞厅、营业性电子游戏场所以及其他未成年人不宜进入的场所的，", "依照有关法律、行政法规的规定", .laws, (some .administrative), "予以处罚"⟩
theorem rule_edab4d55ca21_28 (e : Evidence) :
    review check_edab4d55ca21_28 e = .conforms ↔ aligned check_edab4d55ca21_28 e :=
  aligned_iff check_edab4d55ca21_28 e
example : tests check_edab4d55ca21_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67a7e1d43ce
原文节选
第二十四条（节选）　高等学校建设教学、科研设施，进口图书资料、教学科研设备，发展校办产业，按照国家和省的有关规定，享受优惠待遇。
两类引用要求核对
-/
def check_d743c0f69e36_24 : Rule :=
  ⟨"高等学校建设教学、科研设施，进口图书资料、教学科研设备，发展校办产业，", "按照国家和省的有关规定", .national, (some .provincial), "享受优惠待遇"⟩
theorem rule_d743c0f69e36_24 (e : Evidence) :
    review check_d743c0f69e36_24 e = .conforms ↔ aligned check_d743c0f69e36_24 e :=
  aligned_iff check_d743c0f69e36_24 e
example : tests check_d743c0f69e36_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890693bbc64491
原文节选
第十条（节选）　本省行政区域内的各级国家税务部门应当根据国家有关规定，向同级审计机关提供共享税的征管情况和有关说明材料。
单类引用要求核对
-/
def check_eea4adf1c38c_10 : Rule :=
  ⟨"本省行政区域内的各级国家税务部门应当", "根据国家有关规定", .national, none, "向同级审计机关提供共享税的征管情况和有关说明材料"⟩
theorem rule_eea4adf1c38c_10 (e : Evidence) :
    review check_eea4adf1c38c_10 e = .conforms ↔ aligned check_eea4adf1c38c_10 e :=
  aligned_iff check_eea4adf1c38c_10 e
example : tests check_eea4adf1c38c_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第十条（节选）　勘察设计单位资质分类、分级和审批管理按照国家相关规定执行。
单类引用要求核对
-/
def check_3a45e4edce13_10 : Rule :=
  ⟨"勘察设计单位资质分类、分级和审批管理", "按照国家相关规定", .national, none, "执行"⟩
theorem rule_3a45e4edce13_10 (e : Evidence) :
    review check_3a45e4edce13_10 e = .conforms ↔ aligned check_3a45e4edce13_10 e :=
  aligned_iff check_3a45e4edce13_10 e
example : tests check_3a45e4edce13_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第十一条（节选）　勘察设计单位合并、分立、改制和名称、地址、注册资本、法定代表人等发生变更的，按照国家相关规定办理有关手续。
单类引用要求核对
-/
def check_3a45e4edce13_11 : Rule :=
  ⟨"勘察设计单位合并、分立、改制和名称、地址、注册资本、法定代表人等发生变更的，", "按照国家相关规定", .national, none, "办理有关手续"⟩
theorem rule_3a45e4edce13_11 (e : Evidence) :
    review check_3a45e4edce13_11 e = .conforms ↔ aligned check_3a45e4edce13_11 e :=
  aligned_iff check_3a45e4edce13_11 e
example : tests check_3a45e4edce13_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第二十五条（节选）　国(境)外勘察设计单位来湘承包勘察设计业务，按照国家有关规定执行。
单类引用要求核对
-/
def check_3a45e4edce13_25 : Rule :=
  ⟨"国(境)外勘察设计单位来湘承包勘察设计业务，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_3a45e4edce13_25 (e : Evidence) :
    review check_3a45e4edce13_25 e = .conforms ↔ aligned check_3a45e4edce13_25 e :=
  aligned_iff check_3a45e4edce13_25 e
example : tests check_3a45e4edce13_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第四条（节选）　其他有关主管部门依照有关法律、法规的规定对本行业的建设工程监理活动进行监督。
两类引用要求核对
-/
def check_abcd02e455d4_4 : Rule :=
  ⟨"其他有关主管部门", "依照有关法律、法规的规定", .laws, (some .regulations), "对本行业的建设工程监理活动进行监督"⟩
theorem rule_abcd02e455d4_4 (e : Evidence) :
    review check_abcd02e455d4_4 e = .conforms ↔ aligned check_abcd02e455d4_4 e :=
  aligned_iff check_abcd02e455d4_4 e
example : tests check_abcd02e455d4_4 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第二十三条（节选）　外商投资建设和利用国外贷款、捐款建设的工程项目的监理，按照国家有关规定办理。
单类引用要求核对
-/
def check_abcd02e455d4_23 : Rule :=
  ⟨"外商投资建设和利用国外贷款、捐款建设的工程项目的监理，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_abcd02e455d4_23 (e : Evidence) :
    review check_abcd02e455d4_23 e = .conforms ↔ aligned check_abcd02e455d4_23 e :=
  aligned_iff check_abcd02e455d4_23 e
example : tests check_abcd02e455d4_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第二十八条（节选）　省人民政府发展和改革部门会同数据主管部门按照国家、省有关规定，建立本省公共数据资源价格形成机制。
两类引用要求核对
-/
def check_466adab482f1_28 : Rule :=
  ⟨"省人民政府发展和改革部门会同数据主管部门", "按照国家、省有关规定", .national, (some .provincial), "建立本省公共数据资源价格形成机制"⟩
theorem rule_466adab482f1_28 (e : Evidence) :
    review check_466adab482f1_28 e = .conforms ↔ aligned check_466adab482f1_28 e :=
  aligned_iff check_466adab482f1_28 e
example : tests check_466adab482f1_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第三十八条（节选）　按照国家规定推动落实国家数据安全审查制度。
单类引用要求核对
-/
def check_466adab482f1_38 : Rule :=
  ⟨"", "按照国家规定", .national, none, "推动落实国家数据安全审查制度"⟩
theorem rule_466adab482f1_38 (e : Evidence) :
    review check_466adab482f1_38 e = .conforms ↔ aligned check_466adab482f1_38 e :=
  aligned_iff check_466adab482f1_38 e
example : tests check_466adab482f1_38 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文节选
第十八条（节选）　食用林产品质量安全检测机构由省林业行政主管部门会同省卫生健康行政主管部门按照国家有关规定考核合格，非食用林产品质量安全检测机构由省林业行政主管部门按照国家有关规定考核合格后，方可承担检测工作。
单类引用要求核对
-/
def check_476285bee129_18 : Rule :=
  ⟨"食用林产品质量安全检测机构由省林业行政主管部门会同省卫生健康行政主管部门", "按照国家有关规定", .national, none, "考核合格，非食用林产品质量安全检测机构由省林业行政主管部门按照国家有关规定考核合格后，方可承担检测工作"⟩
theorem rule_476285bee129_18 (e : Evidence) :
    review check_476285bee129_18 e = .conforms ↔ aligned check_476285bee129_18 e :=
  aligned_iff check_476285bee129_18 e
example : tests check_476285bee129_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省民族自治地方科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884d9483cda
原文节选
第十四条（节选）　民族自治地方与科学技术进步有关的企业和符合条件的技术转让所得，按照国家规定享受相应的税收优惠。
单类引用要求核对
-/
def check_704c6151e89b_14 : Rule :=
  ⟨"民族自治地方与科学技术进步有关的企业和符合条件的技术转让所得，", "按照国家规定", .national, none, "享受相应的税收优惠"⟩
theorem rule_704c6151e89b_14 (e : Evidence) :
    review check_704c6151e89b_14 e = .conforms ↔ aligned check_704c6151e89b_14 e :=
  aligned_iff check_704c6151e89b_14 e
example : tests check_704c6151e89b_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5880d97309af
原文节选
第十六条（节选）　水利工程部分功能或者基本功能丧失，确需降低等级使用或者报废的，水利工程所有者或者管理者应当按照国家和省有关规定，组织安全鉴定和技术论证，由有管辖权的水行政主管部门审查批准。
两类引用要求核对
-/
def check_d4af416641b6_16 : Rule :=
  ⟨"水利工程部分功能或者基本功能丧失，确需降低等级使用或者报废的，水利工程所有者或者管理者应当", "按照国家和省有关规定", .national, (some .provincial), "组织安全鉴定和技术论证，由有管辖权的水行政主管部门审查批准"⟩
theorem rule_d4af416641b6_16 (e : Evidence) :
    review check_d4af416641b6_16 e = .conforms ↔ aligned check_d4af416641b6_16 e :=
  aligned_iff check_d4af416641b6_16 e
example : tests check_d4af416641b6_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省水文条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea93f5938ad
原文节选
第十条（节选）　新建、改建、扩建水库工程、蓄滞洪区工程、山洪灾害防治工程、引调水工程等水利工程应当按照国家规定配套水文设施建设，与主体工程同步规划、同步设计、同步施工、同步验收；
单类引用要求核对
-/
def check_989158f71ca5_10 : Rule :=
  ⟨"新建、改建、扩建水库工程、蓄滞洪区工程、山洪灾害防治工程、引调水工程等水利工程应当", "按照国家规定", .national, none, "配套水文设施建设，与主体工程同步规划、同步设计、同步施工、同步验收"⟩
theorem rule_989158f71ca5_10 (e : Evidence) :
    review check_989158f71ca5_10 e = .conforms ↔ aligned check_989158f71ca5_10 e :=
  aligned_iff check_989158f71ca5_10 e
example : tests check_989158f71ca5_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第四十三条（节选）　在正常使用条件下，屋面防水工程和有防水要求的卫生间、房间、外墙面的防渗漏最低保修期限为五年，其他部位的保修期限按照国家规定执行。
单类引用要求核对
-/
def check_9719d3949c56_43 : Rule :=
  ⟨"在正常使用条件下，屋面防水工程和有防水要求的卫生间、房间、外墙面的防渗漏最低保修期限为五年，其他部位的保修期限", "按照国家规定", .national, none, "执行"⟩
theorem rule_9719d3949c56_43 (e : Evidence) :
    review check_9719d3949c56_43 e = .conforms ↔ aligned check_9719d3949c56_43 e :=
  aligned_iff check_9719d3949c56_43 e
example : tests check_9719d3949c56_43 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第五十八条（节选）　提起诉讼的，按照法律规定办理。
单类引用要求核对
-/
def check_9719d3949c56_58 : Rule :=
  ⟨"提起诉讼的，", "按照法律规定", .laws, none, "办理"⟩
theorem rule_9719d3949c56_58 (e : Evidence) :
    review check_9719d3949c56_58 e = .conforms ↔ aligned check_9719d3949c56_58 e :=
  aligned_iff check_9719d3949c56_58 e
example : tests check_9719d3949c56_58 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文节选
第十五条（节选）　燃气企业、燃气销售网点生产操作人员，必须按照国家规定取得职业资格证书后，方可上岗作业。
单类引用要求核对
-/
def check_f34796336f02_15 : Rule :=
  ⟨"燃气企业、燃气销售网点生产操作人员，必须", "按照国家规定", .national, none, "取得职业资格证书后，方可上岗作业"⟩
theorem rule_f34796336f02_15 (e : Evidence) :
    review check_f34796336f02_15 e = .conforms ↔ aligned check_f34796336f02_15 e :=
  aligned_iff check_f34796336f02_15 e
example : tests check_f34796336f02_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67513b643aa
原文节选
第二十三条（节选）　在科普工作中取得显著成绩、作出突出贡献的单位和个人，由人民政府或者有关行政部门按照国家有关规定予以奖励。
单类引用要求核对
-/
def check_b78ca03ad620_23 : Rule :=
  ⟨"在科普工作中取得显著成绩、作出突出贡献的单位和个人，由人民政府或者有关行政部门", "按照国家有关规定", .national, none, "予以奖励"⟩
theorem rule_b78ca03ad620_23 (e : Evidence) :
    review check_b78ca03ad620_23 e = .conforms ↔ aligned check_b78ca03ad620_23 e :=
  aligned_iff check_b78ca03ad620_23 e
example : tests check_b78ca03ad620_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第三十一条（节选）　社会力量依法设立的科学技术研究开发机构按照国家和省有关规定，在承担科学技术计划项目、享受人才政策、获取创新资源等方面，享有与利用财政性资金设立的科学技术研究开发机构同等权利，公平参与竞争。
两类引用要求核对
-/
def check_93489db5f353_31 : Rule :=
  ⟨"社会力量依法设立的科学技术研究开发机构", "按照国家和省有关规定", .national, (some .provincial), "在承担科学技术计划项目、享受人才政策、获取创新资源等方面，享有与利用财政性资金设立的科学技术研究开发机构同等权利，公平参与竞争"⟩
theorem rule_93489db5f353_31 (e : Evidence) :
    review check_93489db5f353_31 e = .conforms ↔ aligned check_93489db5f353_31 e :=
  aligned_iff check_93489db5f353_31 e
example : tests check_93489db5f353_31 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省紫鹊界梯田梅山龙宫风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693a34cf4187b
原文节选
第十八条（节选）　补偿具体办法按照国家有关规定执行。
单类引用要求核对
-/
def check_702541819ee8_18 : Rule :=
  ⟨"补偿具体办法", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_702541819ee8_18 (e : Evidence) :
    review check_702541819ee8_18 e = .conforms ↔ aligned check_702541819ee8_18 e :=
  aligned_iff check_702541819ee8_18 e
example : tests check_702541819ee8_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第二十五条（节选）　依法设立的见义勇为奖励和保护基金，按照国家有关规定进行管理。
单类引用要求核对
-/
def check_8e02ce192b2c_25 : Rule :=
  ⟨"依法设立的见义勇为奖励和保护基金，", "按照国家有关规定", .national, none, "进行管理"⟩
theorem rule_8e02ce192b2c_25 (e : Evidence) :
    review check_8e02ce192b2c_25 e = .conforms ↔ aligned check_8e02ce192b2c_25 e :=
  aligned_iff check_8e02ce192b2c_25 e
example : tests check_8e02ce192b2c_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第十五条（节选）　邮政企业按照国家规定承担提供邮政普遍服务的义务，应当将邮政普遍服务业务与竞争性业务分业经营。
单类引用要求核对
-/
def check_02f218506635_15 : Rule :=
  ⟨"邮政企业", "按照国家规定", .national, none, "承担提供邮政普遍服务的义务，应当将邮政普遍服务业务与竞争性业务分业经营"⟩
theorem rule_02f218506635_15 (e : Evidence) :
    review check_02f218506635_15 e = .conforms ↔ aligned check_02f218506635_15 e :=
  aligned_iff check_02f218506635_15 e
example : tests check_02f218506635_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省野生动植物资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570a73737b33
原文节选
第二十四条（节选）　司法机关和行政机关缴获的野生动植物，应当交县级以上人民政府的林业行政主管部门按照国家规定处理。
单类引用要求核对
-/
def check_34c58cabc6c3_24 : Rule :=
  ⟨"司法机关和行政机关缴获的野生动植物，应当交县级以上人民政府的林业行政主管部门", "按照国家规定", .national, none, "处理"⟩
theorem rule_34c58cabc6c3_24 (e : Evidence) :
    review check_34c58cabc6c3_24 e = .conforms ↔ aligned check_34c58cabc6c3_24 e :=
  aligned_iff check_34c58cabc6c3_24 e
example : tests check_34c58cabc6c3_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文节选
第二十二条（节选）　设计开行时速一百二十公里以上列车的铁路线路按照国家规定实行全封闭管理；
单类引用要求核对
-/
def check_ae299a7a036a_22 : Rule :=
  ⟨"设计开行时速一百二十公里以上列车的铁路线路", "按照国家规定", .national, none, "实行全封闭管理"⟩
theorem rule_ae299a7a036a_22 (e : Evidence) :
    review check_ae299a7a036a_22 e = .conforms ↔ aligned check_ae299a7a036a_22 e :=
  aligned_iff check_ae299a7a036a_22 e
example : tests check_ae299a7a036a_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文节选
第二十四条（节选）　对于既有的铁路道口，铁路运输企业应当依照相关法律法规规定及实际需要，与道路经营管理单位协商，采取封闭或者立交改造等措施处理。
两类引用要求核对
-/
def check_ae299a7a036a_24 : Rule :=
  ⟨"对于既有的铁路道口，铁路运输企业应当", "依照相关法律法规规定", .laws, (some .regulations), "及实际需要，与道路经营管理单位协商，采取封闭或者立交改造等措施处理"⟩
theorem rule_ae299a7a036a_24 (e : Evidence) :
    review check_ae299a7a036a_24 e = .conforms ↔ aligned check_ae299a7a036a_24 e :=
  aligned_iff check_ae299a7a036a_24 e
example : tests check_ae299a7a036a_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省韶山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937fc41716c1
原文节选
第二十七条（节选）　韶山风景名胜区内革命纪念地和爱国主义教育基地景点按照国家有关规定实行免费开放。
单类引用要求核对
-/
def check_0810c7e216df_27 : Rule :=
  ⟨"韶山风景名胜区内革命纪念地和爱国主义教育基地景点", "按照国家有关规定", .national, none, "实行免费开放"⟩
theorem rule_0810c7e216df_27 (e : Evidence) :
    review check_0810c7e216df_27 e = .conforms ↔ aligned check_0810c7e216df_27 e :=
  aligned_iff check_0810c7e216df_27 e
example : tests check_0810c7e216df_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第八条（节选）　省人民政府交通运输主管部门会同发展和改革部门在高速公路投资、建设、养护、经营、服务等方面推行以信用为核心的监管机制，并按照国家和省规定实施守信激励和失信惩戒。
两类引用要求核对
-/
def check_d85874de50f2_8 : Rule :=
  ⟨"省人民政府交通运输主管部门会同发展和改革部门在高速公路投资、建设、养护、经营、服务等方面推行以信用为核心的监管机制，并", "按照国家和省规定", .national, (some .provincial), "实施守信激励和失信惩戒"⟩
theorem rule_d85874de50f2_8 (e : Evidence) :
    review check_d85874de50f2_8 e = .conforms ↔ aligned check_d85874de50f2_8 e :=
  aligned_iff check_d85874de50f2_8 e
example : tests check_d85874de50f2_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第十三条（节选）　高速公路初步设计、技术设计、施工图设计应当经交通运输主管部门按照国家和省规定审查批准后实施。
两类引用要求核对
-/
def check_d85874de50f2_13 : Rule :=
  ⟨"高速公路初步设计、技术设计、施工图设计应当经交通运输主管部门", "按照国家和省规定", .national, (some .provincial), "审查批准后实施"⟩
theorem rule_d85874de50f2_13 (e : Evidence) :
    review check_d85874de50f2_13 e = .conforms ↔ aligned check_d85874de50f2_13 e :=
  aligned_iff check_d85874de50f2_13 e
example : tests check_d85874de50f2_13 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
