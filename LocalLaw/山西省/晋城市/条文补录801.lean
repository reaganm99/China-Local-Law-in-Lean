import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第五条（节选）　市、县（市、区）人民政府文化和旅游主管部门负责本行政区域全域旅游的统筹协调、行业指导、公共服务、产业发展、市场管理、旅游安全和形象推广等工作。
直接负责事项
-/
def check_97b272618250_5 : Rule := ⟨.direct, "市、县（市、区）人民政府文化和旅游主管部门", "本行政区域全域旅游的统筹协调、行业指导、公共服务、产业发展、市场管理、旅游安全和形象推广等工作"⟩
theorem rule_97b272618250_5 (x : Record) :
    assess check_97b272618250_5 x = .missing ↔
      x.inScope check_97b272618250_5.office check_97b272618250_5.matter = .yes ∧
      allocation check_97b272618250_5 x = .yes ∧ x.performed check_97b272618250_5.office check_97b272618250_5.matter = .no :=
  missing_iff _ _
example : tests check_97b272618250_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋城市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4
原文节选
第六条（节选）　市、县（市、区）人民政府体育行政主管部门负责指导、协调和监督本行政区域内全民健身场地设施的建设和管理。
直接负责事项
-/
def check_3d0e9796345c_6 : Rule := ⟨.direct, "市、县（市、区）人民政府体育行政主管部门", "指导、协调和监督本行政区域内全民健身场地设施的建设和管理"⟩
theorem rule_3d0e9796345c_6 (x : Record) :
    assess check_3d0e9796345c_6 x = .missing ↔
      x.inScope check_3d0e9796345c_6.office check_3d0e9796345c_6.matter = .yes ∧
      allocation check_3d0e9796345c_6 x = .yes ∧ x.performed check_3d0e9796345c_6.office check_3d0e9796345c_6.matter = .no :=
  missing_iff _ _
example : tests check_3d0e9796345c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第六条（节选）　市、县（市）人民政府交通运输主管部门负责监督管理本行政区域内的公共交通工作。
直接负责事项
-/
def check_efc1c5e5ae5d_6 : Rule := ⟨.direct, "市、县（市）人民政府交通运输主管部门", "监督管理本行政区域内的公共交通工作"⟩
theorem rule_efc1c5e5ae5d_6 (x : Record) :
    assess check_efc1c5e5ae5d_6 x = .missing ↔
      x.inScope check_efc1c5e5ae5d_6.office check_efc1c5e5ae5d_6.matter = .yes ∧
      allocation check_efc1c5e5ae5d_6 x = .yes ∧ x.performed check_efc1c5e5ae5d_6.office check_efc1c5e5ae5d_6.matter = .no :=
  missing_iff _ _
example : tests check_efc1c5e5ae5d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第二十五条（节选）　市人民政府交通运输主管部门负责授予本市中心城市范围内的、跨县域的以及中心城市通往周边乡镇（村）的公共交通线路特许经营权；
直接负责事项
-/
def check_efc1c5e5ae5d_25 : Rule := ⟨.direct, "市人民政府交通运输主管部门", "授予本市中心城市范围内的、跨县域的以及中心城市通往周边乡镇（村）的公共交通线路特许经营权"⟩
theorem rule_efc1c5e5ae5d_25 (x : Record) :
    assess check_efc1c5e5ae5d_25 x = .missing ↔
      x.inScope check_efc1c5e5ae5d_25.office check_efc1c5e5ae5d_25.matter = .yes ∧
      allocation check_efc1c5e5ae5d_25 x = .yes ∧ x.performed check_efc1c5e5ae5d_25.office check_efc1c5e5ae5d_25.matter = .no :=
  missing_iff _ _
example : tests check_efc1c5e5ae5d_25 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第五条（节选）　发展和改革、教育、财政、人力资源和社会保障、规划和自然资源、住房和城乡建设、卫生健康、体育、医疗保障等部门按照各自职责，做好养老服务相关工作。
职责分工事项
-/
def check_63739f6a5d7f_5 : Rule := ⟨.allocated, "发展和改革、教育、财政、人力资源和社会保障、规划和自然资源、住房和城乡建设、卫生健康、体育、医疗保障等部门", "做好养老服务相关工作"⟩
theorem rule_63739f6a5d7f_5 (x : Record) :
    assess check_63739f6a5d7f_5 x = .missing ↔
      x.inScope check_63739f6a5d7f_5.office check_63739f6a5d7f_5.matter = .yes ∧
      allocation check_63739f6a5d7f_5 x = .yes ∧ x.performed check_63739f6a5d7f_5.office check_63739f6a5d7f_5.matter = .no :=
  missing_iff _ _
example : tests check_63739f6a5d7f_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《晋城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
原文节选
第十八条（节选）　县（市、区）人民政府民政部门负责指导本辖区社区日间照料中心的建设和管理工作。
直接负责事项
-/
def check_63739f6a5d7f_18 : Rule := ⟨.direct, "县（市、区）人民政府民政部门", "指导本辖区社区日间照料中心的建设和管理工作"⟩
theorem rule_63739f6a5d7f_18 (x : Record) :
    assess check_63739f6a5d7f_18 x = .missing ↔
      x.inScope check_63739f6a5d7f_18.office check_63739f6a5d7f_18.matter = .yes ∧
      allocation check_63739f6a5d7f_18 x = .yes ∧ x.performed check_63739f6a5d7f_18.office check_63739f6a5d7f_18.matter = .no :=
  missing_iff _ _
example : tests check_63739f6a5d7f_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第五条（节选）　乡（镇）人民政府负责组织编制本行政区域内村庄规划、宅基地用地审批、受委托办理农村自建房规划审批以及农村自建房建设的监督管理和服务工作。
直接负责事项
-/
def check_f22978287496_5 : Rule := ⟨.direct, "乡（镇）人民政府", "组织编制本行政区域内村庄规划、宅基地用地审批、受委托办理农村自建房规划审批以及农村自建房建设的监督管理和服务工作"⟩
theorem rule_f22978287496_5 (x : Record) :
    assess check_f22978287496_5 x = .missing ↔
      x.inScope check_f22978287496_5.office check_f22978287496_5.matter = .yes ∧
      allocation check_f22978287496_5 x = .yes ∧ x.performed check_f22978287496_5.office check_f22978287496_5.matter = .no :=
  missing_iff _ _
example : tests check_f22978287496_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第七条（节选）　市、县（市、区）人民政府规划和自然资源主管部门负责本行政区域农村自建房规划管理的业务指导等工作。
直接负责事项
-/
def check_f22978287496_7 : Rule := ⟨.direct, "市、县（市、区）人民政府规划和自然资源主管部门", "本行政区域农村自建房规划管理的业务指导等工作"⟩
theorem rule_f22978287496_7 (x : Record) :
    assess check_f22978287496_7 x = .missing ↔
      x.inScope check_f22978287496_7.office check_f22978287496_7.matter = .yes ∧
      allocation check_f22978287496_7 x = .yes ∧ x.performed check_f22978287496_7.office check_f22978287496_7.matter = .no :=
  missing_iff _ _
example : tests check_f22978287496_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第十九条（节选）　市人民代表大会常务委员会法制工作委员会负责编制立法规划和拟订年度立法计划。
直接负责事项
-/
def check_a4984693d1e8_19 : Rule := ⟨.direct, "市人民代表大会常务委员会法制工作委员会", "编制立法规划和拟订年度立法计划"⟩
theorem rule_a4984693d1e8_19 (x : Record) :
    assess check_a4984693d1e8_19 x = .missing ↔
      x.inScope check_a4984693d1e8_19.office check_a4984693d1e8_19.matter = .yes ∧
      allocation check_a4984693d1e8_19 x = .yes ∧ x.performed check_a4984693d1e8_19.office check_a4984693d1e8_19.matter = .no :=
  missing_iff _ _
example : tests check_a4984693d1e8_19 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第五条（节选）　发展和改革、财政、规划和自然资源、生态环境、城市管理、水行政、卫生健康、应急管理、市场监督管理、行政审批等部门应当按照各自职责，共同做好城市供水用水相关管理工作。
职责分工事项
-/
def check_5800c291cb21_5 : Rule := ⟨.allocated, "发展和改革、财政、规划和自然资源、生态环境、城市管理、水行政、卫生健康、应急管理、市场监督管理、行政审批等部门", "共同做好城市供水用水相关管理工作"⟩
theorem rule_5800c291cb21_5 (x : Record) :
    assess check_5800c291cb21_5 x = .missing ↔
      x.inScope check_5800c291cb21_5.office check_5800c291cb21_5.matter = .yes ∧
      allocation check_5800c291cb21_5 x = .yes ∧ x.performed check_5800c291cb21_5.office check_5800c291cb21_5.matter = .no :=
  missing_iff _ _
example : tests check_5800c291cb21_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第五条（节选）　县（市、区）人民政府城市绿化主管部门负责本行政区域内的城市绿化工作。
直接负责事项
-/
def check_2d6f0502d85c_5 : Rule := ⟨.direct, "县（市、区）人民政府城市绿化主管部门", "本行政区域内的城市绿化工作"⟩
theorem rule_2d6f0502d85c_5 (x : Record) :
    assess check_2d6f0502d85c_5 x = .missing ↔
      x.inScope check_2d6f0502d85c_5.office check_2d6f0502d85c_5.matter = .yes ∧
      allocation check_2d6f0502d85c_5 x = .yes ∧ x.performed check_2d6f0502d85c_5.office check_2d6f0502d85c_5.matter = .no :=
  missing_iff _ _
example : tests check_2d6f0502d85c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
原文节选
第五条（节选）　县（市、区）人民政府负责本行政区域内古堡的保护和监督管理工作。
直接负责事项
-/
def check_ac4325271650_5 : Rule := ⟨.direct, "县（市、区）人民政府", "本行政区域内古堡的保护和监督管理工作"⟩
theorem rule_ac4325271650_5 (x : Record) :
    assess check_ac4325271650_5 x = .missing ↔
      x.inScope check_ac4325271650_5.office check_ac4325271650_5.matter = .yes ∧
      allocation check_ac4325271650_5 x = .yes ∧ x.performed check_ac4325271650_5.office check_ac4325271650_5.matter = .no :=
  missing_iff _ _
example : tests check_ac4325271650_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
原文节选
第七条（节选）　市、县（市、区）人民政府水行政主管部门负责泉域水资源保护、管理、利用及综合协调工作。
直接负责事项
-/
def check_9391715c42a3_7 : Rule := ⟨.direct, "市、县（市、区）人民政府水行政主管部门", "泉域水资源保护、管理、利用及综合协调工作"⟩
theorem rule_9391715c42a3_7 (x : Record) :
    assess check_9391715c42a3_7 x = .missing ↔
      x.inScope check_9391715c42a3_7.office check_9391715c42a3_7.matter = .yes ∧
      allocation check_9391715c42a3_7 x = .yes ∧ x.performed check_9391715c42a3_7.office check_9391715c42a3_7.matter = .no :=
  missing_iff _ _
example : tests check_9391715c42a3_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第四条（节选）　人民政府行政审批、发展和改革、财政、公安、交通运输、文化和旅游、水务、生态环境、卫生健康、人力资源和社会保障、教育等部门根据各自职责，共同做好村庄规划建设有关工作。
职责分工事项
-/
def check_f1fafba5e8d3_4 : Rule := ⟨.allocated, "人民政府行政审批、发展和改革、财政、公安、交通运输、文化和旅游、水务、生态环境、卫生健康、人力资源和社会保障、教育等部门", "共同做好村庄规划建设有关工作"⟩
theorem rule_f1fafba5e8d3_4 (x : Record) :
    assess check_f1fafba5e8d3_4 x = .missing ↔
      x.inScope check_f1fafba5e8d3_4.office check_f1fafba5e8d3_4.matter = .yes ∧
      allocation check_f1fafba5e8d3_4 x = .yes ∧ x.performed check_f1fafba5e8d3_4.office check_f1fafba5e8d3_4.matter = .no :=
  missing_iff _ _
example : tests check_f1fafba5e8d3_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第五条（节选）　市、县（市、区）生态环境主管部门负责辖区内水污染防治的统一监督管理；
直接负责事项
-/
def check_597826c4111f_5 : Rule := ⟨.direct, "市、县（市、区）生态环境主管部门", "辖区内水污染防治的统一监督管理"⟩
theorem rule_597826c4111f_5 (x : Record) :
    assess check_597826c4111f_5 x = .missing ↔
      x.inScope check_597826c4111f_5.office check_597826c4111f_5.matter = .yes ∧
      allocation check_597826c4111f_5 x = .yes ∧ x.performed check_597826c4111f_5.office check_597826c4111f_5.matter = .no :=
  missing_iff _ _
example : tests check_597826c4111f_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋城市湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83b1a6917275
原文节选
第六条（节选）　市、县（市、区）人民政府林业草原主管部门负责本行政区域内湿地公园保护的指导、监督和管理。
直接负责事项
-/
def check_2b42f313ba9f_6 : Rule := ⟨.direct, "市、县（市、区）人民政府林业草原主管部门", "本行政区域内湿地公园保护的指导、监督和管理"⟩
theorem rule_2b42f313ba9f_6 (x : Record) :
    assess check_2b42f313ba9f_6 x = .missing ↔
      x.inScope check_2b42f313ba9f_6.office check_2b42f313ba9f_6.matter = .yes ∧
      allocation check_2b42f313ba9f_6 x = .yes ∧ x.performed check_2b42f313ba9f_6.office check_2b42f313ba9f_6.matter = .no :=
  missing_iff _ _
example : tests check_2b42f313ba9f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第五条（节选）　市、县（市、区）住房和城乡建设主管部门负责本行政区域内物业管理活动的指导、监督和管理工作。
直接负责事项
-/
def check_c1de956f4ed7_5 : Rule := ⟨.direct, "市、县（市、区）住房和城乡建设主管部门", "本行政区域内物业管理活动的指导、监督和管理工作"⟩
theorem rule_c1de956f4ed7_5 (x : Record) :
    assess check_c1de956f4ed7_5 x = .missing ↔
      x.inScope check_c1de956f4ed7_5.office check_c1de956f4ed7_5.matter = .yes ∧
      allocation check_c1de956f4ed7_5 x = .yes ∧ x.performed check_c1de956f4ed7_5.office check_c1de956f4ed7_5.matter = .no :=
  missing_iff _ _
example : tests check_c1de956f4ed7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋城市电动汽车充电基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e3f2d2fe272bb
原文节选
第六条（节选）　市、县（市、区）人民政府能源主管部门负责统筹充电基础设施工作的指导、协调和监督管理。
直接负责事项
-/
def check_9fda3f706ca9_6 : Rule := ⟨.direct, "市、县（市、区）人民政府能源主管部门", "统筹充电基础设施工作的指导、协调和监督管理"⟩
theorem rule_9fda3f706ca9_6 (x : Record) :
    assess check_9fda3f706ca9_6 x = .missing ↔
      x.inScope check_9fda3f706ca9_6.office check_9fda3f706ca9_6.matter = .yes ∧
      allocation check_9fda3f706ca9_6 x = .yes ∧ x.performed check_9fda3f706ca9_6.office check_9fda3f706ca9_6.matter = .no :=
  missing_iff _ _
example : tests check_9fda3f706ca9_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第六条（节选）　市、县（市、区）人民政府市场监督管理部门负责电动车及其充电器、蓄电池、电动机等零部件生产、销售和维修的监督管理。
直接负责事项
-/
def check_148d9875ddd9_6 : Rule := ⟨.direct, "市、县（市、区）人民政府市场监督管理部门", "电动车及其充电器、蓄电池、电动机等零部件生产、销售和维修的监督管理"⟩
theorem rule_148d9875ddd9_6 (x : Record) :
    assess check_148d9875ddd9_6 x = .missing ↔
      x.inScope check_148d9875ddd9_6.office check_148d9875ddd9_6.matter = .yes ∧
      allocation check_148d9875ddd9_6 x = .yes ∧ x.performed check_148d9875ddd9_6.office check_148d9875ddd9_6.matter = .no :=
  missing_iff _ _
example : tests check_148d9875ddd9_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第八条（节选）　市、县（市、区）人民政府工业和信息化部门负责提供电动车销售产品目录。
直接负责事项
-/
def check_148d9875ddd9_8 : Rule := ⟨.direct, "市、县（市、区）人民政府工业和信息化部门", "提供电动车销售产品目录"⟩
theorem rule_148d9875ddd9_8 (x : Record) :
    assess check_148d9875ddd9_8 x = .missing ↔
      x.inScope check_148d9875ddd9_8.office check_148d9875ddd9_8.matter = .yes ∧
      allocation check_148d9875ddd9_8 x = .yes ∧ x.performed check_148d9875ddd9_8.office check_148d9875ddd9_8.matter = .no :=
  missing_iff _ _
example : tests check_148d9875ddd9_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《晋城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce861293670a
原文节选
第五条（节选）　市场监督管理部门负责本行政区域内电梯安全监督管理工作。
直接负责事项
-/
def check_902c95b2f951_5 : Rule := ⟨.direct, "市场监督管理部门", "本行政区域内电梯安全监督管理工作"⟩
theorem rule_902c95b2f951_5 (x : Record) :
    assess check_902c95b2f951_5 x = .missing ↔
      x.inScope check_902c95b2f951_5.office check_902c95b2f951_5.matter = .yes ∧
      allocation check_902c95b2f951_5 x = .yes ∧ x.performed check_902c95b2f951_5.office check_902c95b2f951_5.matter = .no :=
  missing_iff _ _
example : tests check_902c95b2f951_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
