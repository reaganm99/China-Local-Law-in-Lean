import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文节选
第四条（节选）　市和县（市）、区人民政府管理专利工作的部门负责本行政区域内的专利管理。
直接负责事项
-/
def check_459260f1d5f9_4 : Rule := ⟨.direct, "市和县（市）、区人民政府管理专利工作的部门", "本行政区域内的专利管理"⟩
theorem rule_459260f1d5f9_4 (x : Record) :
    assess check_459260f1d5f9_4 x = .missing ↔
      x.inScope check_459260f1d5f9_4.office check_459260f1d5f9_4.matter = .yes ∧
      allocation check_459260f1d5f9_4 x = .yes ∧ x.performed check_459260f1d5f9_4.office check_459260f1d5f9_4.matter = .no :=
  missing_iff _ _
example : tests check_459260f1d5f9_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文节选
第二十四条（节选）　市管理专利工作的部门负责查处本市行政区域内假冒他人专利行为和冒充专利行为。
直接负责事项
-/
def check_459260f1d5f9_24 : Rule := ⟨.direct, "市管理专利工作的部门", "查处本市行政区域内假冒他人专利行为和冒充专利行为"⟩
theorem rule_459260f1d5f9_24 (x : Record) :
    assess check_459260f1d5f9_24 x = .missing ↔
      x.inScope check_459260f1d5f9_24.office check_459260f1d5f9_24.matter = .yes ∧
      allocation check_459260f1d5f9_24 x = .yes ∧ x.performed check_459260f1d5f9_24.office check_459260f1d5f9_24.matter = .no :=
  missing_iff _ _
example : tests check_459260f1d5f9_24 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第二十八条（节选）　教育部门和劳动部门应当按各自职责为毕（结）业生提供就业服务。
职责分工事项
-/
def check_a89cd1c9031c_28 : Rule := ⟨.allocated, "教育部门和劳动部门", "为毕（结）业生提供就业服务"⟩
theorem rule_a89cd1c9031c_28 (x : Record) :
    assess check_a89cd1c9031c_28 x = .missing ↔
      x.inScope check_a89cd1c9031c_28.office check_a89cd1c9031c_28.matter = .yes ∧
      allocation check_a89cd1c9031c_28 x = .yes ∧ x.performed check_a89cd1c9031c_28.office check_a89cd1c9031c_28.matter = .no :=
  missing_iff _ _
example : tests check_a89cd1c9031c_28 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第五条（节选）　县（市）区司法行政机关的派出机构负责承担辖区内人民调解工作的日常指导职责。
直接负责事项
-/
def check_059b6c9e0ed7_5 : Rule := ⟨.direct, "县（市）区司法行政机关的派出机构", "承担辖区内人民调解工作的日常指导职责"⟩
theorem rule_059b6c9e0ed7_5 (x : Record) :
    assess check_059b6c9e0ed7_5 x = .missing ↔
      x.inScope check_059b6c9e0ed7_5.office check_059b6c9e0ed7_5.matter = .yes ∧
      allocation check_059b6c9e0ed7_5 x = .yes ∧ x.performed check_059b6c9e0ed7_5.office check_059b6c9e0ed7_5.matter = .no :=
  missing_iff _ _
example : tests check_059b6c9e0ed7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第六条（节选）　人力资源和社会保障主管部门负责对工资集体协商和签订、履行工资集体协议进行监督和指导。
直接负责事项
-/
def check_724d51797d69_6 : Rule := ⟨.direct, "人力资源和社会保障主管部门", "对工资集体协商和签订、履行工资集体协议进行监督和指导"⟩
theorem rule_724d51797d69_6 (x : Record) :
    assess check_724d51797d69_6 x = .missing ↔
      x.inScope check_724d51797d69_6.office check_724d51797d69_6.matter = .yes ∧
      allocation check_724d51797d69_6 x = .yes ∧ x.performed check_724d51797d69_6.office check_724d51797d69_6.matter = .no :=
  missing_iff _ _
example : tests check_724d51797d69_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第五条（节选）　城乡规划主管部门负责停车场的规划管理工作。
直接负责事项
-/
def check_26dac7a75827_5 : Rule := ⟨.direct, "城乡规划主管部门", "停车场的规划管理工作"⟩
theorem rule_26dac7a75827_5 (x : Record) :
    assess check_26dac7a75827_5 x = .missing ↔
      x.inScope check_26dac7a75827_5.office check_26dac7a75827_5.matter = .yes ∧
      allocation check_26dac7a75827_5 x = .yes ∧ x.performed check_26dac7a75827_5.office check_26dac7a75827_5.matter = .no :=
  missing_iff _ _
example : tests check_26dac7a75827_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第五条（节选）　市和区县（市）人民政府其他有关部门应当按照各自职责共同做好全民健身工作。
职责分工事项
-/
def check_9278970dc434_5 : Rule := ⟨.allocated, "市和区县（市）人民政府其他有关部门", "共同做好全民健身工作"⟩
theorem rule_9278970dc434_5 (x : Record) :
    assess check_9278970dc434_5 x = .missing ↔
      x.inScope check_9278970dc434_5.office check_9278970dc434_5.matter = .yes ∧
      allocation check_9278970dc434_5 x = .yes ∧ x.performed check_9278970dc434_5.office check_9278970dc434_5.matter = .no :=
  missing_iff _ _
example : tests check_9278970dc434_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第三条（节选）　市和县（市）交通运输主管部门负责组织领导本行政区域内的公共汽车客运管理工作。
直接负责事项
-/
def check_0c395085d9ab_3 : Rule := ⟨.direct, "市和县（市）交通运输主管部门", "组织领导本行政区域内的公共汽车客运管理工作"⟩
theorem rule_0c395085d9ab_3 (x : Record) :
    assess check_0c395085d9ab_3 x = .missing ↔
      x.inScope check_0c395085d9ab_3.office check_0c395085d9ab_3.matter = .yes ∧
      allocation check_0c395085d9ab_3 x = .yes ∧ x.performed check_0c395085d9ab_3.office check_0c395085d9ab_3.matter = .no :=
  missing_iff _ _
example : tests check_0c395085d9ab_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769387c42224d4
原文节选
第三条（节选）　市和区县（市）机构编制、财政、人力资源和社会保障、退役军人事务等部门应当按照各自职责做好辅警招聘、管理和保障相关工作。
职责分工事项
-/
def check_8a100655474b_3 : Rule := ⟨.allocated, "市和区县（市）机构编制、财政、人力资源和社会保障、退役军人事务等部门", "做好辅警招聘、管理和保障相关工作"⟩
theorem rule_8a100655474b_3 (x : Record) :
    assess check_8a100655474b_3 x = .missing ↔
      x.inScope check_8a100655474b_3.office check_8a100655474b_3.matter = .yes ∧
      allocation check_8a100655474b_3 x = .yes ∧ x.performed check_8a100655474b_3.office check_8a100655474b_3.matter = .no :=
  missing_iff _ _
example : tests check_8a100655474b_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市公筷使用规定》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f31c72731250
原文节选
第五条（节选）　市和区（县、市）其他相关部门应当按照各自职责做好公筷使用管理有关工作。
职责分工事项
-/
def check_f59c03f3795c_5 : Rule := ⟨.allocated, "市和区（县、市）其他相关部门", "做好公筷使用管理有关工作"⟩
theorem rule_f59c03f3795c_5 (x : Record) :
    assess check_f59c03f3795c_5 x = .missing ↔
      x.inScope check_f59c03f3795c_5.office check_f59c03f3795c_5.matter = .yes ∧
      allocation check_f59c03f3795c_5 x = .yes ∧ x.performed check_f59c03f3795c_5.office check_f59c03f3795c_5.matter = .no :=
  missing_iff _ _
example : tests check_f59c03f3795c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文节选
第四条（节选）　发展和改革、环保、农业、土地、城建、规划、水利、交通、民政等部门应当按照各自职责，协同做好农村绿化工作。
职责分工事项
-/
def check_c6b6ef9adba5_4 : Rule := ⟨.allocated, "发展和改革、环保、农业、土地、城建、规划、水利、交通、民政等部门", "协同做好农村绿化工作"⟩
theorem rule_c6b6ef9adba5_4 (x : Record) :
    assess check_c6b6ef9adba5_4 x = .missing ↔
      x.inScope check_c6b6ef9adba5_4.office check_c6b6ef9adba5_4.matter = .yes ∧
      allocation check_c6b6ef9adba5_4 x = .yes ∧ x.performed check_c6b6ef9adba5_4.office check_c6b6ef9adba5_4.matter = .no :=
  missing_iff _ _
example : tests check_c6b6ef9adba5_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第五条（节选）　自然资源和规划、经济和信息化、商务、财政、农业农村、大数据、综合行政执法等主管部门按照各自职责做好出租房安全监督管理的相关工作。
职责分工事项
-/
def check_51ede8742c23_5 : Rule := ⟨.allocated, "自然资源和规划、经济和信息化、商务、财政、农业农村、大数据、综合行政执法等主管部门", "做好出租房安全监督管理的相关工作"⟩
theorem rule_51ede8742c23_5 (x : Record) :
    assess check_51ede8742c23_5 x = .missing ↔
      x.inScope check_51ede8742c23_5.office check_51ede8742c23_5.matter = .yes ∧
      allocation check_51ede8742c23_5 x = .yes ∧ x.performed check_51ede8742c23_5.office check_51ede8742c23_5.matter = .no :=
  missing_iff _ _
example : tests check_51ede8742c23_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cd92b2b3a
原文节选
第三条（节选）　市和县（市）区交通运输主管部门负责本行政区域内的出租汽车行业管理工作。
直接负责事项
-/
def check_3235b669d0ec_3 : Rule := ⟨.direct, "市和县（市）区交通运输主管部门", "本行政区域内的出租汽车行业管理工作"⟩
theorem rule_3235b669d0ec_3 (x : Record) :
    assess check_3235b669d0ec_3 x = .missing ↔
      x.inScope check_3235b669d0ec_3.office check_3235b669d0ec_3.matter = .yes ∧
      allocation check_3235b669d0ec_3 x = .yes ∧ x.performed check_3235b669d0ec_3.office check_3235b669d0ec_3.matter = .no :=
  missing_iff _ _
example : tests check_3235b669d0ec_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第二十条（节选）　市经信、民政、自然资源和规划、农业农村、水利、文物等主管部门应当根据各自职责做好相关信息的采集、录入、管理和维护工作。
职责分工事项
-/
def check_584f3ba643b1_20 : Rule := ⟨.allocated, "市经信、民政、自然资源和规划、农业农村、水利、文物等主管部门", "做好相关信息的采集、录入、管理和维护工作"⟩
theorem rule_584f3ba643b1_20 (x : Record) :
    assess check_584f3ba643b1_20 x = .missing ↔
      x.inScope check_584f3ba643b1_20.office check_584f3ba643b1_20.matter = .yes ∧
      allocation check_584f3ba643b1_20 x = .yes ∧ x.performed check_584f3ba643b1_20.office check_584f3ba643b1_20.matter = .no :=
  missing_iff _ _
example : tests check_584f3ba643b1_20 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a75e5313874
原文节选
第五条（节选）　生态环境、自然资源和规划、住房和城乡建设、财政、公安、交通运输、水利、农业农村、文广旅游、民族宗教等部门应当按照各自职责做好古树名木保护相关工作。
职责分工事项
-/
def check_e3bf2e6c2ac3_5 : Rule := ⟨.allocated, "生态环境、自然资源和规划、住房和城乡建设、财政、公安、交通运输、水利、农业农村、文广旅游、民族宗教等部门", "做好古树名木保护相关工作"⟩
theorem rule_e3bf2e6c2ac3_5 (x : Record) :
    assess check_e3bf2e6c2ac3_5 x = .missing ↔
      x.inScope check_e3bf2e6c2ac3_5.office check_e3bf2e6c2ac3_5.matter = .yes ∧
      allocation check_e3bf2e6c2ac3_5 x = .yes ∧ x.performed check_e3bf2e6c2ac3_5.office check_e3bf2e6c2ac3_5.matter = .no :=
  missing_iff _ _
example : tests check_e3bf2e6c2ac3_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第四条（节选）　市和区县（市）人民政府其他有关部门应当按照各自职责做好国土空间规划管理相关工作。
职责分工事项
-/
def check_b3a1bd18e58b_4 : Rule := ⟨.allocated, "市和区县（市）人民政府其他有关部门", "做好国土空间规划管理相关工作"⟩
theorem rule_b3a1bd18e58b_4 (x : Record) :
    assess check_b3a1bd18e58b_4 x = .missing ↔
      x.inScope check_b3a1bd18e58b_4.office check_b3a1bd18e58b_4.matter = .yes ∧
      allocation check_b3a1bd18e58b_4 x = .yes ∧ x.performed check_b3a1bd18e58b_4.office check_b3a1bd18e58b_4.matter = .no :=
  missing_iff _ _
example : tests check_b3a1bd18e58b_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文节选
第六条（节选）　市和区（县、市）交通运输、科技、体育、文广旅游、水利、住建、自然资源规划、农业农村、林业等有关专业主管部门负责本部门职责范围内的地名管理工作。
直接负责事项
-/
def check_f0863ea7d5ca_6 : Rule := ⟨.direct, "市和区（县、市）交通运输、科技、体育、文广旅游、水利、住建、自然资源规划、农业农村、林业等有关专业主管部门", "本部门职责范围内的地名管理工作"⟩
theorem rule_f0863ea7d5ca_6 (x : Record) :
    assess check_f0863ea7d5ca_6 x = .missing ↔
      x.inScope check_f0863ea7d5ca_6.office check_f0863ea7d5ca_6.matter = .yes ∧
      allocation check_f0863ea7d5ca_6 x = .yes ∧ x.performed check_f0863ea7d5ca_6.office check_f0863ea7d5ca_6.matter = .no :=
  missing_iff _ _
example : tests check_f0863ea7d5ca_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第五条（节选）　城乡规划、城市管理、国土资源、市场监督、公安、安全生产监督、财政等行政管理部门按照各自职责，协同做好房屋使用安全监督管理工作。
职责分工事项
-/
def check_2106932b6914_5 : Rule := ⟨.allocated, "城乡规划、城市管理、国土资源、市场监督、公安、安全生产监督、财政等行政管理部门", "协同做好房屋使用安全监督管理工作"⟩
theorem rule_2106932b6914_5 (x : Record) :
    assess check_2106932b6914_5 x = .missing ↔
      x.inScope check_2106932b6914_5.office check_2106932b6914_5.matter = .yes ∧
      allocation check_2106932b6914_5 x = .yes ∧ x.performed check_2106932b6914_5.office check_2106932b6914_5.matter = .no :=
  missing_iff _ _
example : tests check_2106932b6914_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市城市排水和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017969c75b172c9e
原文节选
第五条（节选）　水利、住房和城乡建设、综合行政执法、生态环境、自然资源和规划、发展改革、财政、市场监督管理、应急管理等部门应当按照各自职责，共同做好城市排水和再生水利用工作。
职责分工事项
-/
def check_6ce645655e0c_5 : Rule := ⟨.allocated, "水利、住房和城乡建设、综合行政执法、生态环境、自然资源和规划、发展改革、财政、市场监督管理、应急管理等部门", "共同做好城市排水和再生水利用工作"⟩
theorem rule_6ce645655e0c_5 (x : Record) :
    assess check_6ce645655e0c_5 x = .missing ↔
      x.inScope check_6ce645655e0c_5.office check_6ce645655e0c_5.matter = .yes ∧
      allocation check_6ce645655e0c_5 x = .yes ∧ x.performed check_6ce645655e0c_5.office check_6ce645655e0c_5.matter = .no :=
  missing_iff _ _
example : tests check_6ce645655e0c_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第五条（节选）　发展和改革、财政、人力资源和社会保障、自然资源和规划、医疗保障、教育、公安、民政、市场监管、大数据等部门应当按照各自职责，做好基层公共卫生服务相关工作。
职责分工事项
-/
def check_13ec7d6d111d_5 : Rule := ⟨.allocated, "发展和改革、财政、人力资源和社会保障、自然资源和规划、医疗保障、教育、公安、民政、市场监管、大数据等部门", "做好基层公共卫生服务相关工作"⟩
theorem rule_13ec7d6d111d_5 (x : Record) :
    assess check_13ec7d6d111d_5 x = .missing ↔
      x.inScope check_13ec7d6d111d_5.office check_13ec7d6d111d_5.matter = .yes ∧
      allocation check_13ec7d6d111d_5 x = .yes ∧ x.performed check_13ec7d6d111d_5.office check_13ec7d6d111d_5.matter = .no :=
  missing_iff _ _
example : tests check_13ec7d6d111d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第四十八条（节选）　农业主管部门负责农牧业活动中秸秆的综合利用；
直接负责事项
-/
def check_32273f68a95a_48 : Rule := ⟨.direct, "农业主管部门", "农牧业活动中秸秆的综合利用"⟩
theorem rule_32273f68a95a_48 (x : Record) :
    assess check_32273f68a95a_48 x = .missing ↔
      x.inScope check_32273f68a95a_48.office check_32273f68a95a_48.matter = .yes ∧
      allocation check_32273f68a95a_48 x = .yes ∧ x.performed check_32273f68a95a_48.office check_32273f68a95a_48.matter = .no :=
  missing_iff _ _
example : tests check_32273f68a95a_48 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第六条（节选）　公安、生态环境、住房和城乡建设、交通、文广旅游、卫生健康、市场监管、综合行政执法、应急管理等行政部门应当按照各自职责，协同做好安全工作。
职责分工事项
-/
def check_d0bbd11e06a9_6 : Rule := ⟨.allocated, "公安、生态环境、住房和城乡建设、交通、文广旅游、卫生健康、市场监管、综合行政执法、应急管理等行政部门", "协同做好安全工作"⟩
theorem rule_d0bbd11e06a9_6 (x : Record) :
    assess check_d0bbd11e06a9_6 x = .missing ↔
      x.inScope check_d0bbd11e06a9_6.office check_d0bbd11e06a9_6.matter = .yes ∧
      allocation check_d0bbd11e06a9_6 x = .yes ∧ x.performed check_d0bbd11e06a9_6.office check_d0bbd11e06a9_6.matter = .no :=
  missing_iff _ _
example : tests check_d0bbd11e06a9_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文节选
第七条（节选）　发展和改革、财政、人力资源和社会保障、城乡规划、住房和城乡建设、卫生计生、商务、市场监督管理、质量技术监督等部门应当按照各自职责做好居家养老服务相关工作。
职责分工事项
-/
def check_ee6df81f37b6_7 : Rule := ⟨.allocated, "发展和改革、财政、人力资源和社会保障、城乡规划、住房和城乡建设、卫生计生、商务、市场监督管理、质量技术监督等部门", "做好居家养老服务相关工作"⟩
theorem rule_ee6df81f37b6_7 (x : Record) :
    assess check_ee6df81f37b6_7 x = .missing ↔
      x.inScope check_ee6df81f37b6_7.office check_ee6df81f37b6_7.matter = .yes ∧
      allocation check_ee6df81f37b6_7 x = .yes ∧ x.performed check_ee6df81f37b6_7.office check_ee6df81f37b6_7.matter = .no :=
  missing_iff _ _
example : tests check_ee6df81f37b6_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第五条（节选）　区县(市)市容环境卫生主管部门负责本行政区域内市容和环境卫生管理工作。
直接负责事项
-/
def check_df9634484fae_5 : Rule := ⟨.direct, "区县(市)市容环境卫生主管部门", "本行政区域内市容和环境卫生管理工作"⟩
theorem rule_df9634484fae_5 (x : Record) :
    assess check_df9634484fae_5 x = .missing ↔
      x.inScope check_df9634484fae_5.office check_df9634484fae_5.matter = .yes ∧
      allocation check_df9634484fae_5 x = .yes ∧ x.performed check_df9634484fae_5.office check_df9634484fae_5.matter = .no :=
  missing_iff _ _
example : tests check_df9634484fae_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第四条（节选）　市和县（市）区市政设施管理机构负责本区域市政设施的具体管理工作。
直接负责事项
-/
def check_d9814042bbfa_4 : Rule := ⟨.direct, "市和县（市）区市政设施管理机构", "本区域市政设施的具体管理工作"⟩
theorem rule_d9814042bbfa_4 (x : Record) :
    assess check_d9814042bbfa_4 x = .missing ↔
      x.inScope check_d9814042bbfa_4.office check_d9814042bbfa_4.matter = .yes ∧
      allocation check_d9814042bbfa_4 x = .yes ∧ x.performed check_d9814042bbfa_4.office check_d9814042bbfa_4.matter = .no :=
  missing_iff _ _
example : tests check_d9814042bbfa_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fbf75a157083
原文节选
第五条（节选）　区县（市）广播电视主管部门负责本行政区域内广播电视监督管理和指导工作。
直接负责事项
-/
def check_645e77e2a964_5 : Rule := ⟨.direct, "区县（市）广播电视主管部门", "本行政区域内广播电视监督管理和指导工作"⟩
theorem rule_645e77e2a964_5 (x : Record) :
    assess check_645e77e2a964_5 x = .missing ↔
      x.inScope check_645e77e2a964_5.office check_645e77e2a964_5.matter = .yes ∧
      allocation check_645e77e2a964_5 x = .yes ∧ x.performed check_645e77e2a964_5.office check_645e77e2a964_5.matter = .no :=
  missing_iff _ _
example : tests check_645e77e2a964_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第五条（节选）　市、县（市）自然资源和规划部门负责本行政区域内征地房屋补偿工作的监督管理。
直接负责事项
-/
def check_1c9aab94460e_5 : Rule := ⟨.direct, "市、县（市）自然资源和规划部门", "本行政区域内征地房屋补偿工作的监督管理"⟩
theorem rule_1c9aab94460e_5 (x : Record) :
    assess check_1c9aab94460e_5 x = .missing ↔
      x.inScope check_1c9aab94460e_5.office check_1c9aab94460e_5.matter = .yes ∧
      allocation check_1c9aab94460e_5 x = .yes ∧ x.performed check_1c9aab94460e_5.office check_1c9aab94460e_5.matter = .no :=
  missing_iff _ _
example : tests check_1c9aab94460e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第六条（节选）　市和区县（市）民政部门负责本行政区域内志愿服务组织登记、管理规范制定、违法行为查处等行政管理工作。
直接负责事项
-/
def check_47fe2886eb36_6 : Rule := ⟨.direct, "市和区县（市）民政部门", "本行政区域内志愿服务组织登记、管理规范制定、违法行为查处等行政管理工作"⟩
theorem rule_47fe2886eb36_6 (x : Record) :
    assess check_47fe2886eb36_6 x = .missing ↔
      x.inScope check_47fe2886eb36_6.office check_47fe2886eb36_6.matter = .yes ∧
      allocation check_47fe2886eb36_6 x = .yes ∧ x.performed check_47fe2886eb36_6.office check_47fe2886eb36_6.matter = .no :=
  missing_iff _ _
example : tests check_47fe2886eb36_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市房地产中介服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c0d2c2a7c
原文节选
第四条（节选）　各县（市）、区房地产管理部门负责本行政区域内房地产中介服务活动的管理工作。
直接负责事项
-/
def check_985123821291_4 : Rule := ⟨.direct, "各县（市）、区房地产管理部门", "本行政区域内房地产中介服务活动的管理工作"⟩
theorem rule_985123821291_4 (x : Record) :
    assess check_985123821291_4 x = .missing ↔
      x.inScope check_985123821291_4.office check_985123821291_4.matter = .yes ∧
      allocation check_985123821291_4 x = .yes ∧ x.performed check_985123821291_4.office check_985123821291_4.matter = .no :=
  missing_iff _ _
example : tests check_985123821291_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第六条（节选）　市和区（县、市）科学技术部门负责推动数字技术基础研究、关键核心技术攻关和科技成果转化。
直接负责事项
-/
def check_17a0f069791d_6 : Rule := ⟨.direct, "市和区（县、市）科学技术部门", "推动数字技术基础研究、关键核心技术攻关和科技成果转化"⟩
theorem rule_17a0f069791d_6 (x : Record) :
    assess check_17a0f069791d_6 x = .missing ↔
      x.inScope check_17a0f069791d_6.office check_17a0f069791d_6.matter = .yes ∧
      allocation check_17a0f069791d_6 x = .yes ∧ x.performed check_17a0f069791d_6.office check_17a0f069791d_6.matter = .no :=
  missing_iff _ _
example : tests check_17a0f069791d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文节选
第六条（节选）　市文物行政部门负责对全市范围内的文物保护点保护工作实施监督管理。
直接负责事项
-/
def check_d78dbc6c625a_6 : Rule := ⟨.direct, "市文物行政部门", "对全市范围内的文物保护点保护工作实施监督管理"⟩
theorem rule_d78dbc6c625a_6 (x : Record) :
    assess check_d78dbc6c625a_6 x = .missing ↔
      x.inScope check_d78dbc6c625a_6.office check_d78dbc6c625a_6.matter = .yes ∧
      allocation check_d78dbc6c625a_6 x = .yes ∧ x.performed check_d78dbc6c625a_6.office check_d78dbc6c625a_6.matter = .no :=
  missing_iff _ _
example : tests check_d78dbc6c625a_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市施工噪声污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13e1f7f63999
原文节选
第九条（节选）　住房和城乡建设、公安、交通运输、水利等部门在各自职责范围内，对施工噪声污染防治实施监督管理。
职责分工事项
-/
def check_ded307e0fa1f_9 : Rule := ⟨.allocated, "住房和城乡建设、公安、交通运输、水利等部门", "对施工噪声污染防治实施监督管理"⟩
theorem rule_ded307e0fa1f_9 (x : Record) :
    assess check_ded307e0fa1f_9 x = .missing ↔
      x.inScope check_ded307e0fa1f_9.office check_ded307e0fa1f_9.matter = .yes ∧
      allocation check_ded307e0fa1f_9 x = .yes ∧ x.performed check_ded307e0fa1f_9.office check_ded307e0fa1f_9.matter = .no :=
  missing_iff _ _
example : tests check_ded307e0fa1f_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文节选
第四条（节选）　市和县（市）区旅游主管部门负责本行政区域内旅游景区的指导、监督、管理工作。
直接负责事项
-/
def check_3973bc4a6843_4 : Rule := ⟨.direct, "市和县（市）区旅游主管部门", "本行政区域内旅游景区的指导、监督、管理工作"⟩
theorem rule_3973bc4a6843_4 (x : Record) :
    assess check_3973bc4a6843_4 x = .missing ↔
      x.inScope check_3973bc4a6843_4.office check_3973bc4a6843_4.matter = .yes ∧
      allocation check_3973bc4a6843_4 x = .yes ∧ x.performed check_3973bc4a6843_4.office check_3973bc4a6843_4.matter = .no :=
  missing_iff _ _
example : tests check_3973bc4a6843_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文节选
第五条（节选）　市和县（市）、区海洋行政主管部门负责本行政区域内无居民海岛保护、利用的综合管理和协调工作。
直接负责事项
-/
def check_f9bcf2b6665a_5 : Rule := ⟨.direct, "市和县（市）、区海洋行政主管部门", "本行政区域内无居民海岛保护、利用的综合管理和协调工作"⟩
theorem rule_f9bcf2b6665a_5 (x : Record) :
    assess check_f9bcf2b6665a_5 x = .missing ↔
      x.inScope check_f9bcf2b6665a_5.office check_f9bcf2b6665a_5.matter = .yes ∧
      allocation check_f9bcf2b6665a_5 x = .yes ∧ x.performed check_f9bcf2b6665a_5.office check_f9bcf2b6665a_5.matter = .no :=
  missing_iff _ _
example : tests check_f9bcf2b6665a_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第五条（节选）　市和县（市）、区人民政府劳动和社会保障部门以及民政、财政、价格、人事等行政部门在各自职责范围内负责有关的民办教育工作。
职责分工事项
-/
def check_3ee3c60b51c1_5 : Rule := ⟨.allocated, "市和县（市）、区人民政府劳动和社会保障部门以及民政、财政、价格、人事等行政部门", "负责有关的民办教育工作"⟩
theorem rule_3ee3c60b51c1_5 (x : Record) :
    assess check_3ee3c60b51c1_5 x = .missing ↔
      x.inScope check_3ee3c60b51c1_5.office check_3ee3c60b51c1_5.matter = .yes ∧
      allocation check_3ee3c60b51c1_5 x = .yes ∧ x.performed check_3ee3c60b51c1_5.office check_3ee3c60b51c1_5.matter = .no :=
  missing_iff _ _
example : tests check_3ee3c60b51c1_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e50a771b1
原文节选
第五条（节选）　气象主管机构负责气候资源开发利用和保护工作的指导、监督管理和技术服务。
直接负责事项
-/
def check_ef22c24a3374_5 : Rule := ⟨.direct, "气象主管机构", "气候资源开发利用和保护工作的指导、监督管理和技术服务"⟩
theorem rule_ef22c24a3374_5 (x : Record) :
    assess check_ef22c24a3374_5 x = .missing ↔
      x.inScope check_ef22c24a3374_5.office check_ef22c24a3374_5.matter = .yes ∧
      allocation check_ef22c24a3374_5 x = .yes ∧ x.performed check_ef22c24a3374_5.office check_ef22c24a3374_5.matter = .no :=
  missing_iff _ _
example : tests check_ef22c24a3374_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebadb4ce56dba
原文节选
第五条（节选）　其他有关部门依照各自职责分工，共同做好气象灾害防御工作。
职责分工事项
-/
def check_8699ace607c4_5 : Rule := ⟨.allocated, "其他有关部门", "共同做好气象灾害防御工作"⟩
theorem rule_8699ace607c4_5 (x : Record) :
    assess check_8699ace607c4_5 x = .missing ↔
      x.inScope check_8699ace607c4_5.office check_8699ace607c4_5.matter = .yes ∧
      allocation check_8699ace607c4_5 x = .yes ∧ x.performed check_8699ace607c4_5.office check_8699ace607c4_5.matter = .no :=
  missing_iff _ _
example : tests check_8699ace607c4_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文节选
第五条（节选）　发展和改革、自然资源和规划、生态环境、住房和城乡建设、综合行政执法（城市管理）、交通运输、农业农村、海事等有关部门按照各自职责，共同做好河道管理的相关工作。
职责分工事项
-/
def check_4b613b7f200e_5 : Rule := ⟨.allocated, "发展和改革、自然资源和规划、生态环境、住房和城乡建设、综合行政执法（城市管理）、交通运输、农业农村、海事等有关部门", "共同做好河道管理的相关工作"⟩
theorem rule_4b613b7f200e_5 (x : Record) :
    assess check_4b613b7f200e_5 x = .missing ↔
      x.inScope check_4b613b7f200e_5.office check_4b613b7f200e_5.matter = .yes ∧
      allocation check_4b613b7f200e_5 x = .yes ∧ x.performed check_4b613b7f200e_5.office check_4b613b7f200e_5.matter = .no :=
  missing_iff _ _
example : tests check_4b613b7f200e_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
原文节选
第十四条（节选）　国有资产监督管理部门负责对国有企业和国有控股企业法定代表人和主要经营管理人员开展法律知识培训和考核。
直接负责事项
-/
def check_ad434c1bc0a2_14 : Rule := ⟨.direct, "国有资产监督管理部门", "对国有企业和国有控股企业法定代表人和主要经营管理人员开展法律知识培训和考核"⟩
theorem rule_ad434c1bc0a2_14 (x : Record) :
    assess check_ad434c1bc0a2_14 x = .missing ↔
      x.inScope check_ad434c1bc0a2_14.office check_ad434c1bc0a2_14.matter = .yes ∧
      allocation check_ad434c1bc0a2_14 x = .yes ∧ x.performed check_ad434c1bc0a2_14.office check_ad434c1bc0a2_14.matter = .no :=
  missing_iff _ _
example : tests check_ad434c1bc0a2_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
原文节选
第十五条（节选）　公安、民政、劳动和社会保障、信访等部门应当按照各自职责，对流动人口、城市失业人员、进城务工人员、信访人员等开展法制宣传教育。
职责分工事项
-/
def check_ad434c1bc0a2_15 : Rule := ⟨.allocated, "公安、民政、劳动和社会保障、信访等部门", "对流动人口、城市失业人员、进城务工人员、信访人员等开展法制宣传教育"⟩
theorem rule_ad434c1bc0a2_15 (x : Record) :
    assess check_ad434c1bc0a2_15 x = .missing ↔
      x.inScope check_ad434c1bc0a2_15.office check_ad434c1bc0a2_15.matter = .yes ∧
      allocation check_ad434c1bc0a2_15 x = .yes ∧ x.performed check_ad434c1bc0a2_15.office check_ad434c1bc0a2_15.matter = .no :=
  missing_iff _ _
example : tests check_ad434c1bc0a2_15 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市献血条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1
原文节选
第六条（节选）　教育、公安、财政、人力资源和社会保障、自然资源规划、住房和城乡建设、文广旅游、医疗保障、综合行政执法等行政部门应当按照各自的职责，协同做好献血工作。
职责分工事项
-/
def check_34e2718ac47e_6 : Rule := ⟨.allocated, "教育、公安、财政、人力资源和社会保障、自然资源规划、住房和城乡建设、文广旅游、医疗保障、综合行政执法等行政部门", "协同做好献血工作"⟩
theorem rule_34e2718ac47e_6 (x : Record) :
    assess check_34e2718ac47e_6 x = .missing ↔
      x.inScope check_34e2718ac47e_6.office check_34e2718ac47e_6.matter = .yes ∧
      allocation check_34e2718ac47e_6 x = .yes ∧ x.performed check_34e2718ac47e_6.office check_34e2718ac47e_6.matter = .no :=
  missing_iff _ _
example : tests check_34e2718ac47e_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第六条（节选）　发展和改革、自然资源和规划、住房和城乡建设、教育等有关部门应当按照各自职责，做好生活垃圾分类管理的相关工作。
职责分工事项
-/
def check_1532cc55f251_6 : Rule := ⟨.allocated, "发展和改革、自然资源和规划、住房和城乡建设、教育等有关部门", "做好生活垃圾分类管理的相关工作"⟩
theorem rule_1532cc55f251_6 (x : Record) :
    assess check_1532cc55f251_6 x = .missing ↔
      x.inScope check_1532cc55f251_6.office check_1532cc55f251_6.matter = .yes ∧
      allocation check_1532cc55f251_6 x = .yes ∧ x.performed check_1532cc55f251_6.office check_1532cc55f251_6.matter = .no :=
  missing_iff _ _
example : tests check_1532cc55f251_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市电动自行车充电安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e0264032f3
原文节选
第七条（节选）　市和区（县、市）应急管理、公安、综合行政执法等相关部门按照各自职责做好电动自行车充电安全管理和监督检查工作。
职责分工事项
-/
def check_4f342117b5fa_7 : Rule := ⟨.allocated, "市和区（县、市）应急管理、公安、综合行政执法等相关部门", "做好电动自行车充电安全管理和监督检查工作"⟩
theorem rule_4f342117b5fa_7 (x : Record) :
    assess check_4f342117b5fa_7 x = .missing ↔
      x.inScope check_4f342117b5fa_7.office check_4f342117b5fa_7.matter = .yes ∧
      allocation check_4f342117b5fa_7 x = .yes ∧ x.performed check_4f342117b5fa_7.office check_4f342117b5fa_7.matter = .no :=
  missing_iff _ _
example : tests check_4f342117b5fa_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8bd7eb789c
原文节选
第五条（节选）　市场监督管理部门负责本行政区域内电梯安全监督管理工作。
直接负责事项
-/
def check_9d4dc449bf19_5 : Rule := ⟨.direct, "市场监督管理部门", "本行政区域内电梯安全监督管理工作"⟩
theorem rule_9d4dc449bf19_5 (x : Record) :
    assess check_9d4dc449bf19_5 x = .missing ↔
      x.inScope check_9d4dc449bf19_5.office check_9d4dc449bf19_5.matter = .yes ∧
      allocation check_9d4dc449bf19_5 x = .yes ∧ x.performed check_9d4dc449bf19_5.office check_9d4dc449bf19_5.matter = .no :=
  missing_iff _ _
example : tests check_9d4dc449bf19_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第十二条（节选）　人力资源和社会保障主管部门负责农村劳动力向工业、服务业转移就业技能培训的组织和实施。
直接负责事项
-/
def check_c6d7483ef278_12 : Rule := ⟨.direct, "人力资源和社会保障主管部门", "农村劳动力向工业、服务业转移就业技能培训的组织和实施"⟩
theorem rule_c6d7483ef278_12 (x : Record) :
    assess check_c6d7483ef278_12 x = .missing ↔
      x.inScope check_c6d7483ef278_12.office check_c6d7483ef278_12.matter = .yes ∧
      allocation check_c6d7483ef278_12 x = .yes ∧ x.performed check_c6d7483ef278_12.office check_c6d7483ef278_12.matter = .no :=
  missing_iff _ _
example : tests check_c6d7483ef278_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文节选
第三十二条（节选）　财政、审计等部门应当按照各自职责对职业技能培训资金使用情况实施监督。
职责分工事项
-/
def check_f6abd23a9fe9_32 : Rule := ⟨.allocated, "财政、审计等部门", "对职业技能培训资金使用情况实施监督"⟩
theorem rule_f6abd23a9fe9_32 (x : Record) :
    assess check_f6abd23a9fe9_32 x = .missing ↔
      x.inScope check_f6abd23a9fe9_32.office check_f6abd23a9fe9_32.matter = .yes ∧
      allocation check_f6abd23a9fe9_32 x = .yes ∧ x.performed check_f6abd23a9fe9_32.office check_f6abd23a9fe9_32.matter = .no :=
  missing_iff _ _
example : tests check_f6abd23a9fe9_32 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第六条（节选）　市和县（市）区节能行政主管部门负责对节能工作的综合协调和监督管理。
直接负责事项
-/
def check_1787aa1f89ec_6 : Rule := ⟨.direct, "市和县（市）区节能行政主管部门", "对节能工作的综合协调和监督管理"⟩
theorem rule_1787aa1f89ec_6 (x : Record) :
    assess check_1787aa1f89ec_6 x = .missing ↔
      x.inScope check_1787aa1f89ec_6.office check_1787aa1f89ec_6.matter = .yes ∧
      allocation check_1787aa1f89ec_6 x = .yes ∧ x.performed check_1787aa1f89ec_6.office check_1787aa1f89ec_6.matter = .no :=
  missing_iff _ _
example : tests check_1787aa1f89ec_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdb722df08d5
原文节选
第六条（节选）　公安、民政、司法、财政、教育、综合行政执法等行政管理部门和街道办事处、乡镇人民政府应当在各自职责范围内，协助做好遗体捐献工作。
职责分工事项
-/
def check_9b3b24247644_6 : Rule := ⟨.allocated, "公安、民政、司法、财政、教育、综合行政执法等行政管理部门和街道办事处、乡镇人民政府", "协助做好遗体捐献工作"⟩
theorem rule_9b3b24247644_6 (x : Record) :
    assess check_9b3b24247644_6 x = .missing ↔
      x.inScope check_9b3b24247644_6.office check_9b3b24247644_6.matter = .yes ∧
      allocation check_9b3b24247644_6 x = .yes ∧ x.performed check_9b3b24247644_6.office check_9b3b24247644_6.matter = .no :=
  missing_iff _ _
example : tests check_9b3b24247644_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第四条（节选）　市和区（县、市）卫生健康主管部门负责本行政区域内院前医疗急救服务工作的统筹协调和指导监督。
直接负责事项
-/
def check_459dbc8a5f25_4 : Rule := ⟨.direct, "市和区（县、市）卫生健康主管部门", "本行政区域内院前医疗急救服务工作的统筹协调和指导监督"⟩
theorem rule_459dbc8a5f25_4 (x : Record) :
    assess check_459dbc8a5f25_4 x = .missing ↔
      x.inScope check_459dbc8a5f25_4.office check_459dbc8a5f25_4.matter = .yes ∧
      allocation check_459dbc8a5f25_4 x = .yes ∧ x.performed check_459dbc8a5f25_4.office check_459dbc8a5f25_4.matter = .no :=
  missing_iff _ _
example : tests check_459dbc8a5f25_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文节选
第五条（节选）　市场监督管理部门负责非机动车以及相关产品生产、销售和维修等活动的监督管理工作。
直接负责事项
-/
def check_019cb12078a6_5 : Rule := ⟨.direct, "市场监督管理部门", "非机动车以及相关产品生产、销售和维修等活动的监督管理工作"⟩
theorem rule_019cb12078a6_5 (x : Record) :
    assess check_019cb12078a6_5 x = .missing ↔
      x.inScope check_019cb12078a6_5.office check_019cb12078a6_5.matter = .yes ∧
      allocation check_019cb12078a6_5 x = .yes ∧ x.performed check_019cb12078a6_5.office check_019cb12078a6_5.matter = .no :=
  missing_iff _ _
example : tests check_019cb12078a6_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市韭山列岛海洋生态自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96164177a0161653ac67c138e
原文节选
第四条（节选）　市和象山县环境保护行政主管部门负责保护区的综合管理。
直接负责事项
-/
def check_a390109c28f6_4 : Rule := ⟨.direct, "市和象山县环境保护行政主管部门", "保护区的综合管理"⟩
theorem rule_a390109c28f6_4 (x : Record) :
    assess check_a390109c28f6_4 x = .missing ↔
      x.inScope check_a390109c28f6_4.office check_a390109c28f6_4.matter = .yes ∧
      allocation check_a390109c28f6_4 x = .yes ∧ x.performed check_a390109c28f6_4.office check_a390109c28f6_4.matter = .no :=
  missing_iff _ _
example : tests check_a390109c28f6_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《宁波市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869c125cf341a8
原文节选
第六条（节选）　人民法院、人民检察院和公安、民政、司法行政、教育、卫生健康、新闻出版、人力社保等部门应当按照各自职责做好预防和制止家庭暴力工作。
职责分工事项
-/
def check_12ca3594e2e8_6 : Rule := ⟨.allocated, "人民法院、人民检察院和公安、民政、司法行政、教育、卫生健康、新闻出版、人力社保等部门", "做好预防和制止家庭暴力工作"⟩
theorem rule_12ca3594e2e8_6 (x : Record) :
    assess check_12ca3594e2e8_6 x = .missing ↔
      x.inScope check_12ca3594e2e8_6.office check_12ca3594e2e8_6.matter = .yes ∧
      allocation check_12ca3594e2e8_6 x = .yes ∧ x.performed check_12ca3594e2e8_6.office check_12ca3594e2e8_6.matter = .no :=
  missing_iff _ _
example : tests check_12ca3594e2e8_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
