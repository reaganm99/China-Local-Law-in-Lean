import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文节选
第八条（节选）　金坛区文物行政部门、三星村遗址保护机构应当加强对社会公众参与的指导和支持。
加强工作
-/
def check_2b711e4313dd_8 : Rule := ⟨"金坛区文物行政部门、三星村遗址保护机构", .strengthen, "对社会公众参与的指导和支持"⟩
theorem rule_2b711e4313dd_8 (e : Evidence) :
    review check_2b711e4313dd_8 e = .missing ↔ gap check_2b711e4313dd_8 e :=
  gap_iff check_2b711e4313dd_8 e
example : tests check_2b711e4313dd_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文节选
第二十二条（节选）　金坛区文物行政部门应当加强对三星村遗址状况的监测；
加强工作
-/
def check_2b711e4313dd_22 : Rule := ⟨"金坛区文物行政部门", .strengthen, "对三星村遗址状况的监测"⟩
theorem rule_2b711e4313dd_22 (e : Evidence) :
    review check_2b711e4313dd_22 e = .missing ↔ gap check_2b711e4313dd_22 e :=
  gap_iff check_2b711e4313dd_22 e
example : tests check_2b711e4313dd_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强对物业管理工作的组织领导，
加强工作
-/
def check_b8e68550ffb2_4 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对物业管理工作的组织领导"⟩
theorem rule_b8e68550ffb2_4 (e : Evidence) :
    review check_b8e68550ffb2_4 e = .missing ↔ gap check_b8e68550ffb2_4 e :=
  gap_iff check_b8e68550ffb2_4 e
example : tests check_b8e68550ffb2_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第五十四条（节选）　物业服务企业应当加强对物业管理区域装饰装修活动的巡查，
加强工作
-/
def check_b8e68550ffb2_54 : Rule := ⟨"物业服务企业", .strengthen, "对物业管理区域装饰装修活动的巡查"⟩
theorem rule_b8e68550ffb2_54 (e : Evidence) :
    review check_b8e68550ffb2_54 e = .missing ↔ gap check_b8e68550ffb2_54 e :=
  gap_iff check_b8e68550ffb2_54 e
example : tests check_b8e68550ffb2_54 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第五条（节选）　市、县级市（区）人民政府应当加强对促进智能制造发展工作的领导，
加强工作
-/
def check_d736eb92c986_5 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对促进智能制造发展工作的领导"⟩
theorem rule_d736eb92c986_5 (e : Evidence) :
    review check_d736eb92c986_5 e = .missing ↔ gap check_d736eb92c986_5 e :=
  gap_iff check_d736eb92c986_5 e
example : tests check_d736eb92c986_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第十二条（节选）　市、县级市（区）人民政府以及有关部门和单位应当开展智能制造相关宣传、教育和培训。
开展活动
-/
def check_d736eb92c986_12 : Rule := ⟨"市、县级市（区）人民政府以及有关部门和单位", .conduct, "智能制造相关宣传、教育和培训"⟩
theorem rule_d736eb92c986_12 (e : Evidence) :
    review check_d736eb92c986_12 e = .missing ↔ gap check_d736eb92c986_12 e :=
  gap_iff check_d736eb92c986_12 e
example : tests check_d736eb92c986_12 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第二十九条（节选）　工业和信息化、市场监督管理等部门应当加强智能制造标准相关的指导、宣传和推广。
加强工作
-/
def check_d736eb92c986_29 : Rule := ⟨"工业和信息化、市场监督管理等部门", .strengthen, "智能制造标准相关的指导、宣传和推广"⟩
theorem rule_d736eb92c986_29 (e : Evidence) :
    review check_d736eb92c986_29 e = .missing ↔ gap check_d736eb92c986_29 e :=
  gap_iff check_d736eb92c986_29 e
example : tests check_d736eb92c986_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f39a6b8d0d95
原文节选
第四十一条（节选）　市、县级市（区）人民政府及其有关部门应当实施政务服务标准化、智能化、便利化，
实施事项
-/
def check_d736eb92c986_41 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", .implement, "政务服务标准化、智能化、便利化"⟩
theorem rule_d736eb92c986_41 (e : Evidence) :
    review check_d736eb92c986_41 e = .missing ↔ gap check_d736eb92c986_41 e :=
  gap_iff check_d736eb92c986_41 e
example : tests check_d736eb92c986_41 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强对儿童友好城市建设工作的领导，
加强工作
-/
def check_d3c245e3de8e_4 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对儿童友好城市建设工作的领导"⟩
theorem rule_d3c245e3de8e_4 (e : Evidence) :
    review check_d3c245e3de8e_4 e = .missing ↔ gap check_d3c245e3de8e_4 e :=
  gap_iff check_d3c245e3de8e_4 e
example : tests check_d3c245e3de8e_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第十条（节选）　市、县级市人民政府负责妇女儿童工作的机构应当组织发展改革、自然资源和规划、住房城乡建设等部门，
组织活动
-/
def check_d3c245e3de8e_10 : Rule := ⟨"市、县级市人民政府负责妇女儿童工作的机构", .organize, "发展改革、自然资源和规划、住房城乡建设等部门"⟩
theorem rule_d3c245e3de8e_10 (e : Evidence) :
    review check_d3c245e3de8e_10 e = .missing ↔ gap check_d3c245e3de8e_10 e :=
  gap_iff check_d3c245e3de8e_10 e
example : tests check_d3c245e3de8e_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第四十三条（节选）　市、县级市（区）人民政府应当加强对儿童友好城市建设工作的监督检查，
加强工作
-/
def check_d3c245e3de8e_43 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对儿童友好城市建设工作的监督检查"⟩
theorem rule_d3c245e3de8e_43 (e : Evidence) :
    review check_d3c245e3de8e_43 e = .missing ↔ gap check_d3c245e3de8e_43 e :=
  gap_iff check_d3c245e3de8e_43 e
example : tests check_d3c245e3de8e_43 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第五条（节选）　市、县级市（区）人民政府应当加强对公共汽车客运工作的组织领导，
加强工作
-/
def check_f610e5a9c0ba_5 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对公共汽车客运工作的组织领导"⟩
theorem rule_f610e5a9c0ba_5 (e : Evidence) :
    review check_f610e5a9c0ba_5 e = .missing ↔ gap check_f610e5a9c0ba_5 e :=
  gap_iff check_f610e5a9c0ba_5 e
example : tests check_f610e5a9c0ba_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第六条（节选）　市、县级市（区）人民政府应当加强对劳动教育工作的领导，
加强工作
-/
def check_7164a3c0e01f_6 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对劳动教育工作的领导"⟩
theorem rule_7164a3c0e01f_6 (e : Evidence) :
    review check_7164a3c0e01f_6 e = .missing ↔ gap check_7164a3c0e01f_6 e :=
  gap_iff check_7164a3c0e01f_6 e
example : tests check_7164a3c0e01f_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强对地下管线管理工作的组织领导，
加强工作
-/
def check_365cc74902ec_4 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对地下管线管理工作的组织领导"⟩
theorem rule_365cc74902ec_4 (e : Evidence) :
    review check_365cc74902ec_4 e = .missing ↔ gap check_365cc74902ec_4 e :=
  gap_iff check_365cc74902ec_4 e
example : tests check_365cc74902ec_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412ef2232169
原文节选
第二十九条（节选）　市、县级市（区）人民政府应当组织住房城乡建设、道路主管部门和管线行业主管部门，
组织活动
-/
def check_365cc74902ec_29 : Rule := ⟨"市、县级市（区）人民政府", .organize, "住房城乡建设、道路主管部门和管线行业主管部门"⟩
theorem rule_365cc74902ec_29 (e : Evidence) :
    review check_365cc74902ec_29 e = .missing ↔ gap check_365cc74902ec_29 e :=
  gap_iff check_365cc74902ec_29 e
example : tests check_365cc74902ec_29 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第五条（节选）　市、县级市（区）人民政府应当加强对居家养老服务工作的组织领导，
加强工作
-/
def check_6849e1409f67_5 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对居家养老服务工作的组织领导"⟩
theorem rule_6849e1409f67_5 (e : Evidence) :
    review check_6849e1409f67_5 e = .missing ↔ gap check_6849e1409f67_5 e :=
  gap_iff check_6849e1409f67_5 e
example : tests check_6849e1409f67_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第三十六条（节选）　市、县级市（区）人民政府应当组织开展居家老年人能力综合评估工作，
组织开展活动
-/
def check_6849e1409f67_36 : Rule := ⟨"市、县级市（区）人民政府", .organizeConduct, "居家老年人能力综合评估工作"⟩
theorem rule_6849e1409f67_36 (e : Evidence) :
    review check_6849e1409f67_36 e = .missing ↔ gap check_6849e1409f67_36 e :=
  gap_iff check_6849e1409f67_36 e
example : tests check_6849e1409f67_36 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第十四条（节选）　消防救援部门和其他有关部门应当加强对公共消防设施建设管理情况的监督，
加强工作
-/
def check_245a87d91a38_14 : Rule := ⟨"消防救援部门和其他有关部门", .strengthen, "对公共消防设施建设管理情况的监督"⟩
theorem rule_245a87d91a38_14 (e : Evidence) :
    review check_245a87d91a38_14 e = .missing ↔ gap check_245a87d91a38_14 e :=
  gap_iff check_245a87d91a38_14 e
example : tests check_245a87d91a38_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第三十一条（节选）　消防救援部门应当加强对微型消防站建设的指导。
加强工作
-/
def check_245a87d91a38_31 : Rule := ⟨"消防救援部门", .strengthen, "对微型消防站建设的指导"⟩
theorem rule_245a87d91a38_31 (e : Evidence) :
    review check_245a87d91a38_31 e = .missing ↔ gap check_245a87d91a38_31 e :=
  gap_iff check_245a87d91a38_31 e
example : tests check_245a87d91a38_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强对新能源产业促进工作的领导，
加强工作
-/
def check_5e1a84009411_4 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对新能源产业促进工作的领导"⟩
theorem rule_5e1a84009411_4 (e : Evidence) :
    review check_5e1a84009411_4 e = .missing ↔ gap check_5e1a84009411_4 e :=
  gap_iff check_5e1a84009411_4 e
example : tests check_5e1a84009411_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第十七条（节选）　市、县级市（区）人民政府及其有关部门应当实施新能源产业绿色制造工程，
实施事项
-/
def check_5e1a84009411_17 : Rule := ⟨"市、县级市（区）人民政府及其有关部门", .implement, "新能源产业绿色制造工程"⟩
theorem rule_5e1a84009411_17 (e : Evidence) :
    review check_5e1a84009411_17 e = .missing ↔ gap check_5e1a84009411_17 e :=
  gap_iff check_5e1a84009411_17 e
example : tests check_5e1a84009411_17 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第五十条（节选）　市、县级市（区）人民政府应当加强企业家培养工作，
加强工作
-/
def check_5e1a84009411_50 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "企业家培养工作"⟩
theorem rule_5e1a84009411_50 (e : Evidence) :
    review check_5e1a84009411_50 e = .missing ↔ gap check_5e1a84009411_50 e :=
  gap_iff check_5e1a84009411_50 e
example : tests check_5e1a84009411_50 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第五十二条（节选）　司法行政部门应当加强公共法律服务建设，
加强工作
-/
def check_5e1a84009411_52 : Rule := ⟨"司法行政部门", .strengthen, "公共法律服务建设"⟩
theorem rule_5e1a84009411_52 (e : Evidence) :
    review check_5e1a84009411_52 e = .missing ↔ gap check_5e1a84009411_52 e :=
  gap_iff check_5e1a84009411_52 e
example : tests check_5e1a84009411_52 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第六条（节选）　旅游行业组织应当加强行业自律，
加强工作
-/
def check_e3a47bcb1548_6 : Rule := ⟨"旅游行业组织", .strengthen, "行业自律"⟩
theorem rule_e3a47bcb1548_6 (e : Evidence) :
    review check_e3a47bcb1548_6 e = .missing ↔ gap check_e3a47bcb1548_6 e :=
  gap_iff check_e3a47bcb1548_6 e
example : tests check_e3a47bcb1548_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第二十九条（节选）　市、辖市（区）人民政府应当组织发展改革、工业和信息化、自然资源和规划、住房和城乡建设、城市管理、交通运输、水利、商务、文化旅游等有关部门，
组织活动
-/
def check_e3a47bcb1548_29 : Rule := ⟨"市、辖市（区）人民政府", .organize, "发展改革、工业和信息化、自然资源和规划、住房和城乡建设、城市管理、交通运输、水利、商务、文化旅游等有关部门"⟩
theorem rule_e3a47bcb1548_29 (e : Evidence) :
    review check_e3a47bcb1548_29 e = .missing ↔ gap check_e3a47bcb1548_29 e :=
  gap_iff check_e3a47bcb1548_29 e
example : tests check_e3a47bcb1548_29 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第十四条（节选）　市、县级市（区）人民政府应当组织住房城乡建设、水行政、农业农村、生态环境等部门，
组织活动
-/
def check_16696d088346_14 : Rule := ⟨"市、县级市（区）人民政府", .organize, "住房城乡建设、水行政、农业农村、生态环境等部门"⟩
theorem rule_16696d088346_14 (e : Evidence) :
    review check_16696d088346_14 e = .missing ↔ gap check_16696d088346_14 e :=
  gap_iff check_16696d088346_14 e
example : tests check_16696d088346_14 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第二十七条（节选）　市人民政府应当组织相关部门全面治理中国大运河（常州段）河道，
组织活动
-/
def check_16696d088346_27 : Rule := ⟨"市人民政府", .organize, "相关部门全面治理中国大运河（常州段）河道"⟩
theorem rule_16696d088346_27 (e : Evidence) :
    review check_16696d088346_27 e = .missing ↔ gap check_16696d088346_27 e :=
  gap_iff check_16696d088346_27 e
example : tests check_16696d088346_27 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第五十三条（节选）　市、县级市（区）人民政府应当加强跨市、跨县级市（区）水域的水生态环境保护协作，
加强工作
-/
def check_16696d088346_53 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "跨市、跨县级市（区）水域的水生态环境保护协作"⟩
theorem rule_16696d088346_53 (e : Evidence) :
    review check_16696d088346_53 e = .missing ↔ gap check_16696d088346_53 e :=
  gap_iff check_16696d088346_53 e
example : tests check_16696d088346_53 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强对河道保护管理工作的领导，
加强工作
-/
def check_9009cfd5370c_4 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对河道保护管理工作的领导"⟩
theorem rule_9009cfd5370c_4 (e : Evidence) :
    review check_9009cfd5370c_4 e = .missing ↔ gap check_9009cfd5370c_4 e :=
  gap_iff check_9009cfd5370c_4 e
example : tests check_9009cfd5370c_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第十七条（节选）　市、县级市（区）人民政府应当加强水网建设，
加强工作
-/
def check_9009cfd5370c_17 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "水网建设"⟩
theorem rule_9009cfd5370c_17 (e : Evidence) :
    review check_9009cfd5370c_17 e = .missing ↔ gap check_9009cfd5370c_17 e :=
  gap_iff check_9009cfd5370c_17 e
example : tests check_9009cfd5370c_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca41753ef55bb
原文节选
第三十二条（节选）　市、县级市（区）人民政府及其相关部门应当加强涉河历史文化遗产的保护，
加强工作
-/
def check_9009cfd5370c_32 : Rule := ⟨"市、县级市（区）人民政府及其相关部门", .strengthen, "涉河历史文化遗产的保护"⟩
theorem rule_9009cfd5370c_32 (e : Evidence) :
    review check_9009cfd5370c_32 e = .missing ↔ gap check_9009cfd5370c_32 e :=
  gap_iff check_9009cfd5370c_32 e
example : tests check_9009cfd5370c_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第四十条（节选）　市、县级市（区）人民政府及有关部门应当加强生活垃圾分类的宣传教育，
加强工作
-/
def check_677d81819e91_40 : Rule := ⟨"市、县级市（区）人民政府及有关部门", .strengthen, "生活垃圾分类的宣传教育"⟩
theorem rule_677d81819e91_40 (e : Evidence) :
    review check_677d81819e91_40 e = .missing ↔ gap check_677d81819e91_40 e :=
  gap_iff check_677d81819e91_40 e
example : tests check_677d81819e91_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第四条（节选）　市、辖市（区）人民政府应当加强对本行政区域内电梯安全管理工作的领导，
加强工作
-/
def check_31a59af7b458_4 : Rule := ⟨"市、辖市（区）人民政府", .strengthen, "对本行政区域内电梯安全管理工作的领导"⟩
theorem rule_31a59af7b458_4 (e : Evidence) :
    review check_31a59af7b458_4 e = .missing ↔ gap check_31a59af7b458_4 e :=
  gap_iff check_31a59af7b458_4 e
example : tests check_31a59af7b458_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第四条（节选）　市、县级市（区）人民政府应当加强对科技创新工作的组织和管理，
加强工作
-/
def check_b13862ed2e0b_4 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "对科技创新工作的组织和管理"⟩
theorem rule_b13862ed2e0b_4 (e : Evidence) :
    review check_b13862ed2e0b_4 e = .missing ↔ gap check_b13862ed2e0b_4 e :=
  gap_iff check_b13862ed2e0b_4 e
example : tests check_b13862ed2e0b_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第四十九条（节选）　市、县级市（区）人民政府应当加强中外合作创新园区建设，
加强工作
-/
def check_b13862ed2e0b_49 : Rule := ⟨"市、县级市（区）人民政府", .strengthen, "中外合作创新园区建设"⟩
theorem rule_b13862ed2e0b_49 (e : Evidence) :
    review check_b13862ed2e0b_49 e = .missing ↔ gap check_b13862ed2e0b_49 e :=
  gap_iff check_b13862ed2e0b_49 e
example : tests check_b13862ed2e0b_49 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第四十四条（节选）　公安机关交通管理部门应当加强道路交通安全执法的监督检查，
加强工作
-/
def check_924585373bff_44 : Rule := ⟨"公安机关交通管理部门", .strengthen, "道路交通安全执法的监督检查"⟩
theorem rule_924585373bff_44 (e : Evidence) :
    review check_924585373bff_44 e = .missing ↔ gap check_924585373bff_44 e :=
  gap_iff check_924585373bff_44 e
example : tests check_924585373bff_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第四十六条（节选）　公安机关交通管理、城市管理等主管部门应当加强支路、街巷和临街建筑退红线区域内的停车管理，
加强工作
-/
def check_924585373bff_46 : Rule := ⟨"公安机关交通管理、城市管理等主管部门", .strengthen, "支路、街巷和临街建筑退红线区域内的停车管理"⟩
theorem rule_924585373bff_46 (e : Evidence) :
    review check_924585373bff_46 e = .missing ↔ gap check_924585373bff_46 e :=
  gap_iff check_924585373bff_46 e
example : tests check_924585373bff_46 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
