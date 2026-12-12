import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文节选
第六条（节选）　按照国家的有关规定，报告或者备案保护、利用中的重大事项；
单类引用要求核对
-/
def check_66a9e790836c_6 : Rule :=
  ⟨"", "按照国家的有关规定", .national, none, "报告或者备案保护、利用中的重大事项"⟩
theorem rule_66a9e790836c_6 (e : Evidence) :
    review check_66a9e790836c_6 e = .conforms ↔ aligned check_66a9e790836c_6 e :=
  aligned_iff check_66a9e790836c_6 e
example : tests check_66a9e790836c_6 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第二十条（节选）　申办个体工商户、私营企业的许可条件和收费项目，由省人民政府根据有关法律、法规规定，以规章的形式予以重新公布。
两类引用要求核对
-/
def check_0ba4a75d5e8c_20 : Rule :=
  ⟨"申办个体工商户、私营企业的许可条件和收费项目，由省人民政府", "根据有关法律、法规规定", .laws, (some .regulations), "以规章的形式予以重新公布"⟩
theorem rule_0ba4a75d5e8c_20 (e : Evidence) :
    review check_0ba4a75d5e8c_20 e = .conforms ↔ aligned check_0ba4a75d5e8c_20 e :=
  aligned_iff check_0ba4a75d5e8c_20 e
example : tests check_0ba4a75d5e8c_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文节选
第二十二条（节选）　对拒绝监督抽查的企业，其拒查产品视为不合格产品，由技术监督管理部门按照有关法律、法规的规定进行处理。
两类引用要求核对
-/
def check_a038fca6cae9_22 : Rule :=
  ⟨"对拒绝监督抽查的企业，其拒查产品视为不合格产品，由技术监督管理部门", "按照有关法律、法规的规定", .laws, (some .regulations), "进行处理"⟩
theorem rule_a038fca6cae9_22 (e : Evidence) :
    review check_a038fca6cae9_22 e = .conforms ↔ aligned check_a038fca6cae9_22 e :=
  aligned_iff check_a038fca6cae9_22 e
example : tests check_a038fca6cae9_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省人才市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b13b78ad3bae
原文节选
第十六条（节选）　用人单位与受聘者应当按照国家有关规定订立合同，明确双方的权利和义务。
单类引用要求核对
-/
def check_0f5246af47fb_16 : Rule :=
  ⟨"用人单位与受聘者应当", "按照国家有关规定", .national, none, "订立合同，明确双方的权利和义务"⟩
theorem rule_0f5246af47fb_16 (e : Evidence) :
    review check_0f5246af47fb_16 e = .conforms ↔ aligned check_0f5246af47fb_16 e :=
  aligned_iff check_0f5246af47fb_16 e
example : tests check_0f5246af47fb_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第二十六条（节选）　撤职案、罢免案的程序，按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_45e8c844b237_26 : Rule :=
  ⟨"撤职案、罢免案的程序，", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_45e8c844b237_26 (e : Evidence) :
    review check_45e8c844b237_26 e = .conforms ↔ aligned check_45e8c844b237_26 e :=
  aligned_iff check_45e8c844b237_26 e
example : tests check_45e8c844b237_26 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第二十八条（节选）　省人大常委会对预算的审查监督工作，依照有关法律、法规规定执行。
两类引用要求核对
-/
def check_45e8c844b237_28 : Rule :=
  ⟨"省人大常委会对预算的审查监督工作，", "依照有关法律、法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_45e8c844b237_28 (e : Evidence) :
    review check_45e8c844b237_28 e = .conforms ↔ aligned check_45e8c844b237_28 e :=
  aligned_iff check_45e8c844b237_28 e
example : tests check_45e8c844b237_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第二十二条（节选）　列入常务委员会会议议程的法规案的审议、审查，依照有关法律、法规的规定办理。
两类引用要求核对
-/
def check_3160e2171dd0_22 : Rule :=
  ⟨"列入常务委员会会议议程的法规案的审议、审查，", "依照有关法律、法规的规定", .laws, (some .regulations), "办理"⟩
theorem rule_3160e2171dd0_22 (e : Evidence) :
    review check_3160e2171dd0_22 e = .conforms ↔ aligned check_3160e2171dd0_22 e :=
  aligned_iff check_3160e2171dd0_22 e
example : tests check_3160e2171dd0_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第二十七条（节选）　用户应当对其用电设施的安全负责，加强用电管理，按照国家规定定期对用电设施进行检查、检修和试验，及时消除对电网安全和电能质量的不良影响，做到合理用电、安全用电。
单类引用要求核对
-/
def check_84dfb87b5f1a_27 : Rule :=
  ⟨"用户应当对其用电设施的安全负责，加强用电管理，", "按照国家规定", .national, none, "定期对用电设施进行检查、检修和试验，及时消除对电网安全和电能质量的不良影响，做到合理用电、安全用电"⟩
theorem rule_84dfb87b5f1a_27 (e : Evidence) :
    review check_84dfb87b5f1a_27 e = .conforms ↔ aligned check_84dfb87b5f1a_27 e :=
  aligned_iff check_84dfb87b5f1a_27 e
example : tests check_84dfb87b5f1a_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第四十条（节选）　因触电引起的人身损害赔偿项目、标准及计算方法，依照国家有关规定执行。
单类引用要求核对
-/
def check_84dfb87b5f1a_40 : Rule :=
  ⟨"因触电引起的人身损害赔偿项目、标准及计算方法，", "依照国家有关规定", .national, none, "执行"⟩
theorem rule_84dfb87b5f1a_40 (e : Evidence) :
    review check_84dfb87b5f1a_40 e = .conforms ↔ aligned check_84dfb87b5f1a_40 e :=
  aligned_iff check_84dfb87b5f1a_40 e
example : tests check_84dfb87b5f1a_40 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第三十三条（节选）　科技成果完成单位、个人与科技成果转化相关的技术开发、技术转让、技术咨询、技术服务所得，按照国家有关规定享受税收优惠政策。
单类引用要求核对
-/
def check_063ba18f75c9_33 : Rule :=
  ⟨"科技成果完成单位、个人与科技成果转化相关的技术开发、技术转让、技术咨询、技术服务所得，", "按照国家有关规定", .national, none, "享受税收优惠政策"⟩
theorem rule_063ba18f75c9_33 (e : Evidence) :
    review check_063ba18f75c9_33 e = .conforms ↔ aligned check_063ba18f75c9_33 e :=
  aligned_iff check_063ba18f75c9_33 e
example : tests check_063ba18f75c9_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第十五条（节选）　根据国家有关规定，推动公共图书馆、文化馆、博物馆、美术馆、科技馆等公共文化设施管理单位，建立完善以理事会为主要形式的法人治理结构。
单类引用要求核对
-/
def check_e2cb45fe740c_15 : Rule :=
  ⟨"", "根据国家有关规定", .national, none, "推动公共图书馆、文化馆、博物馆、美术馆、科技馆等公共文化设施管理单位，建立完善以理事会为主要形式的法人治理结构"⟩
theorem rule_e2cb45fe740c_15 (e : Evidence) :
    review check_e2cb45fe740c_15 e = .conforms ↔ aligned check_e2cb45fe740c_15 e :=
  aligned_iff check_e2cb45fe740c_15 e
example : tests check_e2cb45fe740c_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文节选
第二十四条（节选）　公路调整为城市道路的，应当由当地州（市）、县（市、区）人民政府提出调整意见，按照国家和省的有关规定办理，由州（市）、县（市、区）人民政府指定的部门履行管理和养护职责。
两类引用要求核对
-/
def check_cf49fd4f3a54_24 : Rule :=
  ⟨"公路调整为城市道路的，应当由当地州（市）、县（市、区）人民政府提出调整意见，", "按照国家和省的有关规定", .national, (some .provincial), "办理，由州（市）、县（市、区）人民政府指定的部门履行管理和养护职责"⟩
theorem rule_cf49fd4f3a54_24 (e : Evidence) :
    review check_cf49fd4f3a54_24 e = .conforms ↔ aligned check_cf49fd4f3a54_24 e :=
  aligned_iff check_cf49fd4f3a54_24 e
example : tests check_cf49fd4f3a54_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第二十三条（节选）　种子生产经营许可管理按照国家有关规定执行。
单类引用要求核对
-/
def check_013ccef456ad_23 : Rule :=
  ⟨"种子生产经营许可管理", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_013ccef456ad_23 (e : Evidence) :
    review check_013ccef456ad_23 e = .conforms ↔ aligned check_013ccef456ad_23 e :=
  aligned_iff check_013ccef456ad_23 e
example : tests check_013ccef456ad_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第二条（节选）　音像制品的发行管理依照国家有关规定执行。
单类引用要求核对
-/
def check_2599469c35d0_2 : Rule :=
  ⟨"音像制品的发行管理", "依照国家有关规定", .national, none, "执行"⟩
theorem rule_2599469c35d0_2 (e : Evidence) :
    review check_2599469c35d0_2 e = .conforms ↔ aligned check_2599469c35d0_2 e :=
  aligned_iff check_2599469c35d0_2 e
example : tests check_2599469c35d0_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第十九条（节选）　图书出版单位从事配合本版图书出版音像制品的，由省新闻出版部门按照国家有关规定办理审批手续。
单类引用要求核对
-/
def check_2599469c35d0_19 : Rule :=
  ⟨"图书出版单位从事配合本版图书出版音像制品的，由省新闻出版部门", "按照国家有关规定", .national, none, "办理审批手续"⟩
theorem rule_2599469c35d0_19 (e : Evidence) :
    review check_2599469c35d0_19 e = .conforms ↔ aligned check_2599469c35d0_19 e :=
  aligned_iff check_2599469c35d0_19 e
example : tests check_2599469c35d0_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第十二条（节选）　国家级的历史文化名城、名镇、名村按照国家有关规定申报。
单类引用要求核对
-/
def check_de6d0d43c97f_12 : Rule :=
  ⟨"国家级的历史文化名城、名镇、名村", "按照国家有关规定", .national, none, "申报"⟩
theorem rule_de6d0d43c97f_12 (e : Evidence) :
    review check_de6d0d43c97f_12 e = .conforms ↔ aligned check_de6d0d43c97f_12 e :=
  aligned_iff check_de6d0d43c97f_12 e
example : tests check_de6d0d43c97f_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第三十六条（节选）　司法鉴定收费按照国家及本省有关规定执行。
两类引用要求核对
-/
def check_1e78d0a27883_36 : Rule :=
  ⟨"司法鉴定收费", "按照国家及本省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_1e78d0a27883_36 (e : Evidence) :
    review check_1e78d0a27883_36 e = .conforms ↔ aligned check_1e78d0a27883_36 e :=
  aligned_iff check_1e78d0a27883_36 e
example : tests check_1e78d0a27883_36 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9091804a13f7
原文节选
第十二条（节选）　其他志书和地方年鉴的出版，按照国家和本省的有关规定执行。
两类引用要求核对
-/
def check_d100e2576239_12 : Rule :=
  ⟨"其他志书和地方年鉴的出版，", "按照国家和本省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_d100e2576239_12 (e : Evidence) :
    review check_d100e2576239_12 e = .conforms ↔ aligned check_d100e2576239_12 e :=
  aligned_iff check_d100e2576239_12 e
example : tests check_d100e2576239_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9091804a13f7
原文节选
第二十三条（节选）　方志馆专业技术人员和其他参与地方志资料提供、编纂、审稿、编辑的人员按照国家和本省有关规定领取报酬及资料费，从既有经费中统筹安排。
两类引用要求核对
-/
def check_d100e2576239_23 : Rule :=
  ⟨"方志馆专业技术人员和其他参与地方志资料提供、编纂、审稿、编辑的人员", "按照国家和本省有关规定", .national, (some .provincial), "领取报酬及资料费，从既有经费中统筹安排"⟩
theorem rule_d100e2576239_23 (e : Evidence) :
    review check_d100e2576239_23 e = .conforms ↔ aligned check_d100e2576239_23 e :=
  aligned_iff check_d100e2576239_23 e
example : tests check_d100e2576239_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第四十七条（节选）　外来投资企业采取虚假投资或者其他违法手段骗取外来投资待遇的，由有关部门取消其待遇，追缴非法所得，并依照有关法律、法规的规定予以处罚。
两类引用要求核对
-/
def check_29ddc9b31494_47 : Rule :=
  ⟨"外来投资企业采取虚假投资或者其他违法手段骗取外来投资待遇的，由有关部门取消其待遇，追缴非法所得，并", "依照有关法律、法规的规定", .laws, (some .regulations), "予以处罚"⟩
theorem rule_29ddc9b31494_47 (e : Evidence) :
    review check_29ddc9b31494_47 e = .conforms ↔ aligned check_29ddc9b31494_47 e :=
  aligned_iff check_29ddc9b31494_47 e
example : tests check_29ddc9b31494_47 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第十一条（节选）　县级以上人民政府对在宗教工作中做出显著成绩的组织和个人，按照国家规定给予表彰。
单类引用要求核对
-/
def check_e4e4c62831a2_11 : Rule :=
  ⟨"县级以上人民政府对在宗教工作中做出显著成绩的组织和个人，", "按照国家规定", .national, none, "给予表彰"⟩
theorem rule_e4e4c62831a2_11 (e : Evidence) :
    review check_e4e4c62831a2_11 e = .conforms ↔ aligned check_e4e4c62831a2_11 e :=
  aligned_iff check_e4e4c62831a2_11 e
example : tests check_e4e4c62831a2_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第二十九条（节选）　本省宗教教职人员到省外担任宗教活动场所主要教职的，按照国家有关规定执行。
单类引用要求核对
-/
def check_e4e4c62831a2_29 : Rule :=
  ⟨"本省宗教教职人员到省外担任宗教活动场所主要教职的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_e4e4c62831a2_29 (e : Evidence) :
    review check_e4e4c62831a2_29 e = .conforms ↔ aligned check_e4e4c62831a2_29 e :=
  aligned_iff check_e4e4c62831a2_29 e
example : tests check_e4e4c62831a2_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第三十三条（节选）　根据法律法规的有关规定，组织活动的有关单位应当给予往返的旅费和必要的物质上的便利或者补贴。
两类引用要求核对
-/
def check_45c62a798ac7_33 : Rule :=
  ⟨"", "根据法律法规的有关规定", .laws, (some .regulations), "组织活动的有关单位应当给予往返的旅费和必要的物质上的便利或者补贴"⟩
theorem rule_45c62a798ac7_33 (e : Evidence) :
    review check_45c62a798ac7_33 e = .conforms ↔ aligned check_45c62a798ac7_33 e :=
  aligned_iff check_45c62a798ac7_33 e
example : tests check_45c62a798ac7_33 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第二十八条（节选）　盗掘和毁坏华侨、归侨祖墓的，依照国家有关规定惩处。
单类引用要求核对
-/
def check_e50a3e8d0d6a_28 : Rule :=
  ⟨"盗掘和毁坏华侨、归侨祖墓的，", "依照国家有关规定", .national, none, "惩处"⟩
theorem rule_e50a3e8d0d6a_28 (e : Evidence) :
    review check_e50a3e8d0d6a_28 e = .conforms ↔ aligned check_e50a3e8d0d6a_28 e :=
  aligned_iff check_e50a3e8d0d6a_28 e
example : tests check_e50a3e8d0d6a_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8cf7c281c
原文节选
第四十二条（节选）　民族自治地方辖区内的企业、事业单位录用、聘用人员时，依照国家和省的规定优先招收当地少数民族人员。
两类引用要求核对
-/
def check_f6470282491c_42 : Rule :=
  ⟨"民族自治地方辖区内的企业、事业单位录用、聘用人员时，", "依照国家和省的规定", .national, (some .provincial), "优先招收当地少数民族人员"⟩
theorem rule_f6470282491c_42 (e : Evidence) :
    review check_f6470282491c_42 e = .conforms ↔ aligned check_f6470282491c_42 e :=
  aligned_iff check_f6470282491c_42 e
example : tests check_f6470282491c_42 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第十条（节选）　对在家庭教育工作中做出突出贡献的组织和个人，按照国家和省的有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_d0a85bb772f3_10 : Rule :=
  ⟨"对在家庭教育工作中做出突出贡献的组织和个人，", "按照国家和省的有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_d0a85bb772f3_10 (e : Evidence) :
    review check_d0a85bb772f3_10 e = .conforms ↔ aligned check_d0a85bb772f3_10 e :=
  aligned_iff check_d0a85bb772f3_10 e
example : tests check_d0a85bb772f3_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第三十条（节选）　建筑工程造价应当按照法律法规的相关规定，由发包单位与承包单位在合同中约定。
两类引用要求核对
-/
def check_5ef6de54a6c4_30 : Rule :=
  ⟨"建筑工程造价应当", "按照法律法规的相关规定", .laws, (some .regulations), "由发包单位与承包单位在合同中约定"⟩
theorem rule_5ef6de54a6c4_30 (e : Evidence) :
    review check_5ef6de54a6c4_30 e = .conforms ↔ aligned check_5ef6de54a6c4_30 e :=
  aligned_iff check_5ef6de54a6c4_30 e
example : tests check_5ef6de54a6c4_30 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第五条（节选）　从事建设工程勘察、设计活动的专业技术人员，依照国家有关规定实行相应的执业资格注册管理制度。
单类引用要求核对
-/
def check_15849bb47fa9_5 : Rule :=
  ⟨"从事建设工程勘察、设计活动的专业技术人员，", "依照国家有关规定", .national, none, "实行相应的执业资格注册管理制度"⟩
theorem rule_15849bb47fa9_5 (e : Evidence) :
    review check_15849bb47fa9_5 e = .conforms ↔ aligned check_15849bb47fa9_5 e :=
  aligned_iff check_15849bb47fa9_5 e
example : tests check_15849bb47fa9_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第十二条（节选）　建设工程勘察、设计招标发包的范围，按照法律、法规的规定执行。
两类引用要求核对
-/
def check_15849bb47fa9_12 : Rule :=
  ⟨"建设工程勘察、设计招标发包的范围，", "按照法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_15849bb47fa9_12 (e : Evidence) :
    review check_15849bb47fa9_12 e = .conforms ↔ aligned check_15849bb47fa9_12 e :=
  aligned_iff check_15849bb47fa9_12 e
example : tests check_15849bb47fa9_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第三十六条（节选）　县级以上人民政府防汛抗旱指挥机构接受抗旱救灾资金和物资等捐赠的，按照国家有关规定执行。
单类引用要求核对
-/
def check_a6530fa5b52f_36 : Rule :=
  ⟨"县级以上人民政府防汛抗旱指挥机构接受抗旱救灾资金和物资等捐赠的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_a6530fa5b52f_36 (e : Evidence) :
    review check_a6530fa5b52f_36 e = .conforms ↔ aligned check_a6530fa5b52f_36 e :=
  aligned_iff check_a6530fa5b52f_36 e
example : tests check_a6530fa5b52f_36 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第六条（节选）　关系社会公共利益、公众安全的基础设施项目和公用事业项目的具体范围，按照国家有关规定执行。
单类引用要求核对
-/
def check_9f542fa7761f_6 : Rule :=
  ⟨"关系社会公共利益、公众安全的基础设施项目和公用事业项目的具体范围，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_9f542fa7761f_6 (e : Evidence) :
    review check_9f542fa7761f_6 e = .conforms ↔ aligned check_9f542fa7761f_6 e :=
  aligned_iff check_9f542fa7761f_6 e
example : tests check_9f542fa7761f_6 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第三十六条（节选）　绿色发展区加强畜禽养殖管理，规范畜禽养殖行为，严格按照国家有关规定处理养殖过程中的病死畜禽、畜禽粪便及产生的污水，提高粪污综合化利用，防治畜禽养殖污染。
单类引用要求核对
-/
def check_ca9129c41251_36 : Rule :=
  ⟨"绿色发展区加强畜禽养殖管理，规范畜禽养殖行为，严格", "按照国家有关规定", .national, none, "处理养殖过程中的病死畜禽、畜禽粪便及产生的污水，提高粪污综合化利用，防治畜禽养殖污染"⟩
theorem rule_ca9129c41251_36 (e : Evidence) :
    review check_ca9129c41251_36 e = .conforms ↔ aligned check_ca9129c41251_36 e :=
  aligned_iff check_ca9129c41251_36 e
example : tests check_ca9129c41251_36 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第十一条（节选）　管理机构按照国家有关规定可以接受国内外组织和个人的捐赠，用于黑颈鹤的保护、保护区的建设和管理及生态补偿。
单类引用要求核对
-/
def check_073a43434952_11 : Rule :=
  ⟨"管理机构", "按照国家有关规定", .national, none, "可以接受国内外组织和个人的捐赠，用于黑颈鹤的保护、保护区的建设和管理及生态补偿"⟩
theorem rule_073a43434952_11 (e : Evidence) :
    review check_073a43434952_11 e = .conforms ↔ aligned check_073a43434952_11 e :=
  aligned_iff check_073a43434952_11 e
example : tests check_073a43434952_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第三十一条（节选）　国有林地使用权流转，按照国家有关规定办理。
单类引用要求核对
-/
def check_728fa0ad8392_31 : Rule :=
  ⟨"国有林地使用权流转，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_728fa0ad8392_31 (e : Evidence) :
    review check_728fa0ad8392_31 e = .conforms ↔ aligned check_728fa0ad8392_31 e :=
  aligned_iff check_728fa0ad8392_31 e
example : tests check_728fa0ad8392_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第十一条（节选）　档案馆的设置、变更和管理按照国家有关规定执行。
单类引用要求核对
-/
def check_771023c484ae_11 : Rule :=
  ⟨"档案馆的设置、变更和管理", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_771023c484ae_11 (e : Evidence) :
    review check_771023c484ae_11 e = .conforms ↔ aligned check_771023c484ae_11 e :=
  aligned_iff check_771023c484ae_11 e
example : tests check_771023c484ae_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第二十五条（节选）　县级以上人民政府确定的重点建设工程和重大科学技术研究项目的档案，由同级档案主管部门或者有关专业主管部门根据国家和省有关规定进行验收。
两类引用要求核对
-/
def check_771023c484ae_25 : Rule :=
  ⟨"县级以上人民政府确定的重点建设工程和重大科学技术研究项目的档案，由同级档案主管部门或者有关专业主管部门", "根据国家和省有关规定", .national, (some .provincial), "进行验收"⟩
theorem rule_771023c484ae_25 (e : Evidence) :
    review check_771023c484ae_25 e = .conforms ↔ aligned check_771023c484ae_25 e :=
  aligned_iff check_771023c484ae_25 e
example : tests check_771023c484ae_25 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第二十七条（节选）　向国内外的单位或者个人赠送、交换、出售属于国家所有的档案的复制件，按照国家有关规定办理。
单类引用要求核对
-/
def check_771023c484ae_27 : Rule :=
  ⟨"向国内外的单位或者个人赠送、交换、出售属于国家所有的档案的复制件，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_771023c484ae_27 (e : Evidence) :
    review check_771023c484ae_27 e = .conforms ↔ aligned check_771023c484ae_27 e :=
  aligned_iff check_771023c484ae_27 e
example : tests check_771023c484ae_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第四十五条（节选）　机关、团体、企业事业单位和其他组织形成的电子文件应当及时归档，按照国家规定应当移交的电子档案自形成之日起5年内向同级综合档案馆移交。
单类引用要求核对
-/
def check_771023c484ae_45 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织形成的电子文件应当及时归档，", "按照国家规定", .national, none, "应当移交的电子档案自形成之日起5年内向同级综合档案馆移交"⟩
theorem rule_771023c484ae_45 (e : Evidence) :
    review check_771023c484ae_45 e = .conforms ↔ aligned check_771023c484ae_45 e :=
  aligned_iff check_771023c484ae_45 e
example : tests check_771023c484ae_45 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第二十八条（节选）　森林防火专用车辆应当按照国家规定喷涂标志图案，安装警报器和标志灯具。
单类引用要求核对
-/
def check_329dec0875f5_28 : Rule :=
  ⟨"森林防火专用车辆应当", "按照国家规定", .national, none, "喷涂标志图案，安装警报器和标志灯具"⟩
theorem rule_329dec0875f5_28 (e : Evidence) :
    review check_329dec0875f5_28 e = .conforms ↔ aligned check_329dec0875f5_28 e :=
  aligned_iff check_329dec0875f5_28 e
example : tests check_329dec0875f5_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第二十二条（节选）　托幼机构工作人员，应当按照国家有关规定进行健康检查，并取得《健康体检合格证》后方可从业。
单类引用要求核对
-/
def check_edad8907ec2f_22 : Rule :=
  ⟨"托幼机构工作人员，应当", "按照国家有关规定", .national, none, "进行健康检查，并取得《健康体检合格证》后方可从业"⟩
theorem rule_edad8907ec2f_22 (e : Evidence) :
    review check_edad8907ec2f_22 e = .conforms ↔ aligned check_edad8907ec2f_22 e :=
  aligned_iff check_edad8907ec2f_22 e
example : tests check_edad8907ec2f_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省民办教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbfedf1ac8
原文节选
第十八条（节选）　民办学校在扣除办学成本、预留发展基金以及按照国家有关规定提取其他必需的费用后，出资人可以从办学结余中取得合理回报。
单类引用要求核对
-/
def check_3235798723b2_18 : Rule :=
  ⟨"民办学校在扣除办学成本、预留发展基金以及", "按照国家有关规定", .national, none, "提取其他必需的费用后，出资人可以从办学结余中取得合理回报"⟩
theorem rule_3235798723b2_18 (e : Evidence) :
    review check_3235798723b2_18 e = .conforms ↔ aligned check_3235798723b2_18 e :=
  aligned_iff check_3235798723b2_18 e
example : tests check_3235798723b2_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第三十二条（节选）　县级以上人民政府定期召开民族团结进步表彰会，对在示范区建设中做出显著成绩的单位和个人，按照国家和本省的规定给予表彰和奖励。
两类引用要求核对
-/
def check_2591f34581ed_32 : Rule :=
  ⟨"县级以上人民政府定期召开民族团结进步表彰会，对在示范区建设中做出显著成绩的单位和个人，", "按照国家和本省的规定", .national, (some .provincial), "给予表彰和奖励"⟩
theorem rule_2591f34581ed_32 (e : Evidence) :
    review check_2591f34581ed_32 e = .conforms ↔ aligned check_2591f34581ed_32 e :=
  aligned_iff check_2591f34581ed_32 e
example : tests check_2591f34581ed_32 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第二十三条（节选）　水价标准由县级以上价格主管部门按照本省的规定进行管理。
单类引用要求核对
-/
def check_9b95c1a0a03f_23 : Rule :=
  ⟨"水价标准由县级以上价格主管部门", "按照本省的规定", .provincial, none, "进行管理"⟩
theorem rule_9b95c1a0a03f_23 (e : Evidence) :
    review check_9b95c1a0a03f_23 e = .conforms ↔ aligned check_9b95c1a0a03f_23 e :=
  aligned_iff check_9b95c1a0a03f_23 e
example : tests check_9b95c1a0a03f_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文节选
第二十六条（节选）　其征收使用管理的实施办法，由省财政、价格、水行政主管部门根据国家规定拟定，报省人民政府批准。
单类引用要求核对
-/
def check_abd02babb14d_26 : Rule :=
  ⟨"其征收使用管理的实施办法，由省财政、价格、水行政主管部门", "根据国家规定", .national, none, "拟定，报省人民政府批准"⟩
theorem rule_abd02babb14d_26 (e : Evidence) :
    review check_abd02babb14d_26 e = .conforms ↔ aligned check_abd02babb14d_26 e :=
  aligned_iff check_abd02babb14d_26 e
example : tests check_abd02babb14d_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文节选
第三十二条（节选）　香港特别行政区居民、澳门特别行政区居民、台湾地区居民、华侨和外国人、无国籍人的居住登记和服务管理，按照国家有关规定执行。
单类引用要求核对
-/
def check_9b5ad3b45515_32 : Rule :=
  ⟨"香港特别行政区居民、澳门特别行政区居民、台湾地区居民、华侨和外国人、无国籍人的居住登记和服务管理，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_9b5ad3b45515_32 (e : Evidence) :
    review check_9b5ad3b45515_32 e = .conforms ↔ aligned check_9b5ad3b45515_32 e :=
  aligned_iff check_9b5ad3b45515_32 e
example : tests check_9b5ad3b45515_32 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第十六条（节选）　从事测绘活动的专业技术人员，应当按照国家有关规定取得相应的执业资格证书。
单类引用要求核对
-/
def check_b472300564e1_16 : Rule :=
  ⟨"从事测绘活动的专业技术人员，应当", "按照国家有关规定", .national, none, "取得相应的执业资格证书"⟩
theorem rule_b472300564e1_16 (e : Evidence) :
    review check_b472300564e1_16 e = .conforms ↔ aligned check_b472300564e1_16 e :=
  aligned_iff check_b472300564e1_16 e
example : tests check_b472300564e1_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第十九条（节选）　特殊建设工程专家评审工作，按照国家有关规定执行。
单类引用要求核对
-/
def check_0495550ab552_19 : Rule :=
  ⟨"特殊建设工程专家评审工作，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_0495550ab552_19 (e : Evidence) :
    review check_0495550ab552_19 e = .conforms ↔ aligned check_0495550ab552_19 e :=
  aligned_iff check_0495550ab552_19 e
example : tests check_0495550ab552_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第十三条（节选）　国家重要湿地名录及范围按照国家有关规定执行。
单类引用要求核对
-/
def check_bef07a7c59a9_13 : Rule :=
  ⟨"国家重要湿地名录及范围", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_bef07a7c59a9_13 (e : Evidence) :
    review check_bef07a7c59a9_13 e = .conforms ↔ aligned check_bef07a7c59a9_13 e :=
  aligned_iff check_bef07a7c59a9_13 e
example : tests check_bef07a7c59a9_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文节选
第二十四条（节选）　重点保护的澄江化石和一般保护的澄江化石按照国家有关规定认定。
单类引用要求核对
-/
def check_f3783eef4937_24 : Rule :=
  ⟨"重点保护的澄江化石和一般保护的澄江化石", "按照国家有关规定", .national, none, "认定"⟩
theorem rule_f3783eef4937_24 (e : Evidence) :
    review check_f3783eef4937_24 e = .conforms ↔ aligned check_f3783eef4937_24 e :=
  aligned_iff check_f3783eef4937_24 e
example : tests check_f3783eef4937_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第六十四条（节选）　征信业的监督管理，依照法律、行政法规的有关规定执行。
两类引用要求核对
-/
def check_646339c1cae0_64 : Rule :=
  ⟨"征信业的监督管理，", "依照法律、行政法规的有关规定", .laws, (some .administrative), "执行"⟩
theorem rule_646339c1cae0_64 (e : Evidence) :
    review check_646339c1cae0_64 e = .conforms ↔ aligned check_646339c1cae0_64 e :=
  aligned_iff check_646339c1cae0_64 e
example : tests check_646339c1cae0_64 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第二十三条（节选）　科学技术研究开发机构依照国家和本省有关规定享有研究开发、生产经营、经费使用、机构设置、人员聘用和收益分配等方面的自主权。
两类引用要求核对
-/
def check_44be6c3b5df0_23 : Rule :=
  ⟨"科学技术研究开发机构", "依照国家和本省有关规定", .national, (some .provincial), "享有研究开发、生产经营、经费使用、机构设置、人员聘用和收益分配等方面的自主权"⟩
theorem rule_44be6c3b5df0_23 (e : Evidence) :
    review check_44be6c3b5df0_23 e = .conforms ↔ aligned check_44be6c3b5df0_23 e :=
  aligned_iff check_44be6c3b5df0_23 e
example : tests check_44be6c3b5df0_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第三条（节选）　具体分级标准按照国家有关规定执行。
单类引用要求核对
-/
def check_52075afc5d6d_3 : Rule :=
  ⟨"具体分级标准", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_52075afc5d6d_3 (e : Evidence) :
    review check_52075afc5d6d_3 e = .conforms ↔ aligned check_52075afc5d6d_3 e :=
  aligned_iff check_52075afc5d6d_3 e
example : tests check_52075afc5d6d_3 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441524038b
原文节选
第十八条（节选）　经限期治理逾期仍未达到单位产品能耗限额用能的，由县级以上人民政府节能行政主管部门，报请同级人民政府，按照国家有关规定，责令停产整顿或者关闭。
单类引用要求核对
-/
def check_cd5dce7ffe4d_18 : Rule :=
  ⟨"经限期治理逾期仍未达到单位产品能耗限额用能的，由县级以上人民政府节能行政主管部门，报请同级人民政府，", "按照国家有关规定", .national, none, "责令停产整顿或者关闭"⟩
theorem rule_cd5dce7ffe4d_18 (e : Evidence) :
    review check_cd5dce7ffe4d_18 e = .conforms ↔ aligned check_cd5dce7ffe4d_18 e :=
  aligned_iff check_cd5dce7ffe4d_18 e
example : tests check_cd5dce7ffe4d_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第二十四条（节选）　省农业、林业行政主管部门对符合引进或者出口花卉新品种条件的，按照国家有关规定及时办理有关手续。
单类引用要求核对
-/
def check_a9c82b6ba4c4_24 : Rule :=
  ⟨"省农业、林业行政主管部门对符合引进或者出口花卉新品种条件的，", "按照国家有关规定", .national, none, "及时办理有关手续"⟩
theorem rule_a9c82b6ba4c4_24 (e : Evidence) :
    review check_a9c82b6ba4c4_24 e = .conforms ↔ aligned check_a9c82b6ba4c4_24 e :=
  aligned_iff check_a9c82b6ba4c4_24 e
example : tests check_a9c82b6ba4c4_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第二十二条（节选）　城市公共汽车和城市出租车的道路交通安全，按照国家的有关规定执行。
单类引用要求核对
-/
def check_3448b42a8954_22 : Rule :=
  ⟨"城市公共汽车和城市出租车的道路交通安全，", "按照国家的有关规定", .national, none, "执行"⟩
theorem rule_3448b42a8954_22 (e : Evidence) :
    review check_3448b42a8954_22 e = .conforms ↔ aligned check_3448b42a8954_22 e :=
  aligned_iff check_3448b42a8954_22 e
example : tests check_3448b42a8954_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第十条（节选）　邮政企业提供普遍服务和特殊服务涉及房产税、残疾人就业保障金减免等优惠事项的，按照国家和本省的有关规定执行。
两类引用要求核对
-/
def check_5332dcce0624_10 : Rule :=
  ⟨"邮政企业提供普遍服务和特殊服务涉及房产税、残疾人就业保障金减免等优惠事项的，", "按照国家和本省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_5332dcce0624_10 (e : Evidence) :
    review check_5332dcce0624_10 e = .conforms ↔ aligned check_5332dcce0624_10 e :=
  aligned_iff check_5332dcce0624_10 e
example : tests check_5332dcce0624_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fb5eaa36f2e53
原文节选
第八条（节选）　国家重点保护野生植物名录按照国家有关规定执行。
单类引用要求核对
-/
def check_e51433ff7a1e_8 : Rule :=
  ⟨"国家重点保护野生植物名录", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_e51433ff7a1e_8 (e : Evidence) :
    review check_e51433ff7a1e_8 e = .conforms ↔ aligned check_e51433ff7a1e_8 e :=
  aligned_iff check_e51433ff7a1e_8 e
example : tests check_e51433ff7a1e_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第十条（节选）　省人民政府根据国家有关规定，开展跨境铁路安全交流合作，与毗邻国家共同维护跨境铁路安全环境和秩序。
单类引用要求核对
-/
def check_89d26a5e34bd_10 : Rule :=
  ⟨"省人民政府", "根据国家有关规定", .national, none, "开展跨境铁路安全交流合作，与毗邻国家共同维护跨境铁路安全环境和秩序"⟩
theorem rule_89d26a5e34bd_10 (e : Evidence) :
    review check_89d26a5e34bd_10 e = .conforms ↔ aligned check_89d26a5e34bd_10 e :=
  aligned_iff check_89d26a5e34bd_10 e
example : tests check_89d26a5e34bd_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文节选
第七条（节选）　在陆生野生动物保护和科学研究方面成绩显著的单位和个人，由县级以上人民政府按照国家和省的有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_70c04c95a4c5_7 : Rule :=
  ⟨"在陆生野生动物保护和科学研究方面成绩显著的单位和个人，由县级以上人民政府", "按照国家和省的有关规定", .national, (some .provincial), "给予表彰和奖励"⟩
theorem rule_70c04c95a4c5_7 (e : Evidence) :
    review check_70c04c95a4c5_7 e = .conforms ↔ aligned check_70c04c95a4c5_7 e :=
  aligned_iff check_70c04c95a4c5_7 e
example : tests check_70c04c95a4c5_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《云南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9bce318a3
原文节选
第十条（节选）　涉及国家秘密、商业秘密的，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_400fe869816a_10 : Rule :=
  ⟨"涉及国家秘密、商业秘密的，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_400fe869816a_10 (e : Evidence) :
    review check_400fe869816a_10 e = .conforms ↔ aligned check_400fe869816a_10 e :=
  aligned_iff check_400fe869816a_10 e
example : tests check_400fe869816a_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
