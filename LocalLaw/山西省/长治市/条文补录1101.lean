import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第十九条（节选）　市、县（区）人民政府应当建立困难老年人精准识别和动态管理机制，保障其依法享有基本养老服务。
并列两项任务
-/
def check_2a31c16b0e0b_19 : Rule := ⟨"市、县（区）人民政府", "建立困难老年人精准识别和动态管理机制", "保障其依法享有基本养老服务", []⟩
theorem rule_2a31c16b0e0b_19 (x : Record) :
    review check_2a31c16b0e0b_19 x = .missing ↔ gap check_2a31c16b0e0b_19 x :=
  missing_iff check_2a31c16b0e0b_19 x
example : tests check_2a31c16b0e0b_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第四十五条（节选）　市、县（区）人民政府应当统筹推进人工智能等新型基础设施在养老服务领域的应用，建设覆盖城乡的智慧养老服务网络。
并列两项任务
-/
def check_2a31c16b0e0b_45 : Rule := ⟨"市、县（区）人民政府", "统筹推进人工智能等新型基础设施在养老服务领域的应用", "建设覆盖城乡的智慧养老服务网络", []⟩
theorem rule_2a31c16b0e0b_45 (x : Record) :
    review check_2a31c16b0e0b_45 x = .missing ↔ gap check_2a31c16b0e0b_45 x :=
  missing_iff check_2a31c16b0e0b_45 x
example : tests check_2a31c16b0e0b_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第四十六条（节选）　市、县（区）人民政府应当健全养老服务人才引进、培养、管理使用、岗位晋升、激励评价机制，提高养老服务人员专业化水平。
并列两项任务
-/
def check_2a31c16b0e0b_46 : Rule := ⟨"市、县（区）人民政府", "健全养老服务人才引进、培养、管理使用、岗位晋升、激励评价机制", "提高养老服务人员专业化水平", []⟩
theorem rule_2a31c16b0e0b_46 (x : Record) :
    review check_2a31c16b0e0b_46 x = .missing ↔ gap check_2a31c16b0e0b_46 x :=
  missing_iff check_2a31c16b0e0b_46 x
example : tests check_2a31c16b0e0b_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第五十一条（节选）　市、县（区）人民政府应当建立健全养老服务综合监管制度，明确各部门监管职责，完善协同监管机制，加强养老服务事中事后监管，依法维护老年人合法权益。
并列五项任务
-/
def check_2a31c16b0e0b_51 : Rule := ⟨"市、县（区）人民政府", "建立健全养老服务综合监管制度", "明确各部门监管职责", ["完善协同监管机制", "加强养老服务事中事后监管", "依法维护老年人合法权益"]⟩
theorem rule_2a31c16b0e0b_51 (x : Record) :
    review check_2a31c16b0e0b_51 x = .missing ↔ gap check_2a31c16b0e0b_51 x :=
  missing_iff check_2a31c16b0e0b_51 x
example : tests check_2a31c16b0e0b_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长治市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018147a21f142c5f
原文节选
第十七条（节选）　市、县人民政府应当建立国家湿地公园生态补水协调机制，保障国家湿地公园基本生态用水需求,维护湿地的生态功能。
并列两项任务
-/
def check_812771473c87_17 : Rule := ⟨"市、县人民政府", "建立国家湿地公园生态补水协调机制", "保障国家湿地公园基本生态用水需求,维护湿地的生态功能", []⟩
theorem rule_812771473c87_17 (x : Record) :
    review check_812771473c87_17 x = .missing ↔ gap check_812771473c87_17 x :=
  missing_iff check_812771473c87_17 x
example : tests check_812771473c87_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第四十四条（节选）　有关部门应当建立健全联合执法机制，开展联合执法和重点整治。
并列两项任务
-/
def check_44829883b391_44 : Rule := ⟨"有关部门", "建立健全联合执法机制", "开展联合执法和重点整治", []⟩
theorem rule_44829883b391_44 (x : Record) :
    review check_44829883b391_44 x = .missing ↔ gap check_44829883b391_44 x :=
  missing_iff check_44829883b391_44 x
example : tests check_44829883b391_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长治市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
原文节选
第七条（节选）　市、县（区）人民政府应当建立多元化海绵城市建设投融资机制，鼓励吸引社会资本参与海绵城市建设和管理。
并列两项任务
-/
def check_f0ec535b201b_7 : Rule := ⟨"市、县（区）人民政府", "建立多元化海绵城市建设投融资机制", "鼓励吸引社会资本参与海绵城市建设和管理", []⟩
theorem rule_f0ec535b201b_7 (x : Record) :
    review check_f0ec535b201b_7 x = .missing ↔ gap check_f0ec535b201b_7 x :=
  missing_iff check_f0ec535b201b_7 x
example : tests check_f0ec535b201b_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第八条（节选）　市、县（区）人民政府应当建立流域生态修复与保护多元化投融资机制，引导社会资本参与流域生态修复与保护工作。
并列两项任务
-/
def check_c4f8107887d8_8 : Rule := ⟨"市、县（区）人民政府", "建立流域生态修复与保护多元化投融资机制", "引导社会资本参与流域生态修复与保护工作", []⟩
theorem rule_c4f8107887d8_8 (x : Record) :
    review check_c4f8107887d8_8 x = .missing ↔ gap check_c4f8107887d8_8 x :=
  missing_iff check_c4f8107887d8_8 x
example : tests check_c4f8107887d8_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第四十三条（节选）　市、县（区）人民政府应当完善流域生态环境监测体系，健全流域生态环境调查和资源环境承载能力预警机制，实行流域生态环境保护数据信息共享，保障流域生态环境监测和调查评价所需经费。
并列四项任务
-/
def check_c4f8107887d8_43 : Rule := ⟨"市、县（区）人民政府", "完善流域生态环境监测体系", "健全流域生态环境调查和资源环境承载能力预警机制", ["实行流域生态环境保护数据信息共享", "保障流域生态环境监测和调查评价所需经费"]⟩
theorem rule_c4f8107887d8_43 (x : Record) :
    review check_c4f8107887d8_43 x = .missing ↔ gap check_c4f8107887d8_43 x :=
  missing_iff check_c4f8107887d8_43 x
example : tests check_c4f8107887d8_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长治市漳泽湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831bfe2125016
原文节选
第六条（节选）　市、县级人民政府应当构建多元化投融资机制，鼓励引导社会资本参与漳泽湖生态保护与修复的建设和运营。
并列两项任务
-/
def check_a782ba9ca328_6 : Rule := ⟨"市、县级人民政府", "构建多元化投融资机制", "鼓励引导社会资本参与漳泽湖生态保护与修复的建设和运营", []⟩
theorem rule_a782ba9ca328_6 (x : Record) :
    review check_a782ba9ca328_6 x = .missing ↔ gap check_a782ba9ca328_6 x :=
  missing_iff check_a782ba9ca328_6 x
example : tests check_a782ba9ca328_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长治市漳泽湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831bfe2125016
原文节选
第十六条（节选）　市、县级人民政府应当加大对漳泽湖保护区内的城镇排水与污水处理设施建设和维护的投入，加强排水与污水处理设施建设，实行雨水、污水分流。
并列三项任务
-/
def check_a782ba9ca328_16 : Rule := ⟨"市、县级人民政府", "加大对漳泽湖保护区内的城镇排水与污水处理设施建设和维护的投入", "加强排水与污水处理设施建设", ["实行雨水、污水分流"]⟩
theorem rule_a782ba9ca328_16 (x : Record) :
    review check_a782ba9ca328_16 x = .missing ↔ gap check_a782ba9ca328_16 x :=
  missing_iff check_a782ba9ca328_16 x
example : tests check_a782ba9ca328_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第七条（节选）　市人民政府应当制定全市生活垃圾分类管理实施方案，明确各职能部门在生活垃圾分类管理工作中的具体分工与职责。
并列两项任务
-/
def check_49cfae28f287_7 : Rule := ⟨"市人民政府", "制定全市生活垃圾分类管理实施方案", "明确各职能部门在生活垃圾分类管理工作中的具体分工与职责", []⟩
theorem rule_49cfae28f287_7 (x : Record) :
    review check_49cfae28f287_7 x = .missing ↔ gap check_49cfae28f287_7 x :=
  missing_iff check_49cfae28f287_7 x
example : tests check_49cfae28f287_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第十三条（节选）　工会、共青团、妇联等组织应当发挥各自优势，组织开展生活垃圾源头减量和分类的宣传动员，推动全社会共同参与生活垃圾源头减量和分类投放。
并列三项任务
-/
def check_49cfae28f287_13 : Rule := ⟨"工会、共青团、妇联等组织", "发挥各自优势", "组织开展生活垃圾源头减量和分类的宣传动员", ["推动全社会共同参与生活垃圾源头减量和分类投放"]⟩
theorem rule_49cfae28f287_13 (x : Record) :
    review check_49cfae28f287_13 x = .missing ↔ gap check_49cfae28f287_13 x :=
  missing_iff check_49cfae28f287_13 x
example : tests check_49cfae28f287_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第二十三条（节选）　市、县（区）人民政府应当建立涵盖生产、流通、消费等领域的各类生活垃圾源头减量工作机制，鼓励单位和个人在生产、生活中减少生活垃圾的产生。
并列两项任务
-/
def check_49cfae28f287_23 : Rule := ⟨"市、县（区）人民政府", "建立涵盖生产、流通、消费等领域的各类生活垃圾源头减量工作机制", "鼓励单位和个人在生产、生活中减少生活垃圾的产生", []⟩
theorem rule_49cfae28f287_23 (x : Record) :
    review check_49cfae28f287_23 x = .missing ↔ gap check_49cfae28f287_23 x :=
  missing_iff check_49cfae28f287_23 x
example : tests check_49cfae28f287_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第二十七条（节选）　市、县（区）人民政府应当加大扶持力度，采取措施加强对农副产品产地、集贸市场和超市等的管理，引导净菜上市、洁净农副产品进城。
并列三项任务
-/
def check_49cfae28f287_27 : Rule := ⟨"市、县（区）人民政府", "加大扶持力度", "采取措施加强对农副产品产地、集贸市场和超市等的管理", ["引导净菜上市、洁净农副产品进城"]⟩
theorem rule_49cfae28f287_27 (x : Record) :
    review check_49cfae28f287_27 x = .missing ↔ gap check_49cfae28f287_27 x :=
  missing_iff check_49cfae28f287_27 x
example : tests check_49cfae28f287_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第二十五条（节选）　市、县（区）见义勇为主管机构应当建立健全对见义勇为人员的回访制度和长期跟踪服务制度，协调有关部门落实对见义勇为人员的各项待遇。
并列两项任务
-/
def check_510a1c28f8af_25 : Rule := ⟨"市、县（区）见义勇为主管机构", "建立健全对见义勇为人员的回访制度和长期跟踪服务制度", "协调有关部门落实对见义勇为人员的各项待遇", []⟩
theorem rule_510a1c28f8af_25 (x : Record) :
    review check_510a1c28f8af_25 x = .missing ↔ gap check_510a1c28f8af_25 x :=
  missing_iff check_510a1c28f8af_25 x
example : tests check_510a1c28f8af_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
