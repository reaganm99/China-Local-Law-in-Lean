import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《乌鲁木齐市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0cd8d35a63ab
原文节选
第四条（节选）　市、区（县）人民政府负责组织实施本区域公共文明行为建设工作。
直接负责事项
-/
def check_e38a1a1b5c30_4 : Rule := ⟨.direct, "市、区（县）人民政府", "组织实施本区域公共文明行为建设工作"⟩
theorem rule_e38a1a1b5c30_4 (x : Record) :
    assess check_e38a1a1b5c30_4 x = .missing ↔
      x.inScope check_e38a1a1b5c30_4.office check_e38a1a1b5c30_4.matter = .yes ∧
      allocation check_e38a1a1b5c30_4 x = .yes ∧ x.performed check_e38a1a1b5c30_4.office check_e38a1a1b5c30_4.matter = .no :=
  missing_iff _ _
example : tests check_e38a1a1b5c30_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第四条（节选）　市人民政府负责五年规划、计划、预算的编制、执行。
直接负责事项
-/
def check_55f0e797b17b_4 : Rule := ⟨.direct, "市人民政府", "五年规划、计划、预算的编制、执行"⟩
theorem rule_55f0e797b17b_4 (x : Record) :
    assess check_55f0e797b17b_4 x = .missing ↔
      x.inScope check_55f0e797b17b_4.office check_55f0e797b17b_4.matter = .yes ∧
      allocation check_55f0e797b17b_4 x = .yes ∧ x.performed check_55f0e797b17b_4.office check_55f0e797b17b_4.matter = .no :=
  missing_iff _ _
example : tests check_55f0e797b17b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第四条（节选）　市、县（区）人民政府有关部门应当按照各自职责，协同做好规划管理工作。
职责分工事项
-/
def check_4c38efe96492_4 : Rule := ⟨.allocated, "市、县（区）人民政府有关部门", "协同做好规划管理工作"⟩
theorem rule_4c38efe96492_4 (x : Record) :
    assess check_4c38efe96492_4 x = .missing ↔
      x.inScope check_4c38efe96492_4.office check_4c38efe96492_4.matter = .yes ∧
      allocation check_4c38efe96492_4 x = .yes ∧ x.performed check_4c38efe96492_4.office check_4c38efe96492_4.matter = .no :=
  missing_iff _ _
example : tests check_4c38efe96492_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第四条（节选）　市水务行政主管部门负责本市城市供水的统一监督管理工作。
直接负责事项
-/
def check_59caad0b5898_4 : Rule := ⟨.direct, "市水务行政主管部门", "本市城市供水的统一监督管理工作"⟩
theorem rule_59caad0b5898_4 (x : Record) :
    assess check_59caad0b5898_4 x = .missing ↔
      x.inScope check_59caad0b5898_4.office check_59caad0b5898_4.matter = .yes ∧
      allocation check_59caad0b5898_4 x = .yes ∧ x.performed check_59caad0b5898_4.office check_59caad0b5898_4.matter = .no :=
  missing_iff _ _
example : tests check_59caad0b5898_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第五条（节选）　市政工程、规划、公安、交通、工商、卫生、环保、物价、房地产、园林等有关管理部门按照各自的职责做好城市市容环境卫生管理工作。
职责分工事项
-/
def check_c566d4a0ec6d_5 : Rule := ⟨.allocated, "市政工程、规划、公安、交通、工商、卫生、环保、物价、房地产、园林等有关管理部门", "做好城市市容环境卫生管理工作"⟩
theorem rule_c566d4a0ec6d_5 (x : Record) :
    assess check_c566d4a0ec6d_5 x = .missing ↔
      x.inScope check_c566d4a0ec6d_5.office check_c566d4a0ec6d_5.matter = .yes ∧
      allocation check_c566d4a0ec6d_5 x = .yes ∧ x.performed check_c566d4a0ec6d_5.office check_c566d4a0ec6d_5.matter = .no :=
  missing_iff _ _
example : tests check_c566d4a0ec6d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第五条（节选）　市水务行政主管部门负责本市城市排水的统一监督管理工作。
直接负责事项
-/
def check_50a753d7c8bd_5 : Rule := ⟨.direct, "市水务行政主管部门", "本市城市排水的统一监督管理工作"⟩
theorem rule_50a753d7c8bd_5 (x : Record) :
    assess check_50a753d7c8bd_5 x = .missing ↔
      x.inScope check_50a753d7c8bd_5.office check_50a753d7c8bd_5.matter = .yes ∧
      allocation check_50a753d7c8bd_5 x = .yes ∧ x.performed check_50a753d7c8bd_5.office check_50a753d7c8bd_5.matter = .no :=
  missing_iff _ _
example : tests check_50a753d7c8bd_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第三条（节选）　区、县城市热力行政主管部门负责辖区内的城市热力管理工作。
直接负责事项
-/
def check_b5316fb27c78_3 : Rule := ⟨.direct, "区、县城市热力行政主管部门", "辖区内的城市热力管理工作"⟩
theorem rule_b5316fb27c78_3 (x : Record) :
    assess check_b5316fb27c78_3 x = .missing ↔
      x.inScope check_b5316fb27c78_3.office check_b5316fb27c78_3.matter = .yes ∧
      allocation check_b5316fb27c78_3 x = .yes ∧ x.performed check_b5316fb27c78_3.office check_b5316fb27c78_3.matter = .no :=
  missing_iff _ _
example : tests check_b5316fb27c78_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第五条（节选）　市城市绿化行政主管部门、区（县）园林主管部门负责本行政区域的城市绿化工作。
直接负责事项
-/
def check_ac4ce39fa7fc_5 : Rule := ⟨.direct, "市城市绿化行政主管部门、区（县）园林主管部门", "本行政区域的城市绿化工作"⟩
theorem rule_ac4ce39fa7fc_5 (x : Record) :
    assess check_ac4ce39fa7fc_5 x = .missing ↔
      x.inScope check_ac4ce39fa7fc_5.office check_ac4ce39fa7fc_5.matter = .yes ∧
      allocation check_ac4ce39fa7fc_5 x = .yes ∧ x.performed check_ac4ce39fa7fc_5.office check_ac4ce39fa7fc_5.matter = .no :=
  missing_iff _ _
example : tests check_ac4ce39fa7fc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市道路照明设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f
原文节选
第四条（节选）　市市政市容管理部门负责本市城市道路照明设施统一管理工作。
直接负责事项
-/
def check_8486c41c8afe_4 : Rule := ⟨.direct, "市市政市容管理部门", "本市城市道路照明设施统一管理工作"⟩
theorem rule_8486c41c8afe_4 (x : Record) :
    assess check_8486c41c8afe_4 x = .missing ↔
      x.inScope check_8486c41c8afe_4.office check_8486c41c8afe_4.matter = .yes ∧
      allocation check_8486c41c8afe_4 x = .yes ∧ x.performed check_8486c41c8afe_4.office check_8486c41c8afe_4.matter = .no :=
  missing_iff _ _
example : tests check_8486c41c8afe_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110
原文节选
第四条（节选）　规划、国土资源、建设、公安、交通、工商、水务、园林等部门应当按照各自的职责，协同做好城市道路的管理工作。
职责分工事项
-/
def check_5263dfcf94ea_4 : Rule := ⟨.allocated, "规划、国土资源、建设、公安、交通、工商、水务、园林等部门", "协同做好城市道路的管理工作"⟩
theorem rule_5263dfcf94ea_4 (x : Record) :
    assess check_5263dfcf94ea_4 x = .missing ↔
      x.inScope check_5263dfcf94ea_4.office check_5263dfcf94ea_4.matter = .yes ∧
      allocation check_5263dfcf94ea_4 x = .yes ∧ x.performed check_5263dfcf94ea_4.office check_5263dfcf94ea_4.matter = .no :=
  missing_iff _ _
example : tests check_5263dfcf94ea_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1
原文节选
第四条（节选）　发展和改革、公安、自然资源、市场监督管理、数字化发展、住房和城乡建设等有关部门应当按照各自职责做好客运出租汽车管理工作。
职责分工事项
-/
def check_1593c14a785c_4 : Rule := ⟨.allocated, "发展和改革、公安、自然资源、市场监督管理、数字化发展、住房和城乡建设等有关部门", "做好客运出租汽车管理工作"⟩
theorem rule_1593c14a785c_4 (x : Record) :
    assess check_1593c14a785c_4 x = .missing ↔
      x.inScope check_1593c14a785c_4.office check_1593c14a785c_4.matter = .yes ∧
      allocation check_1593c14a785c_4 x = .yes ∧ x.performed check_1593c14a785c_4.office check_1593c14a785c_4.matter = .no :=
  missing_iff _ _
example : tests check_1593c14a785c_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142
原文节选
第六条（节选）　老龄工作机构负责督促落实养老服务工作。
直接负责事项
-/
def check_8bd8b17d80c3_6 : Rule := ⟨.direct, "老龄工作机构", "督促落实养老服务工作"⟩
theorem rule_8bd8b17d80c3_6 (x : Record) :
    assess check_8bd8b17d80c3_6 x = .missing ↔
      x.inScope check_8bd8b17d80c3_6.office check_8bd8b17d80c3_6.matter = .yes ∧
      allocation check_8bd8b17d80c3_6 x = .yes ∧ x.performed check_8bd8b17d80c3_6.office check_8bd8b17d80c3_6.matter = .no :=
  missing_iff _ _
example : tests check_8bd8b17d80c3_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第四条（节选）　市发展和改革、环境保护、财政、规划、经济、房产、科技、国土资源、质量技术监督等部门应当在各自职责范围内，协助做好建筑节能管理工作。
职责分工事项
-/
def check_fcff33f0bec0_4 : Rule := ⟨.allocated, "市发展和改革、环境保护、财政、规划、经济、房产、科技、国土资源、质量技术监督等部门", "协助做好建筑节能管理工作"⟩
theorem rule_fcff33f0bec0_4 (x : Record) :
    assess check_fcff33f0bec0_4 x = .missing ↔
      x.inScope check_fcff33f0bec0_4.office check_fcff33f0bec0_4.matter = .yes ∧
      allocation check_fcff33f0bec0_4 x = .yes ∧ x.performed check_fcff33f0bec0_4.office check_fcff33f0bec0_4.matter = .no :=
  missing_iff _ _
example : tests check_fcff33f0bec0_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文节选
第四条（节选）　市城市管理行政主管部门负责本市户外广告设施设置的统一管理工作。
直接负责事项
-/
def check_b8a3b682fcd5_4 : Rule := ⟨.direct, "市城市管理行政主管部门", "本市户外广告设施设置的统一管理工作"⟩
theorem rule_b8a3b682fcd5_4 (x : Record) :
    assess check_b8a3b682fcd5_4 x = .missing ↔
      x.inScope check_b8a3b682fcd5_4.office check_b8a3b682fcd5_4.matter = .yes ∧
      allocation check_b8a3b682fcd5_4 x = .yes ∧ x.performed check_b8a3b682fcd5_4.office check_b8a3b682fcd5_4.matter = .no :=
  missing_iff _ _
example : tests check_b8a3b682fcd5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文节选
第四条（节选）　市城市管理委员会负责本市机动车停车场的统一监督管理工作。
直接负责事项
-/
def check_3d742c8d7643_4 : Rule := ⟨.direct, "市城市管理委员会", "本市机动车停车场的统一监督管理工作"⟩
theorem rule_3d742c8d7643_4 (x : Record) :
    assess check_3d742c8d7643_4 x = .missing ↔
      x.inScope check_3d742c8d7643_4.office check_3d742c8d7643_4.matter = .yes ∧
      allocation check_3d742c8d7643_4 x = .yes ∧ x.performed check_3d742c8d7643_4.office check_3d742c8d7643_4.matter = .no :=
  missing_iff _ _
example : tests check_3d742c8d7643_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第五条（节选）　公安机关交通管理、交通运输、市场监督管理、商务、农牧、林业、建设、城市管理、发展改革等相关行政主管部门应当按照各自职责，共同做好机动车和非道路移动机械排气污染防治工作。
职责分工事项
-/
def check_bb0aee8de5a2_5 : Rule := ⟨.allocated, "公安机关交通管理、交通运输、市场监督管理、商务、农牧、林业、建设、城市管理、发展改革等相关行政主管部门", "共同做好机动车和非道路移动机械排气污染防治工作"⟩
theorem rule_bb0aee8de5a2_5 (x : Record) :
    assess check_bb0aee8de5a2_5 x = .missing ↔
      x.inScope check_bb0aee8de5a2_5.office check_bb0aee8de5a2_5.matter = .yes ∧
      allocation check_bb0aee8de5a2_5 x = .yes ∧ x.performed check_bb0aee8de5a2_5.office check_bb0aee8de5a2_5.matter = .no :=
  missing_iff _ _
example : tests check_bb0aee8de5a2_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
原文节选
第三条（节选）　市人民政府水行政主管部门负责本市水资源的统一监督管理工作。
直接负责事项
-/
def check_d381e2ed950a_3 : Rule := ⟨.direct, "市人民政府水行政主管部门", "本市水资源的统一监督管理工作"⟩
theorem rule_d381e2ed950a_3 (x : Record) :
    assess check_d381e2ed950a_3 x = .missing ↔
      x.inScope check_d381e2ed950a_3.office check_d381e2ed950a_3.matter = .yes ∧
      allocation check_d381e2ed950a_3 x = .yes ∧ x.performed check_d381e2ed950a_3.office check_d381e2ed950a_3.matter = .no :=
  missing_iff _ _
example : tests check_d381e2ed950a_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第五条（节选）　发展和改革、住房和城乡建设、财政、自然资源、城市管理（行政执法）、水务等有关部门应当在各自的职责范围内，协同做好消防工作。
职责分工事项
-/
def check_1750f1c76530_5 : Rule := ⟨.allocated, "发展和改革、住房和城乡建设、财政、自然资源、城市管理（行政执法）、水务等有关部门", "协同做好消防工作"⟩
theorem rule_1750f1c76530_5 (x : Record) :
    assess check_1750f1c76530_5 x = .missing ↔
      x.inScope check_1750f1c76530_5.office check_1750f1c76530_5.matter = .yes ∧
      allocation check_1750f1c76530_5 x = .yes ∧ x.performed check_1750f1c76530_5.office check_1750f1c76530_5.matter = .no :=
  missing_iff _ _
example : tests check_1750f1c76530_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第四条（节选）　市房产行政管理部门负责全市物业管理活动的统一监督管理工作。
直接负责事项
-/
def check_5a700e25ed78_4 : Rule := ⟨.direct, "市房产行政管理部门", "全市物业管理活动的统一监督管理工作"⟩
theorem rule_5a700e25ed78_4 (x : Record) :
    assess check_5a700e25ed78_4 x = .missing ↔
      x.inScope check_5a700e25ed78_4.office check_5a700e25ed78_4.matter = .yes ∧
      allocation check_5a700e25ed78_4 x = .yes ∧ x.performed check_5a700e25ed78_4.office check_5a700e25ed78_4.matter = .no :=
  missing_iff _ _
example : tests check_5a700e25ed78_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第五条（节选）　区（县）水行政部门负责本辖区的节约用水管理工作。
直接负责事项
-/
def check_6ecc7719b904_5 : Rule := ⟨.direct, "区（县）水行政部门", "本辖区的节约用水管理工作"⟩
theorem rule_6ecc7719b904_5 (x : Record) :
    assess check_6ecc7719b904_5 x = .missing ↔
      x.inScope check_6ecc7719b904_5.office check_6ecc7719b904_5.matter = .yes ∧
      allocation check_6ecc7719b904_5 x = .yes ∧ x.performed check_6ecc7719b904_5.office check_6ecc7719b904_5.matter = .no :=
  missing_iff _ _
example : tests check_6ecc7719b904_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9444e39f6
原文节选
第四条（节选）　市公安机关交通管理部门负责本市行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_3be8499e9693_4 : Rule := ⟨.direct, "市公安机关交通管理部门", "本市行政区域内的道路交通安全管理工作"⟩
theorem rule_3be8499e9693_4 (x : Record) :
    assess check_3be8499e9693_4 x = .missing ↔
      x.inScope check_3be8499e9693_4.office check_3be8499e9693_4.matter = .yes ∧
      allocation check_3be8499e9693_4 x = .yes ∧ x.performed check_3be8499e9693_4.office check_3be8499e9693_4.matter = .no :=
  missing_iff _ _
example : tests check_3be8499e9693_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
原文节选
第三条（节选）　市发展和改革、公安、国家安全、交通运输、规划、自然资源、市场监督管理等部门按照各自职责，做好促进邮政业发展的相关工作。
职责分工事项
-/
def check_eb4dafc7cff9_3 : Rule := ⟨.allocated, "市发展和改革、公安、国家安全、交通运输、规划、自然资源、市场监督管理等部门", "做好促进邮政业发展的相关工作"⟩
theorem rule_eb4dafc7cff9_3 (x : Record) :
    assess check_eb4dafc7cff9_3 x = .missing ↔
      x.inScope check_eb4dafc7cff9_3.office check_eb4dafc7cff9_3.matter = .yes ∧
      allocation check_eb4dafc7cff9_3 x = .yes ∧ x.performed check_eb4dafc7cff9_3.office check_eb4dafc7cff9_3.matter = .no :=
  missing_iff _ _
example : tests check_eb4dafc7cff9_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文节选
第三条（节选）　市气象主管机构负责本市行政区域内的防雷减灾工作。
直接负责事项
-/
def check_4dbf274a3075_3 : Rule := ⟨.direct, "市气象主管机构", "本市行政区域内的防雷减灾工作"⟩
theorem rule_4dbf274a3075_3 (x : Record) :
    assess check_4dbf274a3075_3 x = .missing ↔
      x.inScope check_4dbf274a3075_3.office check_4dbf274a3075_3.matter = .yes ∧
      allocation check_4dbf274a3075_3 x = .yes ∧ x.performed check_4dbf274a3075_3.office check_4dbf274a3075_3.matter = .no :=
  missing_iff _ _
example : tests check_4dbf274a3075_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
