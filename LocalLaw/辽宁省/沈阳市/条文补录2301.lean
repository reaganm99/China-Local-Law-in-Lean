import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《沈阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c60de891a226b
原文节选
第五十条（节选）　市和区、县（市）有关主管部门应当依法建立健全行政执法自由裁量基准制度，细化、量化裁量标准，并依法进行动态管理。
并列依据核对
-/
def check_1374f146715e_50 : Rule := ⟨"市和区、县（市）有关主管部门", "依法建立健全行政执法自由裁量基准制度，细化、量化裁量标准", .legalBasis "依法", "进行动态管理"⟩
theorem rule_1374f146715e_50 (e : Evidence) :
    review check_1374f146715e_50 e = .met ↔ fulfilled check_1374f146715e_50 e :=
  met_iff check_1374f146715e_50 e
example : tests check_1374f146715e_50 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21d17eee19dd
原文节选
第二十一条（节选）　市和区、县（市）体育主管部门每年应当对公共体育设施的状况进行核查，并对其使用效率和管理单位服务水平进行评估。
并列行为核对
-/
def check_e2642e249346_21 : Rule := ⟨"市和区、县（市）体育主管部门每年", "对公共体育设施的状况进行核查", .none, "对其使用效率和管理单位服务水平进行评估"⟩
theorem rule_e2642e249346_21 (e : Evidence) :
    review check_e2642e249346_21 e = .met ↔ fulfilled check_e2642e249346_21 e :=
  met_iff check_e2642e249346_21 e
example : tests check_e2642e249346_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810d95f5143
原文节选
第九条（节选）　编制城乡总体规划、分区规划和对周边环境有重要影响的其他规划，应当由有资质的单位进行环境影响评价，并履行审查程序。
并列行为核对
-/
def check_3b41a35a9a30_9 : Rule := ⟨"编制城乡总体规划、分区规划和对周边环境有重要影响的其他规划，", "由有资质的单位进行环境影响评价", .none, "履行审查程序"⟩
theorem rule_3b41a35a9a30_9 (e : Evidence) :
    review check_3b41a35a9a30_9 e = .met ↔ fulfilled check_3b41a35a9a30_9 e :=
  met_iff check_3b41a35a9a30_9 e
example : tests check_3b41a35a9a30_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第十三条（节选）　结建式地下空间建设项目应当随其地表建设项目一并取得地下建设用地使用权。
并列行为核对
-/
def check_bb6f50f8b131_13 : Rule := ⟨"结建式地下空间建设项目", "随其地表建设项目一", .none, "取得地下建设用地使用权"⟩
theorem rule_bb6f50f8b131_13 (e : Evidence) :
    review check_bb6f50f8b131_13 e = .met ↔ fulfilled check_bb6f50f8b131_13 e :=
  met_iff check_bb6f50f8b131_13 e
example : tests check_bb6f50f8b131_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第二十三条（节选）　城市地下空间建设项目应当依法符合消防技术标准及规范要求，并配备必要的应急救援器材。
并列行为核对
-/
def check_bb6f50f8b131_23 : Rule := ⟨"城市地下空间建设项目", "依法符合消防技术标准及规范要求", .none, "配备必要的应急救援器材"⟩
theorem rule_bb6f50f8b131_23 (e : Evidence) :
    review check_bb6f50f8b131_23 e = .met ↔ fulfilled check_bb6f50f8b131_23 e :=
  met_iff check_bb6f50f8b131_23 e
example : tests check_bb6f50f8b131_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a72faea70b93
原文节选
第二十四条（节选）　城市地下空间建设项目施工前，建设单位应当按照规定查明建设用地范围内地下管线的现状，并采取措施保护地下管线安全，
并列行为核对
-/
def check_bb6f50f8b131_24 : Rule := ⟨"城市地下空间建设项目施工前，建设单位", "按照规定查明建设用地范围内地下管线的现状", .none, "采取措施保护地下管线安全"⟩
theorem rule_bb6f50f8b131_24 (e : Evidence) :
    review check_bb6f50f8b131_24 e = .met ↔ fulfilled check_bb6f50f8b131_24 e :=
  met_iff check_bb6f50f8b131_24 e
example : tests check_bb6f50f8b131_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第二十六条（节选）　运输液体、散装货物的车辆，应当密封、包扎、覆盖，避免泄露、遗撒，并按照规定路线行驶。
并列行为核对
-/
def check_2f130a0cf90e_26 : Rule := ⟨"运输液体、散装货物的车辆，", "密封、包扎、覆盖，避免泄露、遗撒", .none, "按照规定路线行驶"⟩
theorem rule_2f130a0cf90e_26 (e : Evidence) :
    review check_2f130a0cf90e_26 e = .met ↔ fulfilled check_2f130a0cf90e_26 e :=
  met_iff check_2f130a0cf90e_26 e
example : tests check_2f130a0cf90e_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4af1675dd
原文节选
第三十一条（节选）　从事城市生活垃圾经营性清扫、收集、运输的企业应当符合法定条件，并依法取得市市容和环境卫生主管部门的许可。
并列依据核对
-/
def check_2f130a0cf90e_31 : Rule := ⟨"从事城市生活垃圾经营性清扫、收集、运输的企业", "符合法定条件", .legalBasis "依法", "取得市市容和环境卫生主管部门的许可"⟩
theorem rule_2f130a0cf90e_31 (e : Evidence) :
    review check_2f130a0cf90e_31 e = .met ↔ fulfilled check_2f130a0cf90e_31 e :=
  met_iff check_2f130a0cf90e_31 e
example : tests check_2f130a0cf90e_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
原文节选
第二十三条（节选）　市城建档案馆和区、县（市）城建档案馆（室）按照国家、省相关标准接收城建档案后，应当出具接收证明，及时登记、编目所接收的城建档案，并确定保管期限。
并列行为核对
-/
def check_0567c9cbefc0_23 : Rule := ⟨"市城建档案馆和区、县（市）城建档案馆（室）按照国家、省相关标准接收城建档案后，", "出具接收证明，及时登记、编目所接收的城建档案", .none, "确定保管期限"⟩
theorem rule_0567c9cbefc0_23 (e : Evidence) :
    review check_0567c9cbefc0_23 e = .met ↔ fulfilled check_0567c9cbefc0_23 e :=
  met_iff check_0567c9cbefc0_23 e
example : tests check_0567c9cbefc0_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第二十三条（节选）　新建、扩建、改建城市道路、公路时应当种植行道树，并对原有树木加以保护。
并列行为核对
-/
def check_a1efe5e31b9a_23 : Rule := ⟨"新建、扩建、改建城市道路、公路时", "种植行道树", .none, "对原有树木加以保护"⟩
theorem rule_a1efe5e31b9a_23 (e : Evidence) :
    review check_a1efe5e31b9a_23 e = .met ↔ fulfilled check_a1efe5e31b9a_23 e :=
  met_iff check_a1efe5e31b9a_23 e
example : tests check_a1efe5e31b9a_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第十四条（节选）　承担城市道路设计、施工的单位，应当具有相应的资质等级，并按照资质等级承担相应的城市道路的设计、施工任务。
并列行为核对
-/
def check_986a460e49dd_14 : Rule := ⟨"承担城市道路设计、施工的单位，", "具有相应的资质等级", .none, "按照资质等级承担相应的城市道路的设计、施工任务"⟩
theorem rule_986a460e49dd_14 (e : Evidence) :
    review check_986a460e49dd_14 e = .met ↔ fulfilled check_986a460e49dd_14 e :=
  met_iff check_986a460e49dd_14 e
example : tests check_986a460e49dd_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eeee7a2ec1
原文节选
第二十三条（节选）　幼儿园举办者应当依法保障教职工的工资、福利待遇，并依法为其缴纳社会保险费。
并列依据核对
-/
def check_7cc8d1f1f843_23 : Rule := ⟨"幼儿园举办者", "依法保障教职工的工资、福利待遇", .legalBasis "依法", "为其缴纳社会保险费"⟩
theorem rule_7cc8d1f1f843_23 (e : Evidence) :
    review check_7cc8d1f1f843_23 e = .met ↔ fulfilled check_7cc8d1f1f843_23 e :=
  met_iff check_7cc8d1f1f843_23 e
example : tests check_7cc8d1f1f843_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第十条（节选）　市和区、县（市）人民政府应当设立安全生产专项资金，并纳入年度财政预算，
并列行为核对
-/
def check_0d54bd2d8dd6_10 : Rule := ⟨"市和区、县（市）人民政府", "设立安全生产专项资金", .none, "纳入年度财政预算"⟩
theorem rule_0d54bd2d8dd6_10 (e : Evidence) :
    review check_0d54bd2d8dd6_10 e = .met ↔ fulfilled check_0d54bd2d8dd6_10 e :=
  met_iff check_0d54bd2d8dd6_10 e
example : tests check_0d54bd2d8dd6_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市工业热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc344c3d2f
原文节选
第七条（节选）　工业热力建设项目的设计、施工、监理，应当由具有资质证书的单位承担，并执行国家有关技术标准和规范。
并列行为核对
-/
def check_e37fe7aefd50_7 : Rule := ⟨"工业热力建设项目的设计、施工、监理，", "由具有资质证书的单位承担", .none, "执行国家有关技术标准和规范"⟩
theorem rule_e37fe7aefd50_7 (e : Evidence) :
    review check_e37fe7aefd50_7 e = .met ↔ fulfilled check_e37fe7aefd50_7 e :=
  met_iff check_e37fe7aefd50_7 e
example : tests check_e37fe7aefd50_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802089a4397
原文节选
第七条（节选）　市和区、县（市）劳动保障、安全生产、卫生等有关部门在实施劳动法律、法规工作中，应当听取工会组织的意见和建议，并依法及时处理。
并列依据核对
-/
def check_fe5935cf430c_7 : Rule := ⟨"市和区、县（市）劳动保障、安全生产、卫生等有关部门在实施劳动法律、法规工作中，", "听取工会组织的意见和建议", .legalBasis "依法", "及时处理"⟩
theorem rule_fe5935cf430c_7 (e : Evidence) :
    review check_fe5935cf430c_7 e = .met ↔ fulfilled check_fe5935cf430c_7 e :=
  met_iff check_fe5935cf430c_7 e
example : tests check_fe5935cf430c_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《沈阳市市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6
原文节选
第十五条（节选）　监理单位对市政工程质量承担监理责任，应当按照国家有关规定在市政工程开工前编制监理规划和监理实施细则，并实施监理。
并列行为核对
-/
def check_62c7126ac2c4_15 : Rule := ⟨"监理单位对市政工程质量承担监理责任，", "按照国家有关规定在市政工程开工前编制监理规划和监理实施细则", .none, "实施监理"⟩
theorem rule_62c7126ac2c4_15 (e : Evidence) :
    review check_62c7126ac2c4_15 e = .met ↔ fulfilled check_62c7126ac2c4_15 e :=
  met_iff check_62c7126ac2c4_15 e
example : tests check_62c7126ac2c4_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6
原文节选
第十八条（节选）　市政工程发生质量事故的，建设、施工、监理等单位应当在二十四小时内向事故发生地建设主管部门和其他有关部门报告，并采取措施防止事故扩大，
并列行为核对
-/
def check_62c7126ac2c4_18 : Rule := ⟨"市政工程发生质量事故的，建设、施工、监理等单位", "在二十四小时内向事故发生地建设主管部门和其他有关部门报告", .none, "采取措施防止事故扩大"⟩
theorem rule_62c7126ac2c4_18 (e : Evidence) :
    review check_62c7126ac2c4_18 e = .met ↔ fulfilled check_62c7126ac2c4_18 e :=
  met_iff check_62c7126ac2c4_18 e
example : tests check_62c7126ac2c4_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb4c6c2a23d6
原文节选
第十九条（节选）　从事市政工程活动的注册执业人员，应当在执业资格证书许可范围内从事工程活动，并对所签署文件的真实性和准确性负责。
并列行为核对
-/
def check_62c7126ac2c4_19 : Rule := ⟨"从事市政工程活动的注册执业人员，", "在执业资格证书许可范围内从事工程活动", .none, "对所签署文件的真实性和准确性负责"⟩
theorem rule_62c7126ac2c4_19 (e : Evidence) :
    review check_62c7126ac2c4_19 e = .met ↔ fulfilled check_62c7126ac2c4_19 e :=
  met_iff check_62c7126ac2c4_19 e
example : tests check_62c7126ac2c4_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第六条（节选）　房地产开发企业应当依法取得资质证书，并在其资质等级许可范围内，
并列行为核对
-/
def check_8c80b917b285_6 : Rule := ⟨"房地产开发企业", "依法取得资质证书", .none, "在其资质等级许可范围内"⟩
theorem rule_8c80b917b285_6 (e : Evidence) :
    review check_8c80b917b285_6 e = .met ↔ fulfilled check_8c80b917b285_6 e :=
  met_iff check_8c80b917b285_6 e
example : tests check_8c80b917b285_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0915964469a2
原文节选
第三十二条（节选）　市和区、县（市）建设主管部门应当依照有关法律、法规的规定，通过政府网站、一体化在线平台，集中公布涉及建筑市场主体的法律、法规、规章、行政规范性文件和各类政策措施，并通过多种途径和方式加强宣传解读。
并列行为核对
-/
def check_8c80b917b285_32 : Rule := ⟨"市和区、县（市）建设主管部门", "依照有关法律、法规的规定，通过政府网站、一体化在线平台，集中公布涉及建筑市场主体的法律、法规、规章、行政规范性文件和各类政策措施", .none, "通过多种途径和方式加强宣传解读"⟩
theorem rule_8c80b917b285_32 (e : Evidence) :
    review check_8c80b917b285_32 e = .met ↔ fulfilled check_8c80b917b285_32 e :=
  met_iff check_8c80b917b285_32 e
example : tests check_8c80b917b285_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第十三条（节选）　使用国家和省级政务信息系统的政务部门，应当根据本市政务数据资源共享、开放的需要，留存本市政务数据资源，并保证其准确性、及时性。
并列行为核对
-/
def check_b0fc2a046ba2_13 : Rule := ⟨"使用国家和省级政务信息系统的政务部门，", "根据本市政务数据资源共享、开放的需要，留存本市政务数据资源", .none, "保证其准确性、及时性"⟩
theorem rule_b0fc2a046ba2_13 (e : Evidence) :
    review check_b0fc2a046ba2_13 e = .met ↔ fulfilled check_b0fc2a046ba2_13 e :=
  met_iff check_b0fc2a046ba2_13 e
example : tests check_b0fc2a046ba2_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市林地建设保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0ad08e0b61c6b
原文节选
第十六条（节选）　退耕还林应当依法签订合同，并严格按照合同履行。
并列行为核对
-/
def check_ea5a2d1917e1_16 : Rule := ⟨"退耕还林", "依法签订合同", .none, "严格按照合同履行"⟩
theorem rule_ea5a2d1917e1_16 (e : Evidence) :
    review check_ea5a2d1917e1_16 e = .met ↔ fulfilled check_ea5a2d1917e1_16 e :=
  met_iff check_ea5a2d1917e1_16 e
example : tests check_ea5a2d1917e1_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21c8a31719ca
原文节选
第二十一条（节选）　用人单位应当依法与残疾职工订立劳动合同，并按照国家有关规定参加社会保险，
并列行为核对
-/
def check_b8507bae058c_21 : Rule := ⟨"用人单位", "依法与残疾职工订立劳动合同", .none, "按照国家有关规定参加社会保险"⟩
theorem rule_b8507bae058c_21 (e : Evidence) :
    review check_b8507bae058c_21 e = .met ↔ fulfilled check_b8507bae058c_21 e :=
  met_iff check_b8507bae058c_21 e
example : tests check_b8507bae058c_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第五十三条（节选）　市和区、县（市）人民政府应当对未纳入城镇污水管网村庄的生活污水进行治理，优先采用生态、低能耗、资源化的污水处理技术，并保证建设及运转资金。
并列行为核对
-/
def check_f52b376657da_53 : Rule := ⟨"市和区、县（市）人民政府", "对未纳入城镇污水管网村庄的生活污水进行治理，优先采用生态、低能耗、资源化的污水处理技术", .none, "保证建设及运转资金"⟩
theorem rule_f52b376657da_53 (e : Evidence) :
    review check_f52b376657da_53 e = .met ↔ fulfilled check_f52b376657da_53 e :=
  met_iff check_f52b376657da_53 e
example : tests check_f52b376657da_53 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1
原文节选
第二十四条（节选）　市和区、县（市）建设主管部门应当对海绵城市建设情况进行考核，并对海绵城市设施运行情况进行监督检查，
并列行为核对
-/
def check_a94f6905ce35_24 : Rule := ⟨"市和区、县（市）建设主管部门", "对海绵城市建设情况进行考核", .none, "对海绵城市设施运行情况进行监督检查"⟩
theorem rule_a94f6905ce35_24 (e : Evidence) :
    review check_a94f6905ce35_24 e = .met ↔ fulfilled check_a94f6905ce35_24 e :=
  met_iff check_a94f6905ce35_24 e
example : tests check_a94f6905ce35_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a43b4c7b3bf0
原文节选
第四十四条（节选）　业主大会成立后，决定自行管理住宅专项维修资金的，应当在商业银行开立专户，并接受市房产主管部门监督。
并列行为核对
-/
def check_81d0ef21968e_44 : Rule := ⟨"业主大会成立后，决定自行管理住宅专项维修资金的，", "在商业银行开立专户", .none, "接受市房产主管部门监督"⟩
theorem rule_81d0ef21968e_44 (e : Evidence) :
    review check_81d0ef21968e_44 e = .met ↔ fulfilled check_81d0ef21968e_44 e :=
  met_iff check_81d0ef21968e_44 e
example : tests check_81d0ef21968e_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第十六条（节选）　存在职业病危害的用人单位，应当实施由专人负责的工作场所职业病危害因素日常监测，并确保监测系统处于正常工作状态。
并列行为核对
-/
def check_2510e7210ace_16 : Rule := ⟨"存在职业病危害的用人单位，", "实施由专人负责的工作场所职业病危害因素日常监测", .none, "确保监测系统处于正常工作状态"⟩
theorem rule_2510e7210ace_16 (e : Evidence) :
    review check_2510e7210ace_16 e = .met ↔ fulfilled check_2510e7210ace_16 e :=
  met_iff check_2510e7210ace_16 e
example : tests check_2510e7210ace_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市职业卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fac6903ba1
原文节选
第三十一条（节选）　市和区、县（市）安全生产监督管理部门应当推进用人单位信用体系建设，对职业病危害严重的用人单位，实施重点监督检查，并将检查结果列入信用体系考核内容。
并列行为核对
-/
def check_2510e7210ace_31 : Rule := ⟨"市和区、县（市）安全生产监督管理部门", "推进用人单位信用体系建设，对职业病危害严重的用人单位，实施重点监督检查", .none, "将检查结果列入信用体系考核内容"⟩
theorem rule_2510e7210ace_31 (e : Evidence) :
    review check_2510e7210ace_31 e = .met ↔ fulfilled check_2510e7210ace_31 e :=
  met_iff check_2510e7210ace_31 e
example : tests check_2510e7210ace_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市邮政管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b21dd121a19e8
原文节选
第十四条（节选）　住宅小区和商务写字楼的物业服务单位，应当为邮政企业、快递企业投递邮件、快件的车辆提供通行和临时停放的便利，并协助邮政、快递从业人员完成邮件、快件投递任务，
并列行为核对
-/
def check_b4208d65eeef_14 : Rule := ⟨"住宅小区和商务写字楼的物业服务单位，", "为邮政企业、快递企业投递邮件、快件的车辆提供通行和临时停放的便利", .none, "协助邮政、快递从业人员完成邮件、快件投递任务"⟩
theorem rule_b4208d65eeef_14 (e : Evidence) :
    review check_b4208d65eeef_14 e = .met ↔ fulfilled check_b4208d65eeef_14 e :=
  met_iff check_b4208d65eeef_14 e
example : tests check_b4208d65eeef_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第二十一条（节选）　防雷装置检测，应当按照有关法律、法规和技术标准、规范进行，并按照规定出具检测报告。
并列行为核对
-/
def check_1a042d6476bf_21 : Rule := ⟨"防雷装置检测，", "按照有关法律、法规和技术标准、规范进行", .none, "按照规定出具检测报告"⟩
theorem rule_1a042d6476bf_21 (e : Evidence) :
    review check_1a042d6476bf_21 e = .met ↔ fulfilled check_1a042d6476bf_21 e :=
  met_iff check_1a042d6476bf_21 e
example : tests check_1a042d6476bf_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
