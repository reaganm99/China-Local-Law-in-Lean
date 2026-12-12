import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《贵州省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017ce90eaf523627
原文节选
第六十条（节选）　省、市州人民政府及其有关部门应当按照法定价格管理权限，合理确定中医医疗服务的收费项目和标准，
依明示要求办理
-/
def check_4702428dd60a_60 : Rule := ⟨"省、市州人民政府及其有关部门", .instruction, "按照法定价格管理权限", "合理确定中医医疗服务的收费项目和标准"⟩
theorem rule_4702428dd60a_60 (e : Evidence) :
    review check_4702428dd60a_60 e = .missing ↔ gap check_4702428dd60a_60 e :=
  gap_iff check_4702428dd60a_60 e
example : tests check_4702428dd60a_60 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文节选
第十八条（节选）　各级行政机关以及履行公共管理和服务职能的事业单位，应当根据中小企业发展需求，逐步扩大公共数据开放范围，
根据实际情况办理
-/
def check_65b7053ef4fc_18 : Rule := ⟨"各级行政机关以及履行公共管理和服务职能的事业单位，", .circumstance, "根据中小企业发展需求", "逐步扩大公共数据开放范围"⟩
theorem rule_65b7053ef4fc_18 (e : Evidence) :
    review check_65b7053ef4fc_18 e = .missing ↔ gap check_65b7053ef4fc_18 e :=
  gap_iff check_65b7053ef4fc_18 e
example : tests check_65b7053ef4fc_18 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第十五条（节选）　企业事业单位应当按照要求，采取污染物排放总量控制措施。
依明示要求办理
-/
def check_560d0390d2af_15 : Rule := ⟨"企业事业单位", .instruction, "按照要求", "采取污染物排放总量控制措施"⟩
theorem rule_560d0390d2af_15 (e : Evidence) :
    review check_560d0390d2af_15 e = .missing ↔ gap check_560d0390d2af_15 e :=
  gap_iff check_560d0390d2af_15 e
example : tests check_560d0390d2af_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第四十五条（节选）　港口、码头、装卸站以及从事船舶水上修造、水上拆解、打捞等作业活动的单位，应当按照国家有关规范和标准，配备相应的污染防治设施、设备和器材，
依明示要求办理
-/
def check_560d0390d2af_45 : Rule := ⟨"港口、码头、装卸站以及从事船舶水上修造、水上拆解、打捞等作业活动的单位，", .instruction, "按照国家有关规范和标准", "配备相应的污染防治设施、设备和器材"⟩
theorem rule_560d0390d2af_45 (e : Evidence) :
    review check_560d0390d2af_45 e = .missing ↔ gap check_560d0390d2af_45 e :=
  gap_iff check_560d0390d2af_45 e
example : tests check_560d0390d2af_45 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第二十八条（节选）　在高速公路建设中，监理单位应当按照合同要求和标准化实施方案，督促施工单位有序推进标准化工作。
依明示要求办理
-/
def check_847767d81c15_28 : Rule := ⟨"在高速公路建设中，监理单位", .instruction, "按照合同要求和标准化实施方案", "督促施工单位有序推进标准化工作"⟩
theorem rule_847767d81c15_28 (e : Evidence) :
    review check_847767d81c15_28 e = .missing ↔ gap check_847767d81c15_28 e :=
  gap_iff check_847767d81c15_28 e
example : tests check_847767d81c15_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf036a27144c
原文节选
第五条（节选）　县级以上人民政府发展改革、教育、工业和信息化、公安、司法行政、财政、自然资源、生态环境、住房和城乡建设、水行政、农业农村、文化和旅游、应急管理、市场监管、能源等相关部门应当按照各自职责，支持和配合交通运输综合行政执法工作。
依明示要求办理
-/
def check_b9bc408a4d77_5 : Rule := ⟨"县级以上人民政府发展改革、教育、工业和信息化、公安、司法行政、财政、自然资源、生态环境、住房和城乡建设、水行政、农业农村、文化和旅游、应急管理、市场监管、能源等相关部门", .instruction, "按照各自职责", "支持和配合交通运输综合行政执法工作"⟩
theorem rule_b9bc408a4d77_5 (e : Evidence) :
    review check_b9bc408a4d77_5 e = .missing ↔ gap check_b9bc408a4d77_5 e :=
  gap_iff check_b9bc408a4d77_5 e
example : tests check_b9bc408a4d77_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第四十条（节选）　县级以上人民政府应当根据优秀民族文化保护传承发展工作需要，制定民族文化人才培养、引进、使用计划，
根据实际情况办理
-/
def check_e4d9db9a20ae_40 : Rule := ⟨"县级以上人民政府", .circumstance, "根据优秀民族文化保护传承发展工作需要", "制定民族文化人才培养、引进、使用计划"⟩
theorem rule_e4d9db9a20ae_40 (e : Evidence) :
    review check_e4d9db9a20ae_40 e = .missing ↔ gap check_e4d9db9a20ae_40 e :=
  gap_iff check_e4d9db9a20ae_40 e
example : tests check_e4d9db9a20ae_40 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第十一条（节选）　国家机关、企业事业单位和工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织应当根据各自特点制定体育健身计划，组织开展工间（前）操和业余健身活动等日常体育锻炼，
依明示要求办理
-/
def check_c455b91e5b79_11 : Rule := ⟨"国家机关、企业事业单位和工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织", .instruction, "根据各自特点制定体育健身计划", "组织开展工间（前）操和业余健身活动等日常体育锻炼"⟩
theorem rule_c455b91e5b79_11 (e : Evidence) :
    review check_c455b91e5b79_11 e = .missing ↔ gap check_c455b91e5b79_11 e :=
  gap_iff check_c455b91e5b79_11 e
example : tests check_c455b91e5b79_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第二十三条（节选）　县级以上人民政府文化、民族宗教事务、住房和城乡建设、规划等部门应当根据民族地区特点，规划建设民族文化遗产保护区、民族文化产业园区和基地，
根据实际情况办理
-/
def check_35fdb7b54d77_23 : Rule := ⟨"县级以上人民政府文化、民族宗教事务、住房和城乡建设、规划等部门", .circumstance, "根据民族地区特点", "规划建设民族文化遗产保护区、民族文化产业园区和基地"⟩
theorem rule_35fdb7b54d77_23 (e : Evidence) :
    review check_35fdb7b54d77_23 e = .missing ↔ gap check_35fdb7b54d77_23 e :=
  gap_iff check_35fdb7b54d77_23 e
example : tests check_35fdb7b54d77_23 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第三十二条（节选）　县级以上人民政府科学技术、发展改革、经济和信息化、财政、税务、金融等有关单位应当按规定落实国家和本省科技成果转化的财税、金融等优惠政策，加强宣传引导，
依明示要求办理
-/
def check_cbe903034ad2_32 : Rule := ⟨"县级以上人民政府科学技术、发展改革、经济和信息化、财政、税务、金融等有关单位", .instruction, "按规定落实国家和本省科技成果转化的财税、金融等优惠政策", "加强宣传引导"⟩
theorem rule_cbe903034ad2_32 (e : Evidence) :
    review check_cbe903034ad2_32 e = .missing ↔ gap check_cbe903034ad2_32 e :=
  gap_iff check_cbe903034ad2_32 e
example : tests check_cbe903034ad2_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第十七条（节选）　信息基础设施运营者应当按照信息基础设施相应的专项规划要求，科学合理做好基站、室内分布系统、多功能智能杆塔、汇聚机房等的布局。
依明示要求办理
-/
def check_ab2b47c563df_17 : Rule := ⟨"信息基础设施运营者", .instruction, "按照信息基础设施相应的专项规划要求", "科学合理做好基站、室内分布系统、多功能智能杆塔、汇聚机房等的布局"⟩
theorem rule_ab2b47c563df_17 (e : Evidence) :
    review check_ab2b47c563df_17 e = .missing ↔ gap check_ab2b47c563df_17 e :=
  gap_iff check_ab2b47c563df_17 e
example : tests check_ab2b47c563df_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第二十条（节选）　国家机关、企业事业单位、社会组织应当结合自身特点和条件，开展全民阅读活动。
结合特定情况办理
-/
def check_7fc973665ef2_20 : Rule := ⟨"国家机关、企业事业单位、社会组织", .consider, "结合自身特点和条件", "开展全民阅读活动"⟩
theorem rule_7fc973665ef2_20 (e : Evidence) :
    review check_7fc973665ef2_20 e = .missing ↔ gap check_7fc973665ef2_20 e :=
  gap_iff check_7fc973665ef2_20 e
example : tests check_7fc973665ef2_20 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第二十五条（节选）　公共图书馆应当根据办馆宗旨和服务对象需求制定馆藏发展规划，收集各类文献信息。
依明示要求办理
-/
def check_3b1abaed1961_25 : Rule := ⟨"公共图书馆", .instruction, "根据办馆宗旨和服务对象需求制定馆藏发展规划", "收集各类文献信息"⟩
theorem rule_3b1abaed1961_25 (e : Evidence) :
    review check_3b1abaed1961_25 e = .missing ↔ gap check_3b1abaed1961_25 e :=
  gap_iff check_3b1abaed1961_25 e
example : tests check_3b1abaed1961_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第七条（节选）　工会、共青团、妇联等人民团体和文联、科协等公共文化组织应当结合工作实际，做好公共文化服务相关工作。
结合特定情况办理
-/
def check_9e8339ab0789_7 : Rule := ⟨"工会、共青团、妇联等人民团体和文联、科协等公共文化组织", .consider, "结合工作实际", "做好公共文化服务相关工作"⟩
theorem rule_9e8339ab0789_7 (e : Evidence) :
    review check_9e8339ab0789_7 e = .missing ↔ gap check_9e8339ab0789_7 e :=
  gap_iff check_9e8339ab0789_7 e
example : tests check_9e8339ab0789_7 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第四十四条（节选）　工程艰巨、地质复杂的村道，难以按照四级以上技术等级建设和改造的，应当按照因地制宜的原则，合理确定建设和改造标准。
依明示要求办理
-/
def check_fe13ece2359a_44 : Rule := ⟨"工程艰巨、地质复杂的村道，难以按照四级以上技术等级建设和改造的，", .instruction, "按照因地制宜的原则", "合理确定建设和改造标准"⟩
theorem rule_fe13ece2359a_44 (e : Evidence) :
    review check_fe13ece2359a_44 e = .missing ↔ gap check_fe13ece2359a_44 e :=
  gap_iff check_fe13ece2359a_44 e
example : tests check_fe13ece2359a_44 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第八条（节选）　农业机械科研单位、设置农业机械专业的院校、农业机械技术推广机构和乡、镇农业机械管理服务站，应当根据农村市场经济发展需要，开展多种形式的农业机械经营服务、新产品开发和技术推广。
根据实际情况办理
-/
def check_ab3ae86e2ad9_8 : Rule := ⟨"农业机械科研单位、设置农业机械专业的院校、农业机械技术推广机构和乡、镇农业机械管理服务站，", .circumstance, "根据农村市场经济发展需要", "开展多种形式的农业机械经营服务、新产品开发和技术推广"⟩
theorem rule_ab3ae86e2ad9_8 (e : Evidence) :
    review check_ab3ae86e2ad9_8 e = .missing ↔ gap check_ab3ae86e2ad9_8 e :=
  gap_iff check_ab3ae86e2ad9_8 e
example : tests check_ab3ae86e2ad9_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第十三条（节选）　工会、残联等人民团体应当结合工作特点，组织开展反家庭暴力宣传教育和家庭矛盾纠纷疏导、调解工作，
结合特定情况办理
-/
def check_3bca8d2c5830_13 : Rule := ⟨"工会、残联等人民团体", .consider, "结合工作特点", "组织开展反家庭暴力宣传教育和家庭矛盾纠纷疏导、调解工作"⟩
theorem rule_3bca8d2c5830_13 (e : Evidence) :
    review check_3bca8d2c5830_13 e = .missing ↔ gap check_3bca8d2c5830_13 e :=
  gap_iff check_3bca8d2c5830_13 e
example : tests check_3bca8d2c5830_13 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第九条（节选）　企业事业单位和其他生产经营者产生、收集、贮存、运输、利用、处置固体废物的，应当按照国家和本省有关规定，依法及时公开固体废物污染环境防治信息，
依明示要求办理
-/
def check_8be41f09ca4b_9 : Rule := ⟨"企业事业单位和其他生产经营者产生、收集、贮存、运输、利用、处置固体废物的，", .instruction, "按照国家和本省有关规定", "依法及时公开固体废物污染环境防治信息"⟩
theorem rule_8be41f09ca4b_9 (e : Evidence) :
    review check_8be41f09ca4b_9 e = .missing ↔ gap check_8be41f09ca4b_9 e :=
  gap_iff check_8be41f09ca4b_9 e
example : tests check_8be41f09ca4b_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第三十五条（节选）　农村生活垃圾处置应当按照因地制宜的原则，实行户分类、组保洁、村收集、乡镇转运、县（市、区）集中处置。
依明示要求办理
-/
def check_8be41f09ca4b_35 : Rule := ⟨"农村生活垃圾处置", .instruction, "按照因地制宜的原则", "实行户分类、组保洁、村收集、乡镇转运、县（市、区）集中处置"⟩
theorem rule_8be41f09ca4b_35 (e : Evidence) :
    review check_8be41f09ca4b_35 e = .missing ↔ gap check_8be41f09ca4b_35 e :=
  gap_iff check_8be41f09ca4b_35 e
example : tests check_8be41f09ca4b_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第三十六条（节选）　县级以上人民政府应当按照产生者付费原则，建立生活垃圾处理收费制度；
依明示要求办理
-/
def check_8be41f09ca4b_36 : Rule := ⟨"县级以上人民政府", .instruction, "按照产生者付费原则", "建立生活垃圾处理收费制度"⟩
theorem rule_8be41f09ca4b_36 (e : Evidence) :
    review check_8be41f09ca4b_36 e = .missing ↔ gap check_8be41f09ca4b_36 e :=
  gap_iff check_8be41f09ca4b_36 e
example : tests check_8be41f09ca4b_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第二十三条（节选）　城市、县、镇人民政府应当根据城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划，制定近期建设规划，
依明示要求办理
-/
def check_92bb440979f4_23 : Rule := ⟨"城市、县、镇人民政府", .instruction, "根据城市总体规划、镇总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划", "制定近期建设规划"⟩
theorem rule_92bb440979f4_23 (e : Evidence) :
    review check_92bb440979f4_23 e = .missing ↔ gap check_92bb440979f4_23 e :=
  gap_iff check_92bb440979f4_23 e
example : tests check_92bb440979f4_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第二十五条（节选）　建设项目规划选址应当按照法律、法规、规章、技术标准及城乡规划的规定，明确建设项目的基本情况、规划选址的主要依据和用地范围及具体规划要求。
依明示要求办理
-/
def check_92bb440979f4_25 : Rule := ⟨"建设项目规划选址", .instruction, "按照法律、法规、规章、技术标准及城乡规划的规定", "明确建设项目的基本情况、规划选址的主要依据和用地范围及具体规划要求"⟩
theorem rule_92bb440979f4_25 (e : Evidence) :
    review check_92bb440979f4_25 e = .missing ↔ gap check_92bb440979f4_25 e :=
  gap_iff check_92bb440979f4_25 e
example : tests check_92bb440979f4_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第九条（节选）　各市州、县（市、区）客运管理机构应当根据经济社会发展需要、公众出行需求和城市公共交通规划，合理设置公共汽车线路和站点，
依明示要求办理
-/
def check_92abd2f60118_9 : Rule := ⟨"各市州、县（市、区）客运管理机构", .instruction, "根据经济社会发展需要、公众出行需求和城市公共交通规划", "合理设置公共汽车线路和站点"⟩
theorem rule_92abd2f60118_9 (e : Evidence) :
    review check_92abd2f60118_9 e = .missing ↔ gap check_92abd2f60118_9 e :=
  gap_iff check_92abd2f60118_9 e
example : tests check_92abd2f60118_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省夜郎湖水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aeda6ff15b5
原文节选
第十三条（节选）　入湖河流上游相关区域的县级以上人民政府，应当按照有关法律、法规的规定，做好水污染防治和生态环境保护工作，
依明示要求办理
-/
def check_af61c35e1ea6_13 : Rule := ⟨"入湖河流上游相关区域的县级以上人民政府，", .instruction, "按照有关法律、法规的规定", "做好水污染防治和生态环境保护工作"⟩
theorem rule_af61c35e1ea6_13 (e : Evidence) :
    review check_af61c35e1ea6_13 e = .missing ↔ gap check_af61c35e1ea6_13 e :=
  gap_iff check_af61c35e1ea6_13 e
example : tests check_af61c35e1ea6_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第三十七条（节选）　县级以上人民政府应当根据国土空间规划和大数据发展应用规划，保障大数据项目建设用地；
依明示要求办理
-/
def check_825fbb2010b8_37 : Rule := ⟨"县级以上人民政府", .instruction, "根据国土空间规划和大数据发展应用规划", "保障大数据项目建设用地"⟩
theorem rule_825fbb2010b8_37 (e : Evidence) :
    review check_825fbb2010b8_37 e = .missing ↔ gap check_825fbb2010b8_37 e :=
  gap_iff check_825fbb2010b8_37 e
example : tests check_825fbb2010b8_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第四十六条（节选）　数据处理者开展数据处理活动，应当依照法律、法规的规定，建立健全全流程数据安全管理制度，
依明示要求办理
-/
def check_825fbb2010b8_46 : Rule := ⟨"数据处理者开展数据处理活动，", .instruction, "依照法律、法规的规定", "建立健全全流程数据安全管理制度"⟩
theorem rule_825fbb2010b8_46 (e : Evidence) :
    review check_825fbb2010b8_46 e = .missing ↔ gap check_825fbb2010b8_46 e :=
  gap_iff check_825fbb2010b8_46 e
example : tests check_825fbb2010b8_46 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第八条（节选）　省人民政府应当根据大数据发展应用总体规划，编制大数据安全保障规划；
依明示要求办理
-/
def check_a29264758ec6_8 : Rule := ⟨"省人民政府", .instruction, "根据大数据发展应用总体规划", "编制大数据安全保障规划"⟩
theorem rule_a29264758ec6_8 (e : Evidence) :
    review check_a29264758ec6_8 e = .missing ↔ gap check_a29264758ec6_8 e :=
  gap_iff check_a29264758ec6_8 e
example : tests check_a29264758ec6_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第六十二条（节选）　市场监管、住房城乡建设等行政主管部门应当根据各自职责，加强对建筑材料、装饰装修材料、家具等生产、销售、使用的监督管理，
依明示要求办理
-/
def check_af8aece8f9ad_62 : Rule := ⟨"市场监管、住房城乡建设等行政主管部门", .instruction, "根据各自职责", "加强对建筑材料、装饰装修材料、家具等生产、销售、使用的监督管理"⟩
theorem rule_af8aece8f9ad_62 (e : Evidence) :
    review check_af8aece8f9ad_62 e = .missing ↔ gap check_af8aece8f9ad_62 e :=
  gap_iff check_af8aece8f9ad_62 e
example : tests check_af8aece8f9ad_62 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文节选
第二十八条（节选）　教育、自然资源、住房城乡建设、卫生健康、市场监管、公安、应急管理等部门和消防救援机构应当按照各自职责，依法加强对幼儿园设立、规划、服务质量、建筑安全、安全保卫、公共卫生、食品安全、消防安全等行为的监督指导，
依明示要求办理
-/
def check_6a8eee119388_28 : Rule := ⟨"教育、自然资源、住房城乡建设、卫生健康、市场监管、公安、应急管理等部门和消防救援机构", .instruction, "按照各自职责", "依法加强对幼儿园设立、规划、服务质量、建筑安全、安全保卫、公共卫生、食品安全、消防安全等行为的监督指导"⟩
theorem rule_6a8eee119388_28 (e : Evidence) :
    review check_6a8eee119388_28 e = .missing ↔ gap check_6a8eee119388_28 e :=
  gap_iff check_6a8eee119388_28 e
example : tests check_6a8eee119388_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第三条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织及其他组织，应当按照各自职责，制定和落实保障妇女权益的各项制度和措施。
依明示要求办理
-/
def check_8c87335f528a_3 : Rule := ⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织及其他组织，", .instruction, "按照各自职责", "制定和落实保障妇女权益的各项制度和措施"⟩
theorem rule_8c87335f528a_3 (e : Evidence) :
    review check_8c87335f528a_3 e = .missing ↔ gap check_8c87335f528a_3 e :=
  gap_iff check_8c87335f528a_3 e
example : tests check_8c87335f528a_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第三十条（节选）　省、市州人民政府及其有关部门应当按照国家及省的规定，规范完善生育保险、生育津贴支付政策，
依明示要求办理
-/
def check_8c87335f528a_30 : Rule := ⟨"省、市州人民政府及其有关部门", .instruction, "按照国家及省的规定", "规范完善生育保险、生育津贴支付政策"⟩
theorem rule_8c87335f528a_30 (e : Evidence) :
    review check_8c87335f528a_30 e = .missing ↔ gap check_8c87335f528a_30 e :=
  gap_iff check_8c87335f528a_30 e
example : tests check_8c87335f528a_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
原文节选
第七条（节选）　上级财政应当依据国家有关规定，建立对民族自治地方的财政转移支付制度，
依明示要求办理
-/
def check_3c5c2a096c79_7 : Rule := ⟨"上级财政", .instruction, "依据国家有关规定", "建立对民族自治地方的财政转移支付制度"⟩
theorem rule_3c5c2a096c79_7 (e : Evidence) :
    review check_3c5c2a096c79_7 e = .missing ↔ gap check_3c5c2a096c79_7 e :=
  gap_iff check_3c5c2a096c79_7 e
example : tests check_3c5c2a096c79_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc68530cb8
原文节选
第二十二条（节选）　公共就业服务机构应当根据人民政府确定的就业工作目标任务和就业援助计划，宣传和落实就业扶持政策，
依明示要求办理
-/
def check_4517c8e3a9c4_22 : Rule := ⟨"公共就业服务机构", .instruction, "根据人民政府确定的就业工作目标任务和就业援助计划", "宣传和落实就业扶持政策"⟩
theorem rule_4517c8e3a9c4_22 (e : Evidence) :
    review check_4517c8e3a9c4_22 e = .missing ↔ gap check_4517c8e3a9c4_22 e :=
  gap_iff check_4517c8e3a9c4_22 e
example : tests check_4517c8e3a9c4_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第三十五条（节选）　县级以上总工会应当根据职工需求和社会保障状况实际，科学制定职工互助保障活动发展规划，
根据实际情况办理
-/
def check_43176c0f8570_35 : Rule := ⟨"县级以上总工会", .circumstance, "根据职工需求和社会保障状况实际", "科学制定职工互助保障活动发展规划"⟩
theorem rule_43176c0f8570_35 (e : Evidence) :
    review check_43176c0f8570_35 e = .missing ↔ gap check_43176c0f8570_35 e :=
  gap_iff check_43176c0f8570_35 e
example : tests check_43176c0f8570_35 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915a05b6a917b9
原文节选
第二十四条（节选）　应急管理、公安、交通运输、市场监管、税务、海关等部门应当根据应急慈善工作需要，提供车辆通行与调度、质量检验、免税手续办理、通关等便利条件，
根据实际情况办理
-/
def check_d6c709412b76_24 : Rule := ⟨"应急管理、公安、交通运输、市场监管、税务、海关等部门", .circumstance, "根据应急慈善工作需要", "提供车辆通行与调度、质量检验、免税手续办理、通关等便利条件"⟩
theorem rule_d6c709412b76_24 (e : Evidence) :
    review check_d6c709412b76_24 e = .missing ↔ gap check_d6c709412b76_24 e :=
  gap_iff check_d6c709412b76_24 e
example : tests check_d6c709412b76_24 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第三十一条（节选）　省人民政府大数据主管部门每年应当结合地方发展特色、政务协同要求、企业利用需求和公众生活需要，明确政府数据共享开放的重点内容，
结合特定情况办理
-/
def check_edf5d9e01731_31 : Rule := ⟨"省人民政府大数据主管部门每年", .consider, "结合地方发展特色、政务协同要求、企业利用需求和公众生活需要", "明确政府数据共享开放的重点内容"⟩
theorem rule_edf5d9e01731_31 (e : Evidence) :
    review check_edf5d9e01731_31 e = .missing ↔ gap check_edf5d9e01731_31 e :=
  gap_iff check_edf5d9e01731_31 e
example : tests check_edf5d9e01731_31 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第四十七条（节选）　旅游景区应当根据环境保护、旅游安全及服务质量等要求，确定旅游接待最高人数限额，
依明示要求办理
-/
def check_c368abf7ef45_47 : Rule := ⟨"旅游景区", .instruction, "根据环境保护、旅游安全及服务质量等要求", "确定旅游接待最高人数限额"⟩
theorem rule_c368abf7ef45_47 (e : Evidence) :
    review check_c368abf7ef45_47 e = .missing ↔ gap check_c368abf7ef45_47 e :=
  gap_iff check_c368abf7ef45_47 e
example : tests check_c368abf7ef45_47 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第二十五条（节选）　学校、幼儿园应当根据需要，制定应对自然灾害、事故灾难、公共卫生事件、校车安全等突发事件和意外伤害的预案，
根据实际情况办理
-/
def check_89d8fa268aac_25 : Rule := ⟨"学校、幼儿园", .circumstance, "根据需要", "制定应对自然灾害、事故灾难、公共卫生事件、校车安全等突发事件和意外伤害的预案"⟩
theorem rule_89d8fa268aac_25 (e : Evidence) :
    review check_89d8fa268aac_25 e = .missing ↔ gap check_89d8fa268aac_25 e :=
  gap_iff check_89d8fa268aac_25 e
example : tests check_89d8fa268aac_25 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第十四条（节选）　县级以上人民政府及其有关部门应当根据残疾人康复需求，建立残疾人康复机构，
根据实际情况办理
-/
def check_0cb752a9e8f6_14 : Rule := ⟨"县级以上人民政府及其有关部门", .circumstance, "根据残疾人康复需求", "建立残疾人康复机构"⟩
theorem rule_0cb752a9e8f6_14 (e : Evidence) :
    review check_0cb752a9e8f6_14 e = .missing ↔ gap check_0cb752a9e8f6_14 e :=
  gap_iff check_0cb752a9e8f6_14 e
example : tests check_0cb752a9e8f6_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b
原文节选
第十九条（节选）　乡、镇人民政府、街道办事处、村（居）民委员会、企业事业单位，应当根据气象灾害应急预案的要求，建立气象灾害应急响应机制；
依明示要求办理
-/
def check_4b4f544c5e69_19 : Rule := ⟨"乡、镇人民政府、街道办事处、村（居）民委员会、企业事业单位，", .instruction, "根据气象灾害应急预案的要求", "建立气象灾害应急响应机制"⟩
theorem rule_4b4f544c5e69_19 (e : Evidence) :
    review check_4b4f544c5e69_19 e = .missing ↔ gap check_4b4f544c5e69_19 e :=
  gap_iff check_4b4f544c5e69_19 e
example : tests check_4b4f544c5e69_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第三十七条（节选）　县级以上人民政府应当根据喀斯特地貌特征和水环境保护需要，建立完善水环境保护建设项目的负面清单制度，
根据实际情况办理
-/
def check_065fd24002b8_37 : Rule := ⟨"县级以上人民政府", .circumstance, "根据喀斯特地貌特征和水环境保护需要", "建立完善水环境保护建设项目的负面清单制度"⟩
theorem rule_065fd24002b8_37 (e : Evidence) :
    review check_065fd24002b8_37 e = .missing ↔ gap check_065fd24002b8_37 e :=
  gap_iff check_065fd24002b8_37 e
example : tests check_065fd24002b8_37 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fa50ff734c
原文节选
第三十二条（节选）　县级以上人民政府应当根据国家有关规定，采取财政、金融、科技、人才等方面的激励措施，
依明示要求办理
-/
def check_67148e06e594_32 : Rule := ⟨"县级以上人民政府", .instruction, "根据国家有关规定", "采取财政、金融、科技、人才等方面的激励措施"⟩
theorem rule_67148e06e594_32 (e : Evidence) :
    review check_67148e06e594_32 e = .missing ↔ gap check_67148e06e594_32 e :=
  gap_iff check_67148e06e594_32 e
example : tests check_67148e06e594_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第三十六条（节选）　人员密集场所应当按照有关消防安全标准和管理规定，加强消防安全管理。
依明示要求办理
-/
def check_662daf1c56b6_36 : Rule := ⟨"人员密集场所", .instruction, "按照有关消防安全标准和管理规定", "加强消防安全管理"⟩
theorem rule_662daf1c56b6_36 (e : Evidence) :
    review check_662daf1c56b6_36 e = .missing ↔ gap check_662daf1c56b6_36 e :=
  gap_iff check_662daf1c56b6_36 e
example : tests check_662daf1c56b6_36 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第十七条（节选）　县级以上人民政府应当结合本地实际，推广使用天然气、风能、太阳能、浅层地温能和生物质能等绿色能源，
结合特定情况办理
-/
def check_7dcdcdea39ef_17 : Rule := ⟨"县级以上人民政府", .consider, "结合本地实际", "推广使用天然气、风能、太阳能、浅层地温能和生物质能等绿色能源"⟩
theorem rule_7dcdcdea39ef_17 (e : Evidence) :
    review check_7dcdcdea39ef_17 e = .missing ↔ gap check_7dcdcdea39ef_17 e :=
  gap_iff check_7dcdcdea39ef_17 e
example : tests check_7dcdcdea39ef_17 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第四十九条（节选）　省、市州人民政府应当按照保护者受益、污染者（破坏者）赔偿、受益者补偿的原则，逐步建立健全生态保护补偿机制。
依明示要求办理
-/
def check_7dcdcdea39ef_49 : Rule := ⟨"省、市州人民政府", .instruction, "按照保护者受益、污染者（破坏者）赔偿、受益者补偿的原则", "逐步建立健全生态保护补偿机制"⟩
theorem rule_7dcdcdea39ef_49 (e : Evidence) :
    review check_7dcdcdea39ef_49 e = .missing ↔ gap check_7dcdcdea39ef_49 e :=
  gap_iff check_7dcdcdea39ef_49 e
example : tests check_7dcdcdea39ef_49 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文节选
第十二条（节选）　在社会科学普及周期间，各级人民政府、有关部门和单位应当结合实际，集中组织开展社会科学普及活动。
结合特定情况办理
-/
def check_fe6b11dfd193_12 : Rule := ⟨"在社会科学普及周期间，各级人民政府、有关部门和单位", .consider, "结合实际", "集中组织开展社会科学普及活动"⟩
theorem rule_fe6b11dfd193_12 (e : Evidence) :
    review check_fe6b11dfd193_12 e = .missing ↔ gap check_fe6b11dfd193_12 e :=
  gap_iff check_fe6b11dfd193_12 e
example : tests check_fe6b11dfd193_12 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文节选
第十四条（节选）　工会、共青团、妇联、科协、文联、残联等应当结合各自工作对象的特点，组织开展社会科学普及活动。
结合特定情况办理
-/
def check_fe6b11dfd193_14 : Rule := ⟨"工会、共青团、妇联、科协、文联、残联等", .consider, "结合各自工作对象的特点", "组织开展社会科学普及活动"⟩
theorem rule_fe6b11dfd193_14 (e : Evidence) :
    review check_fe6b11dfd193_14 e = .missing ↔ gap check_fe6b11dfd193_14 e :=
  gap_iff check_fe6b11dfd193_14 e
example : tests check_fe6b11dfd193_14 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第十七条（节选）　城市街道办事处、乡镇人民政府应当根据本辖区内社区戒毒、社区康复人员的分布情况，建立戒毒治疗、心理干预、帮扶救助、监督管理机制，
根据实际情况办理
-/
def check_e776f1680922_17 : Rule := ⟨"城市街道办事处、乡镇人民政府", .circumstance, "根据本辖区内社区戒毒、社区康复人员的分布情况", "建立戒毒治疗、心理干预、帮扶救助、监督管理机制"⟩
theorem rule_e776f1680922_17 (e : Evidence) :
    review check_e776f1680922_17 e = .missing ↔ gap check_e776f1680922_17 e :=
  gap_iff check_e776f1680922_17 e
example : tests check_e776f1680922_17 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197778af25834b4
原文节选
第九条（节选）　科学技术、教育、财政、国有资产监督管理等部门应当按照各自职责，支持科学技术研究开发机构、高等学校等单位的职务科技成果资产单列管理，
依明示要求办理
-/
def check_48c96caf5639_9 : Rule := ⟨"科学技术、教育、财政、国有资产监督管理等部门", .instruction, "按照各自职责", "支持科学技术研究开发机构、高等学校等单位的职务科技成果资产单列管理"⟩
theorem rule_48c96caf5639_9 (e : Evidence) :
    review check_48c96caf5639_9 e = .missing ↔ gap check_48c96caf5639_9 e :=
  gap_iff check_48c96caf5639_9 e
example : tests check_48c96caf5639_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第九条（节选）　城市绿化规划应当根据城市发展需要，合理安排同城市人口和城市面积相适应的绿化用地，
根据实际情况办理
-/
def check_e9f8a6ff89a5_9 : Rule := ⟨"城市绿化规划", .circumstance, "根据城市发展需要", "合理安排同城市人口和城市面积相适应的绿化用地"⟩
theorem rule_e9f8a6ff89a5_9 (e : Evidence) :
    review check_e9f8a6ff89a5_9 e = .missing ↔ gap check_e9f8a6ff89a5_9 e :=
  gap_iff check_e9f8a6ff89a5_9 e
example : tests check_e9f8a6ff89a5_9 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第二十八条（节选）　省人民政府及其有关部门应当按照政府引导、行业指导、诚信为本、质量优良、企业主体、共建共享的原则，建立茶叶品牌发展、推介、保护和利用的运行机制；
依明示要求办理
-/
def check_4d625032bfb3_28 : Rule := ⟨"省人民政府及其有关部门", .instruction, "按照政府引导、行业指导、诚信为本、质量优良、企业主体、共建共享的原则", "建立茶叶品牌发展、推介、保护和利用的运行机制"⟩
theorem rule_4d625032bfb3_28 (e : Evidence) :
    review check_4d625032bfb3_28 e = .missing ↔ gap check_4d625032bfb3_28 e :=
  gap_iff check_4d625032bfb3_28 e
example : tests check_4d625032bfb3_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第二十九条（节选）　赤水河流域县级以上人民政府农业农村主管部门应当根据流域内农业生产需要，加大科技投入，
根据实际情况办理
-/
def check_346715be7abf_29 : Rule := ⟨"赤水河流域县级以上人民政府农业农村主管部门", .circumstance, "根据流域内农业生产需要", "加大科技投入"⟩
theorem rule_346715be7abf_29 (e : Evidence) :
    review check_346715be7abf_29 e = .missing ↔ gap check_346715be7abf_29 e :=
  gap_iff check_346715be7abf_29 e
example : tests check_346715be7abf_29 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《贵州省赤水河流域酱香型白酒生产环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae3f52c1506
原文节选
第十一条（节选）　赤水河流域市、县人民政府自然资源主管部门应当依据国土空间总体规划，落实赤水河流域酱香型白酒产区保护规划的管控要求，
依明示要求办理
-/
def check_8d2333d41077_11 : Rule := ⟨"赤水河流域市、县人民政府自然资源主管部门", .instruction, "依据国土空间总体规划", "落实赤水河流域酱香型白酒产区保护规划的管控要求"⟩
theorem rule_8d2333d41077_11 (e : Evidence) :
    review check_8d2333d41077_11 e = .missing ↔ gap check_8d2333d41077_11 e :=
  gap_iff check_8d2333d41077_11 e
example : tests check_8d2333d41077_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
