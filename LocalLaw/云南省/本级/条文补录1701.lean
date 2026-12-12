import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文节选
第五条（节选）　省人民政府应当加强对三江并流遗产地保护、利用工作的领导和监督，
加强工作
-/
def check_66a9e790836c_5 : Rule := ⟨"省人民政府", .strengthen, "对三江并流遗产地保护、利用工作的领导和监督"⟩
theorem rule_66a9e790836c_5 (e : Evidence) :
    review check_66a9e790836c_5 e = .missing ↔ gap check_66a9e790836c_5 e :=
  gap_iff check_66a9e790836c_5 e
example : tests check_66a9e790836c_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第二十一条（节选）　国家机关、新闻媒体、社会团体应当加强对知识产权的宣传，
加强工作
-/
def check_8db0bf5a8a17_21 : Rule := ⟨"国家机关、新闻媒体、社会团体", .strengthen, "对知识产权的宣传"⟩
theorem rule_8db0bf5a8a17_21 (e : Evidence) :
    review check_8db0bf5a8a17_21 e = .missing ↔ gap check_8db0bf5a8a17_21 e :=
  gap_iff check_8db0bf5a8a17_21 e
example : tests check_8db0bf5a8a17_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939ac41baf7c6b
原文节选
第二十七条（节选）　各级人民政府应当加强农业技术人才队伍建设，
加强工作
-/
def check_c42008274b45_27 : Rule := ⟨"各级人民政府", .strengthen, "农业技术人才队伍建设"⟩
theorem rule_c42008274b45_27 (e : Evidence) :
    review check_c42008274b45_27 e = .missing ↔ gap check_c42008274b45_27 e :=
  gap_iff check_c42008274b45_27 e
example : tests check_c42008274b45_27 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939ac41baf7c6b
原文节选
第三十九条（节选）　各级人民政府应当加强乡镇人民政府社会管理和服务能力建设，
加强工作
-/
def check_c42008274b45_39 : Rule := ⟨"各级人民政府", .strengthen, "乡镇人民政府社会管理和服务能力建设"⟩
theorem rule_c42008274b45_39 (e : Evidence) :
    review check_c42008274b45_39 e = .missing ↔ gap check_c42008274b45_39 e :=
  gap_iff check_c42008274b45_39 e
example : tests check_c42008274b45_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838cb877848
原文节选
第十九条（节选）　省人大常委会应当组织省人大代表对省人大及其常委会通过的关于代表议案的决议、决定的施行情况进行监督检查。
组织活动
-/
def check_e9109e2158a0_19 : Rule := ⟨"省人大常委会", .organize, "省人大代表对省人大及其常委会通过的关于代表议案的决议、决定的施行情况进行监督检查"⟩
theorem rule_e9109e2158a0_19 (e : Evidence) :
    review check_e9109e2158a0_19 e = .missing ↔ gap check_e9109e2158a0_19 e :=
  gap_iff check_e9109e2158a0_19 e
example : tests check_e9109e2158a0_19 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《云南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ed7cb7e51
原文节选
第九条（节选）　省人大常委会应当加强对省人大代表提出的建议、批评和意见的办理。
加强工作
-/
def check_801d57c97d13_9 : Rule := ⟨"省人大常委会", .strengthen, "对省人大代表提出的建议、批评和意见的办理"⟩
theorem rule_801d57c97d13_9 (e : Evidence) :
    review check_801d57c97d13_9 e = .missing ↔ gap check_801d57c97d13_9 e :=
  gap_iff check_801d57c97d13_9 e
example : tests check_801d57c97d13_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284451d203c1
原文节选
第十二条（节选）　省人大常委会应当加强对重大事项决议、决定贯彻执行情况的监督检查。
加强工作
-/
def check_0669701bbd59_12 : Rule := ⟨"省人大常委会", .strengthen, "对重大事项决议、决定贯彻执行情况的监督检查"⟩
theorem rule_0669701bbd59_12 (e : Evidence) :
    review check_0669701bbd59_12 e = .missing ↔ gap check_0669701bbd59_12 e :=
  gap_iff check_0669701bbd59_12 e
example : tests check_0669701bbd59_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文节选
第二十三条（节选）　财政、审计部门应当加强对基本养老保险基金、财政专户资金的管理和审计监督。
加强工作
-/
def check_b22d08aeb300_23 : Rule := ⟨"财政、审计部门", .strengthen, "对基本养老保险基金、财政专户资金的管理和审计监督"⟩
theorem rule_b22d08aeb300_23 (e : Evidence) :
    review check_b22d08aeb300_23 e = .missing ↔ gap check_b22d08aeb300_23 e :=
  gap_iff check_b22d08aeb300_23 e
example : tests check_b22d08aeb300_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第二十六条（节选）　信息化主管部门应当组织专业培训，
组织活动
-/
def check_e153af2ce67c_26 : Rule := ⟨"信息化主管部门", .organize, "专业培训"⟩
theorem rule_e153af2ce67c_26 (e : Evidence) :
    review check_e153af2ce67c_26 e = .missing ↔ gap check_e153af2ce67c_26 e :=
  gap_iff check_e153af2ce67c_26 e
example : tests check_e153af2ce67c_26 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《云南省农药管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843525d02ca
原文节选
第十一条（节选）　省农业行政主管部门应当组织对已使用农药的药效、安全性进行综合评价。
组织活动
-/
def check_7d44156e580f_11 : Rule := ⟨"省农业行政主管部门", .organize, "对已使用农药的药效、安全性进行综合评价"⟩
theorem rule_7d44156e580f_11 (e : Evidence) :
    review check_7d44156e580f_11 e = .missing ↔ gap check_7d44156e580f_11 e :=
  gap_iff check_7d44156e580f_11 e
example : tests check_7d44156e580f_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第四条（节选）　省、设区的市和自治州人民政府应当加强对司法鉴定管理工作的领导和协调，
加强工作
-/
def check_1e78d0a27883_4 : Rule := ⟨"省、设区的市和自治州人民政府", .strengthen, "对司法鉴定管理工作的领导和协调"⟩
theorem rule_1e78d0a27883_4 (e : Evidence) :
    review check_1e78d0a27883_4 e = .missing ↔ gap check_1e78d0a27883_4 e :=
  gap_iff check_1e78d0a27883_4 e
example : tests check_1e78d0a27883_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文节选
第十六条（节选）　国家公园所在地的州（市）人民政府应当加强国家公园管理机构队伍建设，
加强工作
-/
def check_2a1f5f75a109_16 : Rule := ⟨"国家公园所在地的州（市）人民政府", .strengthen, "国家公园管理机构队伍建设"⟩
theorem rule_2a1f5f75a109_16 (e : Evidence) :
    review check_2a1f5f75a109_16 e = .missing ↔ gap check_2a1f5f75a109_16 e :=
  gap_iff check_2a1f5f75a109_16 e
example : tests check_2a1f5f75a109_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文节选
第二十五条（节选）　国家公园所在地的州（市）人民政府应当组织编制特许经营权出让方案，
组织活动
-/
def check_2a1f5f75a109_25 : Rule := ⟨"国家公园所在地的州（市）人民政府", .organize, "编制特许经营权出让方案"⟩
theorem rule_2a1f5f75a109_25 (e : Evidence) :
    review check_2a1f5f75a109_25 e = .missing ↔ gap check_2a1f5f75a109_25 e :=
  gap_iff check_2a1f5f75a109_25 e
example : tests check_2a1f5f75a109_25 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第五条（节选）　县级以上人民政府应当加强对土壤污染防治工作的领导，
加强工作
-/
def check_ab2f3d2a2ddd_5 : Rule := ⟨"县级以上人民政府", .strengthen, "对土壤污染防治工作的领导"⟩
theorem rule_ab2f3d2a2ddd_5 (e : Evidence) :
    review check_ab2f3d2a2ddd_5 e = .missing ↔ gap check_ab2f3d2a2ddd_5 e :=
  gap_iff check_ab2f3d2a2ddd_5 e
example : tests check_ab2f3d2a2ddd_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第二十一条（节选）　州（市）、县（市、区）住房城乡建设行政主管部门应当加强对商品房预售款的监管，
加强工作
-/
def check_0b2ce50a859b_21 : Rule := ⟨"州（市）、县（市、区）住房城乡建设行政主管部门", .strengthen, "对商品房预售款的监管"⟩
theorem rule_0b2ce50a859b_21 (e : Evidence) :
    review check_0b2ce50a859b_21 e = .missing ↔ gap check_0b2ce50a859b_21 e :=
  gap_iff check_0b2ce50a859b_21 e
example : tests check_0b2ce50a859b_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd1f261be4
原文节选
第十九条（节选）　城市人民政府应当加强对少数民族文化艺术资源的保护和开发，
加强工作
-/
def check_68a1d5296313_19 : Rule := ⟨"城市人民政府", .strengthen, "对少数民族文化艺术资源的保护和开发"⟩
theorem rule_68a1d5296313_19 (e : Evidence) :
    review check_68a1d5296313_19 e = .missing ↔ gap check_68a1d5296313_19 e :=
  gap_iff check_68a1d5296313_19 e
example : tests check_68a1d5296313_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第三十一条（节选）　生产经营单位应当加强对女职工、未成年工等的劳动保护，
加强工作
-/
def check_2f23ad7f1a9c_31 : Rule := ⟨"生产经营单位", .strengthen, "对女职工、未成年工等的劳动保护"⟩
theorem rule_2f23ad7f1a9c_31 (e : Evidence) :
    review check_2f23ad7f1a9c_31 e = .missing ↔ gap check_2f23ad7f1a9c_31 e :=
  gap_iff check_2f23ad7f1a9c_31 e
example : tests check_2f23ad7f1a9c_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第二十条（节选）　县级以上人事部门、劳动保障部门应当加强归侨、侨眷的职业技能培训，
加强工作
-/
def check_e50a3e8d0d6a_20 : Rule := ⟨"县级以上人事部门、劳动保障部门", .strengthen, "归侨、侨眷的职业技能培训"⟩
theorem rule_e50a3e8d0d6a_20 (e : Evidence) :
    review check_e50a3e8d0d6a_20 e = .missing ↔ gap check_e50a3e8d0d6a_20 e :=
  gap_iff check_e50a3e8d0d6a_20 e
example : tests check_e50a3e8d0d6a_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第十七条（节选）　上级农业、科技等行政部门应当加强民族自治地方的农业科技推广体系建设和农民的技术培训工作，
加强工作
-/
def check_f6470282491c_17 : Rule := ⟨"上级农业、科技等行政部门", .strengthen, "民族自治地方的农业科技推广体系建设和农民的技术培训工作"⟩
theorem rule_f6470282491c_17 (e : Evidence) :
    review check_f6470282491c_17 e = .missing ↔ gap check_f6470282491c_17 e :=
  gap_iff check_f6470282491c_17 e
example : tests check_f6470282491c_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第十七条（节选）　省人民政府应当组织教育、民政、卫生健康、妇女联合会等部门和单位统筹建设家庭教育信息化共享服务平台，
组织活动
-/
def check_d0a85bb772f3_17 : Rule := ⟨"省人民政府", .organize, "教育、民政、卫生健康、妇女联合会等部门和单位统筹建设家庭教育信息化共享服务平台"⟩
theorem rule_d0a85bb772f3_17 (e : Evidence) :
    review check_d0a85bb772f3_17 e = .missing ↔ gap check_d0a85bb772f3_17 e :=
  gap_iff check_d0a85bb772f3_17 e
example : tests check_d0a85bb772f3_17 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《云南省少数民族教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedc712eab
原文节选
第十条（节选）　省、州（市）人民政府应当加强民族高等学校的建设，
加强工作
-/
def check_e0f5dbee46f3_10 : Rule := ⟨"省、州（市）人民政府", .strengthen, "民族高等学校的建设"⟩
theorem rule_e0f5dbee46f3_10 (e : Evidence) :
    review check_e0f5dbee46f3_10 e = .missing ↔ gap check_e0f5dbee46f3_10 e :=
  gap_iff check_e0f5dbee46f3_10 e
example : tests check_e0f5dbee46f3_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第二十八条（节选）　无线电管理机构、发展改革、建设（规划）、环境保护等行政主管部门应当加强协调与配合，
加强工作
-/
def check_7de1530649c5_28 : Rule := ⟨"无线电管理机构、发展改革、建设（规划）、环境保护等行政主管部门", .strengthen, "协调与配合"⟩
theorem rule_7de1530649c5_28 (e : Evidence) :
    review check_7de1530649c5_28 e = .missing ↔ gap check_7de1530649c5_28 e :=
  gap_iff check_7de1530649c5_28 e
example : tests check_7de1530649c5_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第八条（节选）　昭通市、昭阳区人民政府应当加强对保护区保护管理工作的领导，
加强工作
-/
def check_073a43434952_8 : Rule := ⟨"昭通市、昭阳区人民政府", .strengthen, "对保护区保护管理工作的领导"⟩
theorem rule_073a43434952_8 (e : Evidence) :
    review check_073a43434952_8 e = .missing ↔ gap check_073a43434952_8 e :=
  gap_iff check_073a43434952_8 e
example : tests check_073a43434952_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第二十三条（节选）　市、区人民政府应当加强城市规划区内茶园的建设和保护。
加强工作
-/
def check_9374027db797_23 : Rule := ⟨"市、区人民政府", .strengthen, "城市规划区内茶园的建设和保护"⟩
theorem rule_9374027db797_23 (e : Evidence) :
    review check_9374027db797_23 e = .missing ↔ gap check_9374027db797_23 e :=
  gap_iff check_9374027db797_23 e
example : tests check_9374027db797_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第六条（节选）　各级人民政府应当加强档案工作，
加强工作
-/
def check_771023c484ae_6 : Rule := ⟨"各级人民政府", .strengthen, "档案工作"⟩
theorem rule_771023c484ae_6 (e : Evidence) :
    review check_771023c484ae_6 e = .missing ↔ gap check_771023c484ae_6 e :=
  gap_iff check_771023c484ae_6 e
example : tests check_771023c484ae_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第四十二条（节选）　省、州（市）、县（市、区）民族事务主管部门应当开展民族关系和团结稳定形势分析研判，
开展活动
-/
def check_2591f34581ed_42 : Rule := ⟨"省、州（市）、县（市、区）民族事务主管部门", .conduct, "民族关系和团结稳定形势分析研判"⟩
theorem rule_2591f34581ed_42 (e : Evidence) :
    review check_2591f34581ed_42 e = .missing ↔ gap check_2591f34581ed_42 e :=
  gap_iff check_2591f34581ed_42 e
example : tests check_2591f34581ed_42 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第十九条（节选）　气象主管机构应当加强对施放气球活动的管理，
加强工作
-/
def check_bbc689f75d0d_19 : Rule := ⟨"气象主管机构", .strengthen, "对施放气球活动的管理"⟩
theorem rule_bbc689f75d0d_19 (e : Evidence) :
    review check_bbc689f75d0d_19 e = .missing ↔ gap check_bbc689f75d0d_19 e :=
  gap_iff check_bbc689f75d0d_19 e
example : tests check_bbc689f75d0d_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019292f403f12c67
原文节选
第十五条（节选）　县级以上人民政府应当加强水文、水资源信息系统建设，
加强工作
-/
def check_233b9ca539c8_15 : Rule := ⟨"县级以上人民政府", .strengthen, "水文、水资源信息系统建设"⟩
theorem rule_233b9ca539c8_15 (e : Evidence) :
    review check_233b9ca539c8_15 e = .missing ↔ gap check_233b9ca539c8_15 e :=
  gap_iff check_233b9ca539c8_15 e
example : tests check_233b9ca539c8_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第八条（节选）　省、市、县和永宁镇（以下简称镇）人民政府及有关部门应当加强泸沽湖保护和绿色发展的宣传教育。
加强工作
-/
def check_73344a18beca_8 : Rule := ⟨"省、市、县和永宁镇（以下简称镇）人民政府及有关部门", .strengthen, "泸沽湖保护和绿色发展的宣传教育"⟩
theorem rule_73344a18beca_8 (e : Evidence) :
    review check_73344a18beca_8 e = .missing ↔ gap check_73344a18beca_8 e :=
  gap_iff check_73344a18beca_8 e
example : tests check_73344a18beca_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第三十七条（节选）　县级以上人民政府应当加强湿地保护的队伍建设，
加强工作
-/
def check_bef07a7c59a9_37 : Rule := ⟨"县级以上人民政府", .strengthen, "湿地保护的队伍建设"⟩
theorem rule_bef07a7c59a9_37 (e : Evidence) :
    review check_bef07a7c59a9_37 e = .missing ↔ gap check_bef07a7c59a9_37 e :=
  gap_iff check_bef07a7c59a9_37 e
example : tests check_bef07a7c59a9_37 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第四十六条（节选）　昆明市滇池管理部门应当加强滇池底泥污染监测评估和科学研究，
加强工作
-/
def check_d6c95ee6fdca_46 : Rule := ⟨"昆明市滇池管理部门", .strengthen, "滇池底泥污染监测评估和科学研究"⟩
theorem rule_d6c95ee6fdca_46 (e : Evidence) :
    review check_d6c95ee6fdca_46 e = .missing ↔ gap check_d6c95ee6fdca_46 e :=
  gap_iff check_d6c95ee6fdca_46 e
example : tests check_d6c95ee6fdca_46 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第二十七条（节选）　州（市）、县（市、区）人民政府应当组织燃气管理、交通运输、公安等有关部门建立瓶装燃气配送管理制度。
组织活动
-/
def check_945afbc0a546_27 : Rule := ⟨"州（市）、县（市、区）人民政府", .organize, "燃气管理、交通运输、公安等有关部门建立瓶装燃气配送管理制度"⟩
theorem rule_945afbc0a546_27 (e : Evidence) :
    review check_945afbc0a546_27 e = .missing ↔ gap check_945afbc0a546_27 e :=
  gap_iff check_945afbc0a546_27 e
example : tests check_945afbc0a546_27 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第二十九条（节选）　县级以上人民政府应当组织建设城镇生活垃圾分类收集、转运和集中处理设施，
组织活动
-/
def check_2acda9c27ecf_29 : Rule := ⟨"县级以上人民政府", .organize, "建设城镇生活垃圾分类收集、转运和集中处理设施"⟩
theorem rule_2acda9c27ecf_29 (e : Evidence) :
    review check_2acda9c27ecf_29 e = .missing ↔ gap check_2acda9c27ecf_29 e :=
  gap_iff check_2acda9c27ecf_29 e
example : tests check_2acda9c27ecf_29 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第四条（节选）　市、区人民政府应当加强对城市管理工作的领导，
加强工作
-/
def check_b9e686adc1df_4 : Rule := ⟨"市、区人民政府", .strengthen, "对城市管理工作的领导"⟩
theorem rule_b9e686adc1df_4 (e : Evidence) :
    review check_b9e686adc1df_4 e = .missing ↔ gap check_b9e686adc1df_4 e :=
  gap_iff check_b9e686adc1df_4 e
example : tests check_b9e686adc1df_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第二十二条（节选）　市、区人民政府及有关行政管理部门应当加强节约用水管理，
加强工作
-/
def check_b9e686adc1df_22 : Rule := ⟨"市、区人民政府及有关行政管理部门", .strengthen, "节约用水管理"⟩
theorem rule_b9e686adc1df_22 (e : Evidence) :
    review check_b9e686adc1df_22 e = .missing ↔ gap check_b9e686adc1df_22 e :=
  gap_iff check_b9e686adc1df_22 e
example : tests check_b9e686adc1df_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第十九条（节选）　调解、公证、仲裁、律师等行业协会应当加强行业自律，
加强工作
-/
def check_107e7062defb_19 : Rule := ⟨"调解、公证、仲裁、律师等行业协会", .strengthen, "行业自律"⟩
theorem rule_107e7062defb_19 (e : Evidence) :
    review check_107e7062defb_19 e = .missing ↔ gap check_107e7062defb_19 e :=
  gap_iff check_107e7062defb_19 e
example : tests check_107e7062defb_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第五十八条（节选）　市场信用服务机构、行业协会、商会和其他企业事业单位应当加强自身信用管理，
加强工作
-/
def check_646339c1cae0_58 : Rule := ⟨"市场信用服务机构、行业协会、商会和其他企业事业单位", .strengthen, "自身信用管理"⟩
theorem rule_646339c1cae0_58 (e : Evidence) :
    review check_646339c1cae0_58 e = .missing ↔ gap check_646339c1cae0_58 e :=
  gap_iff check_646339c1cae0_58 e
example : tests check_646339c1cae0_58 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第十一条（节选）　司法行政机关应当加强对全体公民的法制宣传教育工作；
加强工作
-/
def check_7782c8f83ee5_11 : Rule := ⟨"司法行政机关", .strengthen, "对全体公民的法制宣传教育工作"⟩
theorem rule_7782c8f83ee5_11 (e : Evidence) :
    review check_7782c8f83ee5_11 e = .missing ↔ gap check_7782c8f83ee5_11 e :=
  gap_iff check_7782c8f83ee5_11 e
example : tests check_7782c8f83ee5_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第十七条（节选）　各级人民政府的工商行政管理、税务、物价部门应当加强对工商企业和个体工商户的监督管理；
加强工作
-/
def check_7782c8f83ee5_17 : Rule := ⟨"各级人民政府的工商行政管理、税务、物价部门", .strengthen, "对工商企业和个体工商户的监督管理"⟩
theorem rule_7782c8f83ee5_17 (e : Evidence) :
    review check_7782c8f83ee5_17 e = .missing ↔ gap check_7782c8f83ee5_17 e :=
  gap_iff check_7782c8f83ee5_17 e
example : tests check_7782c8f83ee5_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第十一条（节选）　宣传、文化和旅游、精神文明建设、新闻出版、广播电视等部门应当组织有关单位制作、展示社会科学普及产品，
组织活动
-/
def check_60ebaf5d7016_11 : Rule := ⟨"宣传、文化和旅游、精神文明建设、新闻出版、广播电视等部门", .organize, "有关单位制作、展示社会科学普及产品"⟩
theorem rule_60ebaf5d7016_11 (e : Evidence) :
    review check_60ebaf5d7016_11 e = .missing ↔ gap check_60ebaf5d7016_11 e :=
  gap_iff check_60ebaf5d7016_11 e
example : tests check_60ebaf5d7016_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第十二条（节选）　民族宗教、卫生健康、人力资源社会保障、民政等部门应当组织开展民族团结、宗教事务、人口与健康、社会保障、基层政权建设等有关法律法规、政策和知识的宣传普及工作。
组织开展活动
-/
def check_60ebaf5d7016_12 : Rule := ⟨"民族宗教、卫生健康、人力资源社会保障、民政等部门", .organizeConduct, "民族团结、宗教事务、人口与健康、社会保障、基层政权建设等有关法律法规、政策和知识的宣传普及工作"⟩
theorem rule_60ebaf5d7016_12 (e : Evidence) :
    review check_60ebaf5d7016_12 e = .missing ↔ gap check_60ebaf5d7016_12 e :=
  gap_iff check_60ebaf5d7016_12 e
example : tests check_60ebaf5d7016_12 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第十三条（节选）　自然资源、生态环境、农业农村、水利、住房城乡建设、林业和草原等部门应当组织开展绿色发展、节约资源、生态文明建设、现代农业发展、乡村振兴战略、高原湖泊保护等有关法律法规、政策和知识的宣传普及工作。
组织开展活动
-/
def check_60ebaf5d7016_13 : Rule := ⟨"自然资源、生态环境、农业农村、水利、住房城乡建设、林业和草原等部门", .organizeConduct, "绿色发展、节约资源、生态文明建设、现代农业发展、乡村振兴战略、高原湖泊保护等有关法律法规、政策和知识的宣传普及工作"⟩
theorem rule_60ebaf5d7016_13 (e : Evidence) :
    review check_60ebaf5d7016_13 e = .missing ↔ gap check_60ebaf5d7016_13 e :=
  gap_iff check_60ebaf5d7016_13 e
example : tests check_60ebaf5d7016_13 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第十四条（节选）　发展改革、商务、公安等部门应当组织开展发展战略、经济体制改革、基础设施建设、开放创新、对外贸易、外商投资、边境管理等有关法律法规、政策和知识的宣传普及工作。
组织开展活动
-/
def check_60ebaf5d7016_14 : Rule := ⟨"发展改革、商务、公安等部门", .organizeConduct, "发展战略、经济体制改革、基础设施建设、开放创新、对外贸易、外商投资、边境管理等有关法律法规、政策和知识的宣传普及工作"⟩
theorem rule_60ebaf5d7016_14 (e : Evidence) :
    review check_60ebaf5d7016_14 e = .missing ↔ gap check_60ebaf5d7016_14 e :=
  gap_iff check_60ebaf5d7016_14 e
example : tests check_60ebaf5d7016_14 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第二十一条（节选）　图书、音像制品、网络出版和影视制作及其发行、放映机构应当加强社会科学普及作品的编辑、出版、制作和发行、放映。
加强工作
-/
def check_60ebaf5d7016_21 : Rule := ⟨"图书、音像制品、网络出版和影视制作及其发行、放映机构", .strengthen, "社会科学普及作品的编辑、出版、制作和发行、放映"⟩
theorem rule_60ebaf5d7016_21 (e : Evidence) :
    review check_60ebaf5d7016_21 e = .missing ↔ gap check_60ebaf5d7016_21 e :=
  gap_iff check_60ebaf5d7016_21 e
example : tests check_60ebaf5d7016_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da04e218eb
原文节选
第十九条（节选）　县级以上人民政府科学技术行政部门、科学技术协会应当加强科普创作队伍建设，
加强工作
-/
def check_38bcbcf0f3e8_19 : Rule := ⟨"县级以上人民政府科学技术行政部门、科学技术协会", .strengthen, "科普创作队伍建设"⟩
theorem rule_38bcbcf0f3e8_19 (e : Evidence) :
    review check_38bcbcf0f3e8_19 e = .missing ↔ gap check_38bcbcf0f3e8_19 e :=
  gap_iff check_38bcbcf0f3e8_19 e
example : tests check_38bcbcf0f3e8_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第十一条（节选）　县级以上人民政府及有关部门应当加强对资源环境、防灾减灾、人口健康、公共安全、文化旅游和城乡发展等领域科学技术的研究开发工作；
加强工作
-/
def check_44be6c3b5df0_11 : Rule := ⟨"县级以上人民政府及有关部门", .strengthen, "对资源环境、防灾减灾、人口健康、公共安全、文化旅游和城乡发展等领域科学技术的研究开发工作"⟩
theorem rule_44be6c3b5df0_11 (e : Evidence) :
    review check_44be6c3b5df0_11 e = .missing ↔ gap check_44be6c3b5df0_11 e :=
  gap_iff check_44be6c3b5df0_11 e
example : tests check_44be6c3b5df0_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第五十九条（节选）　丽江市、永胜县人民政府应当加强科技支撑，
加强工作
-/
def check_aa0082819e1f_59 : Rule := ⟨"丽江市、永胜县人民政府", .strengthen, "科技支撑"⟩
theorem rule_aa0082819e1f_59 (e : Evidence) :
    review check_aa0082819e1f_59 e = .missing ↔ gap check_aa0082819e1f_59 e :=
  gap_iff check_aa0082819e1f_59 e
example : tests check_aa0082819e1f_59 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第四十四条（节选）　县级以上人民政府应当加强养老服务设施的建设与管理，
加强工作
-/
def check_7f478852bd49_44 : Rule := ⟨"县级以上人民政府", .strengthen, "养老服务设施的建设与管理"⟩
theorem rule_7f478852bd49_44 (e : Evidence) :
    review check_7f478852bd49_44 e = .missing ↔ gap check_7f478852bd49_44 e :=
  gap_iff check_7f478852bd49_44 e
example : tests check_7f478852bd49_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第三十八条（节选）　县级以上卫生健康行政部门应当加强对医疗机构药品不良反应监测工作的管理。
加强工作
-/
def check_517a249f2352_38 : Rule := ⟨"县级以上卫生健康行政部门", .strengthen, "对医疗机构药品不良反应监测工作的管理"⟩
theorem rule_517a249f2352_38 (e : Evidence) :
    review check_517a249f2352_38 e = .missing ↔ gap check_517a249f2352_38 e :=
  gap_iff check_517a249f2352_38 e
example : tests check_517a249f2352_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第二十五条（节选）　口岸、边境通道各查验机关应当加强信息互通、监管互认、执法互助，
加强工作
-/
def check_7c834a18e29e_25 : Rule := ⟨"口岸、边境通道各查验机关", .strengthen, "信息互通、监管互认、执法互助"⟩
theorem rule_7c834a18e29e_25 (e : Evidence) :
    review check_7c834a18e29e_25 e = .missing ↔ gap check_7c834a18e29e_25 e :=
  gap_iff check_7c834a18e29e_25 e
example : tests check_7c834a18e29e_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第八条（节选）　省、州（市）邮政管理机构应当组织编制邮政普遍服务和特殊服务专项规划，
组织活动
-/
def check_5332dcce0624_8 : Rule := ⟨"省、州（市）邮政管理机构", .organize, "编制邮政普遍服务和特殊服务专项规划"⟩
theorem rule_5332dcce0624_8 (e : Evidence) :
    review check_5332dcce0624_8 e = .missing ↔ gap check_5332dcce0624_8 e :=
  gap_iff check_5332dcce0624_8 e
example : tests check_5332dcce0624_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第二十四条（节选）　入湖河道所在地各级人民政府及有关部门应当加强入湖河道管控范围内的垃圾清理整治，
加强工作
-/
def check_4579c6346962_24 : Rule := ⟨"入湖河道所在地各级人民政府及有关部门", .strengthen, "入湖河道管控范围内的垃圾清理整治"⟩
theorem rule_4579c6346962_24 (e : Evidence) :
    review check_4579c6346962_24 e = .missing ↔ gap check_4579c6346962_24 e :=
  gap_iff check_4579c6346962_24 e
example : tests check_4579c6346962_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省重点高原湖泊入湖河道保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13810ff7f0a55
原文节选
第二十五条（节选）　入湖河道所在地州（市）人民政府应当组织开展入湖河道排污口排查溯源工作，
组织开展活动
-/
def check_4579c6346962_25 : Rule := ⟨"入湖河道所在地州（市）人民政府", .organizeConduct, "入湖河道排污口排查溯源工作"⟩
theorem rule_4579c6346962_25 (e : Evidence) :
    review check_4579c6346962_25 e = .missing ↔ gap check_4579c6346962_25 e :=
  gap_iff check_4579c6346962_25 e
example : tests check_4579c6346962_25 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第八条（节选）　铁路沿线各级人民政府和县级以上人民政府有关部门、铁路运输企业应当加强铁路安全的宣传教育，
加强工作
-/
def check_89d26a5e34bd_8 : Rule := ⟨"铁路沿线各级人民政府和县级以上人民政府有关部门、铁路运输企业", .strengthen, "铁路安全的宣传教育"⟩
theorem rule_89d26a5e34bd_8 (e : Evidence) :
    review check_89d26a5e34bd_8 e = .missing ↔ gap check_89d26a5e34bd_8 e :=
  gap_iff check_89d26a5e34bd_8 e
example : tests check_89d26a5e34bd_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第五十一条（节选）　管理机构应当加强流域内生态环境保护和湿地生态系统建设，
加强工作
-/
def check_a6c1c93fcfac_51 : Rule := ⟨"管理机构", .strengthen, "流域内生态环境保护和湿地生态系统建设"⟩
theorem rule_a6c1c93fcfac_51 (e : Evidence) :
    review check_a6c1c93fcfac_51 e = .missing ↔ gap check_a6c1c93fcfac_51 e :=
  gap_iff check_a6c1c93fcfac_51 e
example : tests check_a6c1c93fcfac_51 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文节选
第二十一条（节选）　食品、餐饮、烹饪等行业协会应当加强行业自律，
加强工作
-/
def check_70c04c95a4c5_21 : Rule := ⟨"食品、餐饮、烹饪等行业协会", .strengthen, "行业自律"⟩
theorem rule_70c04c95a4c5_21 (e : Evidence) :
    review check_70c04c95a4c5_21 e = .missing ↔ gap check_70c04c95a4c5_21 e :=
  gap_iff check_70c04c95a4c5_21 e
example : tests check_70c04c95a4c5_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第四条（节选）　县级以上人民代表大会及其常务委员会应当加强预算审查监督机构及其队伍建设。
加强工作
-/
def check_e7cdf2e70fbc_4 : Rule := ⟨"县级以上人民代表大会及其常务委员会", .strengthen, "预算审查监督机构及其队伍建设"⟩
theorem rule_e7cdf2e70fbc_4 (e : Evidence) :
    review check_e7cdf2e70fbc_4 e = .missing ↔ gap check_e7cdf2e70fbc_4 e :=
  gap_iff check_e7cdf2e70fbc_4 e
example : tests check_e7cdf2e70fbc_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第八条（节选）　人大常委会应当加强对财政政策的审查监督。
加强工作
-/
def check_e7cdf2e70fbc_8 : Rule := ⟨"人大常委会", .strengthen, "对财政政策的审查监督"⟩
theorem rule_e7cdf2e70fbc_8 (e : Evidence) :
    review check_e7cdf2e70fbc_8 e = .missing ↔ gap check_e7cdf2e70fbc_8 e :=
  gap_iff check_e7cdf2e70fbc_8 e
example : tests check_e7cdf2e70fbc_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
