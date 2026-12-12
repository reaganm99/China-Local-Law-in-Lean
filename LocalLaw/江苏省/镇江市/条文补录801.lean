import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第五条（节选）　市、县级市（区）物业管理主管部门负责本行政区域内物业管理活动的监督管理工作。
直接负责事项
-/
def check_d7f796a17a9e_5 : Rule := ⟨.direct, "市、县级市（区）物业管理主管部门", "本行政区域内物业管理活动的监督管理工作"⟩
theorem rule_d7f796a17a9e_5 (x : Record) :
    assess check_d7f796a17a9e_5 x = .missing ↔
      x.inScope check_d7f796a17a9e_5.office check_d7f796a17a9e_5.matter = .yes ∧
      allocation check_d7f796a17a9e_5 x = .yes ∧ x.performed check_d7f796a17a9e_5.office check_d7f796a17a9e_5.matter = .no :=
  missing_iff _ _
example : tests check_d7f796a17a9e_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第四条（节选）　市交通运输主管部门负责监督和指导农村公路工作。
直接负责事项
-/
def check_55469f52a95f_4 : Rule := ⟨.direct, "市交通运输主管部门", "监督和指导农村公路工作"⟩
theorem rule_55469f52a95f_4 (x : Record) :
    assess check_55469f52a95f_4 x = .missing ↔
      x.inScope check_55469f52a95f_4.office check_55469f52a95f_4.matter = .yes ∧
      allocation check_55469f52a95f_4 x = .yes ∧ x.performed check_55469f52a95f_4.office check_55469f52a95f_4.matter = .no :=
  missing_iff _ _
example : tests check_55469f52a95f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第三十一条（节选）　辖市（区）交通运输主管部门负责县道养护。
直接负责事项
-/
def check_55469f52a95f_31 : Rule := ⟨.direct, "辖市（区）交通运输主管部门", "县道养护"⟩
theorem rule_55469f52a95f_31 (x : Record) :
    assess check_55469f52a95f_31 x = .missing ↔
      x.inScope check_55469f52a95f_31.office check_55469f52a95f_31.matter = .yes ∧
      allocation check_55469f52a95f_31 x = .yes ∧ x.performed check_55469f52a95f_31.office check_55469f52a95f_31.matter = .no :=
  missing_iff _ _
example : tests check_55469f52a95f_31 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《镇江市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738b6eaa0e2f
原文节选
第五条（节选）　自然资源和规划部门负责南朝陵墓石刻保护范围和建设控制地带的规划资源管理工作。
直接负责事项
-/
def check_c90b427a2c0c_5 : Rule := ⟨.direct, "自然资源和规划部门", "南朝陵墓石刻保护范围和建设控制地带的规划资源管理工作"⟩
theorem rule_c90b427a2c0c_5 (x : Record) :
    assess check_c90b427a2c0c_5 x = .missing ↔
      x.inScope check_c90b427a2c0c_5.office check_c90b427a2c0c_5.matter = .yes ∧
      allocation check_c90b427a2c0c_5 x = .yes ∧ x.performed check_c90b427a2c0c_5.office check_c90b427a2c0c_5.matter = .no :=
  missing_iff _ _
example : tests check_c90b427a2c0c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第四条（节选）　城乡规划主管部门负责历史文化名城保护规划管理工作。
直接负责事项
-/
def check_cb9e1d1b3a21_4 : Rule := ⟨.direct, "城乡规划主管部门", "历史文化名城保护规划管理工作"⟩
theorem rule_cb9e1d1b3a21_4 (x : Record) :
    assess check_cb9e1d1b3a21_4 x = .missing ↔
      x.inScope check_cb9e1d1b3a21_4.office check_cb9e1d1b3a21_4.matter = .yes ∧
      allocation check_cb9e1d1b3a21_4 x = .yes ∧ x.performed check_cb9e1d1b3a21_4.office check_cb9e1d1b3a21_4.matter = .no :=
  missing_iff _ _
example : tests check_cb9e1d1b3a21_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第八条（节选）　城乡规划主管部门负责编制本行政区域内历史城区、历史文化街区、历史地段和历史建筑保护规划。
直接负责事项
-/
def check_cb9e1d1b3a21_8 : Rule := ⟨.direct, "城乡规划主管部门", "编制本行政区域内历史城区、历史文化街区、历史地段和历史建筑保护规划"⟩
theorem rule_cb9e1d1b3a21_8 (x : Record) :
    assess check_cb9e1d1b3a21_8 x = .missing ↔
      x.inScope check_cb9e1d1b3a21_8.office check_cb9e1d1b3a21_8.matter = .yes ∧
      allocation check_cb9e1d1b3a21_8 x = .yes ∧ x.performed check_cb9e1d1b3a21_8.office check_cb9e1d1b3a21_8.matter = .no :=
  missing_iff _ _
example : tests check_cb9e1d1b3a21_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《镇江市城乡网格化社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a57021fd83182
原文节选
第四条（节选）　市、县级市（区）人民政府负责城乡网格化社会治理的统筹组织、协调、指导、监督工作。
直接负责事项
-/
def check_93acef6c4369_4 : Rule := ⟨.direct, "市、县级市（区）人民政府", "城乡网格化社会治理的统筹组织、协调、指导、监督工作"⟩
theorem rule_93acef6c4369_4 (x : Record) :
    assess check_93acef6c4369_4 x = .missing ↔
      x.inScope check_93acef6c4369_4.office check_93acef6c4369_4.matter = .yes ∧
      allocation check_93acef6c4369_4 x = .yes ∧ x.performed check_93acef6c4369_4.office check_93acef6c4369_4.matter = .no :=
  missing_iff _ _
example : tests check_93acef6c4369_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第五条（节选）　自然资源主管部门负责本行政区域内山体保护的统一监督管理和指导工作。
直接负责事项
-/
def check_f497d4000a5c_5 : Rule := ⟨.direct, "自然资源主管部门", "本行政区域内山体保护的统一监督管理和指导工作"⟩
theorem rule_f497d4000a5c_5 (x : Record) :
    assess check_f497d4000a5c_5 x = .missing ↔
      x.inScope check_f497d4000a5c_5.office check_f497d4000a5c_5.matter = .yes ∧
      allocation check_f497d4000a5c_5 x = .yes ∧ x.performed check_f497d4000a5c_5.office check_f497d4000a5c_5.matter = .no :=
  missing_iff _ _
example : tests check_f497d4000a5c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《镇江市工业固体废物管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f3220c0f51
原文节选
第五条（节选）　科技、公安、财政、交通运输、商务、应急管理、数据、市场监督管理、税务等部门按照各自职责做好工业固体废物污染环境防治的监督管理工作。
职责分工事项
-/
def check_422cbb0e73f5_5 : Rule := ⟨.allocated, "科技、公安、财政、交通运输、商务、应急管理、数据、市场监督管理、税务等部门", "做好工业固体废物污染环境防治的监督管理工作"⟩
theorem rule_422cbb0e73f5_5 (x : Record) :
    assess check_422cbb0e73f5_5 x = .missing ↔
      x.inScope check_422cbb0e73f5_5.office check_422cbb0e73f5_5.matter = .yes ∧
      allocation check_422cbb0e73f5_5 x = .yes ∧ x.performed check_422cbb0e73f5_5.office check_422cbb0e73f5_5.matter = .no :=
  missing_iff _ _
example : tests check_422cbb0e73f5_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第四十一条（节选）　农业农村、自然资源和规划、住房和城乡建设等部门按照各自职责做好农村房屋安全管理工作中的宅基地审批使用、建设规划许可和房屋质量指导监督等工作。
职责分工事项
-/
def check_c5fafa6f8ab2_41 : Rule := ⟨.allocated, "农业农村、自然资源和规划、住房和城乡建设等部门", "做好农村房屋安全管理工作中的宅基地审批使用、建设规划许可和房屋质量指导监督等工作"⟩
theorem rule_c5fafa6f8ab2_41 (x : Record) :
    assess check_c5fafa6f8ab2_41 x = .missing ↔
      x.inScope check_c5fafa6f8ab2_41.office check_c5fafa6f8ab2_41.matter = .yes ∧
      allocation check_c5fafa6f8ab2_41 x = .yes ∧ x.performed check_c5fafa6f8ab2_41.office check_c5fafa6f8ab2_41.matter = .no :=
  missing_iff _ _
example : tests check_c5fafa6f8ab2_41 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《镇江市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f1d7c92963
原文节选
第四条（节选）　住房和城乡建设主管部门负责房屋建筑及其附属设施建设和装修工程、市政基础设施工程、园林绿化工程、房屋征收拆除工程、预拌混凝土等扬尘污染防治监督管理工作。
直接负责事项
-/
def check_1e7b3b9168d1_4 : Rule := ⟨.direct, "住房和城乡建设主管部门", "房屋建筑及其附属设施建设和装修工程、市政基础设施工程、园林绿化工程、房屋征收拆除工程、预拌混凝土等扬尘污染防治监督管理工作"⟩
theorem rule_1e7b3b9168d1_4 (x : Record) :
    assess check_1e7b3b9168d1_4 x = .missing ↔
      x.inScope check_1e7b3b9168d1_4.office check_1e7b3b9168d1_4.matter = .yes ∧
      allocation check_1e7b3b9168d1_4 x = .yes ∧ x.performed check_1e7b3b9168d1_4.office check_1e7b3b9168d1_4.matter = .no :=
  missing_iff _ _
example : tests check_1e7b3b9168d1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《镇江市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739195ff03c3
原文节选
第四条（节选）　消防救援部门负责对本行政区域内的消防工作实施监督管理。
直接负责事项
-/
def check_5f98bc38da1f_4 : Rule := ⟨.direct, "消防救援部门", "对本行政区域内的消防工作实施监督管理"⟩
theorem rule_5f98bc38da1f_4 (x : Record) :
    assess check_5f98bc38da1f_4 x = .missing ↔
      x.inScope check_5f98bc38da1f_4.office check_5f98bc38da1f_4.matter = .yes ∧
      allocation check_5f98bc38da1f_4 x = .yes ∧ x.performed check_5f98bc38da1f_4.office check_5f98bc38da1f_4.matter = .no :=
  missing_iff _ _
example : tests check_5f98bc38da1f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文节选
第四条（节选）　市、县级市（区）特种设备安全监督管理部门负责本行政区域内电梯安全监督管理工作。
直接负责事项
-/
def check_e68a25aa4d11_4 : Rule := ⟨.direct, "市、县级市（区）特种设备安全监督管理部门", "本行政区域内电梯安全监督管理工作"⟩
theorem rule_e68a25aa4d11_4 (x : Record) :
    assess check_e68a25aa4d11_4 x = .missing ↔
      x.inScope check_e68a25aa4d11_4.office check_e68a25aa4d11_4.matter = .yes ∧
      allocation check_e68a25aa4d11_4 x = .yes ∧ x.performed check_e68a25aa4d11_4.office check_e68a25aa4d11_4.matter = .no :=
  missing_iff _ _
example : tests check_e68a25aa4d11_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《镇江市金山焦山北固山南山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f2c2983613
原文节选
第四条（节选）　有关部门按照各自职责，共同做好三山南山风景区的保护、监督和管理工作。
职责分工事项
-/
def check_16454eef4f5d_4 : Rule := ⟨.allocated, "有关部门", "共同做好三山南山风景区的保护、监督和管理工作"⟩
theorem rule_16454eef4f5d_4 (x : Record) :
    assess check_16454eef4f5d_4 x = .missing ↔
      x.inScope check_16454eef4f5d_4.office check_16454eef4f5d_4.matter = .yes ∧
      allocation check_16454eef4f5d_4 x = .yes ∧ x.performed check_16454eef4f5d_4.office check_16454eef4f5d_4.matter = .no :=
  missing_iff _ _
example : tests check_16454eef4f5d_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《镇江市非物质文化遗产项目代表性传承人条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
原文节选
第五条（节选）　教育、体育、旅游、卫生、宗教等部门按照各自职责共同做好非遗代表性传承人有关工作。
职责分工事项
-/
def check_7da007a04c20_5 : Rule := ⟨.allocated, "教育、体育、旅游、卫生、宗教等部门", "共同做好非遗代表性传承人有关工作"⟩
theorem rule_7da007a04c20_5 (x : Record) :
    assess check_7da007a04c20_5 x = .missing ↔
      x.inScope check_7da007a04c20_5.office check_7da007a04c20_5.matter = .yes ∧
      allocation check_7da007a04c20_5 x = .yes ∧ x.performed check_7da007a04c20_5.office check_7da007a04c20_5.matter = .no :=
  missing_iff _ _
example : tests check_7da007a04c20_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文节选
第五条（节选）　有关部门按照各自职责，共同做好镇江香醋保护、发展、监督和管理工作。
职责分工事项
-/
def check_f257aa95d353_5 : Rule := ⟨.allocated, "有关部门", "共同做好镇江香醋保护、发展、监督和管理工作"⟩
theorem rule_f257aa95d353_5 (x : Record) :
    assess check_f257aa95d353_5 x = .missing ↔
      x.inScope check_f257aa95d353_5.office check_f257aa95d353_5.matter = .yes ∧
      allocation check_f257aa95d353_5 x = .yes ∧ x.performed check_f257aa95d353_5.office check_f257aa95d353_5.matter = .no :=
  missing_iff _ _
example : tests check_f257aa95d353_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
