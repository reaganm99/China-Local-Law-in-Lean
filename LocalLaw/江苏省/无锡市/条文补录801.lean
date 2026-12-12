import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《无锡市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175881c53af5134
原文节选
第四条（节选）　市自然资源规划部门负责市辖区不动产登记工作；
直接负责事项
-/
def check_adf5ac18c003_4 : Rule := ⟨.direct, "市自然资源规划部门", "市辖区不动产登记工作"⟩
theorem rule_adf5ac18c003_4 (x : Record) :
    assess check_adf5ac18c003_4 x = .missing ↔
      x.inScope check_adf5ac18c003_4.office check_adf5ac18c003_4.matter = .yes ∧
      allocation check_adf5ac18c003_4 x = .yes ∧ x.performed check_adf5ac18c003_4.office check_adf5ac18c003_4.matter = .no :=
  missing_iff _ _
example : tests check_adf5ac18c003_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第三条（节选）　义务教育均衡发展坚持政府负责、城乡一体、促进公平、提高质量的原则。
直接负责事项
-/
def check_823bd5d3c5d8_3 : Rule := ⟨.direct, "义务教育均衡发展坚持政府", "、城乡一体、促进公平、提高质量的原则"⟩
theorem rule_823bd5d3c5d8_3 (x : Record) :
    assess check_823bd5d3c5d8_3 x = .missing ↔
      x.inScope check_823bd5d3c5d8_3.office check_823bd5d3c5d8_3.matter = .yes ∧
      allocation check_823bd5d3c5d8_3 x = .yes ∧ x.performed check_823bd5d3c5d8_3.office check_823bd5d3c5d8_3.matter = .no :=
  missing_iff _ _
example : tests check_823bd5d3c5d8_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第五条（节选）　市教育行政部门负责本市行政区域内义务教育均衡发展的综合协调和管理工作。
直接负责事项
-/
def check_823bd5d3c5d8_5 : Rule := ⟨.direct, "市教育行政部门", "本市行政区域内义务教育均衡发展的综合协调和管理工作"⟩
theorem rule_823bd5d3c5d8_5 (x : Record) :
    assess check_823bd5d3c5d8_5 x = .missing ↔
      x.inScope check_823bd5d3c5d8_5.office check_823bd5d3c5d8_5.matter = .yes ∧
      allocation check_823bd5d3c5d8_5 x = .yes ∧ x.performed check_823bd5d3c5d8_5.office check_823bd5d3c5d8_5.matter = .no :=
  missing_iff _ _
example : tests check_823bd5d3c5d8_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第三条（节选）　各有关部门在各自的职责范围内负责产品质量监督管理工作。
职责分工事项
-/
def check_c211ec5f449d_3 : Rule := ⟨.allocated, "各有关部门", "负责产品质量监督管理工作"⟩
theorem rule_c211ec5f449d_3 (x : Record) :
    assess check_c211ec5f449d_3 x = .missing ↔
      x.inScope check_c211ec5f449d_3.office check_c211ec5f449d_3.matter = .yes ∧
      allocation check_c211ec5f449d_3 x = .yes ∧ x.performed check_c211ec5f449d_3.office check_c211ec5f449d_3.matter = .no :=
  missing_iff _ _
example : tests check_c211ec5f449d_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第五条（节选）　市产品质量监督部门负责对企业质量体系认证和产品质量认证工作实施监督管理。
直接负责事项
-/
def check_c211ec5f449d_5 : Rule := ⟨.direct, "市产品质量监督部门", "对企业质量体系认证和产品质量认证工作实施监督管理"⟩
theorem rule_c211ec5f449d_5 (x : Record) :
    assess check_c211ec5f449d_5 x = .missing ↔
      x.inScope check_c211ec5f449d_5.office check_c211ec5f449d_5.matter = .yes ∧
      allocation check_c211ec5f449d_5 x = .yes ∧ x.performed check_c211ec5f449d_5.office check_c211ec5f449d_5.matter = .no :=
  missing_iff _ _
example : tests check_c211ec5f449d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第五条（节选）　交通运输部门负责组织开展低空飞行基础设施建设、飞行服务保障等工作。
直接负责事项
-/
def check_87fabaf35add_5 : Rule := ⟨.direct, "交通运输部门", "组织开展低空飞行基础设施建设、飞行服务保障等工作"⟩
theorem rule_87fabaf35add_5 (x : Record) :
    assess check_87fabaf35add_5 x = .missing ↔
      x.inScope check_87fabaf35add_5.office check_87fabaf35add_5.matter = .yes ∧
      allocation check_87fabaf35add_5 x = .yes ∧ x.performed check_87fabaf35add_5.office check_87fabaf35add_5.matter = .no :=
  missing_iff _ _
example : tests check_87fabaf35add_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2
原文节选
第三条（节选）　教育、公安、民政、住房城乡建设、农业农村、商务、文广旅游、卫生健康、应急、市场监管等部门按照各自职责共同做好体育经营活动的监督管理工作。
职责分工事项
-/
def check_5ca36d02107e_3 : Rule := ⟨.allocated, "教育、公安、民政、住房城乡建设、农业农村、商务、文广旅游、卫生健康、应急、市场监管等部门", "共同做好体育经营活动的监督管理工作"⟩
theorem rule_5ca36d02107e_3 (x : Record) :
    assess check_5ca36d02107e_3 x = .missing ↔
      x.inScope check_5ca36d02107e_3.office check_5ca36d02107e_3.matter = .yes ∧
      allocation check_5ca36d02107e_3 x = .yes ∧ x.performed check_5ca36d02107e_3.office check_5ca36d02107e_3.matter = .no :=
  missing_iff _ _
example : tests check_5ca36d02107e_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2
原文节选
第十七条（节选）　自然资源规划、住房城乡建设、市政园林、交通运输、消防等部门和机构按照各自职责，在规划审批、土地供应、建筑和房屋安全、消防安全等方面予以指导。
职责分工事项
-/
def check_5ca36d02107e_17 : Rule := ⟨.allocated, "自然资源规划、住房城乡建设、市政园林、交通运输、消防等部门和机构", "在规划审批、土地供应、建筑和房屋安全、消防安全等方面予以指导"⟩
theorem rule_5ca36d02107e_17 (x : Record) :
    assess check_5ca36d02107e_17 x = .missing ↔
      x.inScope check_5ca36d02107e_17.office check_5ca36d02107e_17.matter = .yes ∧
      allocation check_5ca36d02107e_17 x = .yes ∧ x.performed check_5ca36d02107e_17.office check_5ca36d02107e_17.matter = .no :=
  missing_iff _ _
example : tests check_5ca36d02107e_17 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第五条（节选）　发展改革、水利、生态环境、卫生健康、自然资源规划、住房城乡建设、市场监管、公安、交通运输、财政、农业农村、应急管理等有关部门应当按照各自职责，做好相关管理工作。
职责分工事项
-/
def check_6c0c2b241c1d_5 : Rule := ⟨.allocated, "发展改革、水利、生态环境、卫生健康、自然资源规划、住房城乡建设、市场监管、公安、交通运输、财政、农业农村、应急管理等有关部门", "做好相关管理工作"⟩
theorem rule_6c0c2b241c1d_5 (x : Record) :
    assess check_6c0c2b241c1d_5 x = .missing ↔
      x.inScope check_6c0c2b241c1d_5.office check_6c0c2b241c1d_5.matter = .yes ∧
      allocation check_6c0c2b241c1d_5 x = .yes ∧ x.performed check_6c0c2b241c1d_5.office check_6c0c2b241c1d_5.matter = .no :=
  missing_iff _ _
example : tests check_6c0c2b241c1d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第十五条（节选）　县级市、区交通运输主管部门负责县道的建设。
直接负责事项
-/
def check_583625fa1c80_15 : Rule := ⟨.direct, "县级市、区交通运输主管部门", "县道的建设"⟩
theorem rule_583625fa1c80_15 (x : Record) :
    assess check_583625fa1c80_15 x = .missing ↔
      x.inScope check_583625fa1c80_15.office check_583625fa1c80_15.matter = .yes ∧
      allocation check_583625fa1c80_15 x = .yes ∧ x.performed check_583625fa1c80_15.office check_583625fa1c80_15.matter = .no :=
  missing_iff _ _
example : tests check_583625fa1c80_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第四条（节选）　其他有关行政部门应当按照各自的职责，做好养犬管理工作。
职责分工事项
-/
def check_5109e43796b2_4 : Rule := ⟨.allocated, "其他有关行政部门", "做好养犬管理工作"⟩
theorem rule_5109e43796b2_4 (x : Record) :
    assess check_5109e43796b2_4 x = .missing ↔
      x.inScope check_5109e43796b2_4.office check_5109e43796b2_4.matter = .yes ∧
      allocation check_5109e43796b2_4 x = .yes ∧ x.performed check_5109e43796b2_4.office check_5109e43796b2_4.matter = .no :=
  missing_iff _ _
example : tests check_5109e43796b2_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第三十二条（节选）　工商行政管理部门负责对从事犬只经营活动的单位和个人进行管理和监督工作。
直接负责事项
-/
def check_5109e43796b2_32 : Rule := ⟨.direct, "工商行政管理部门", "对从事犬只经营活动的单位和个人进行管理和监督工作"⟩
theorem rule_5109e43796b2_32 (x : Record) :
    assess check_5109e43796b2_32 x = .missing ↔
      x.inScope check_5109e43796b2_32.office check_5109e43796b2_32.matter = .yes ∧
      allocation check_5109e43796b2_32 x = .yes ∧ x.performed check_5109e43796b2_32.office check_5109e43796b2_32.matter = .no :=
  missing_iff _ _
example : tests check_5109e43796b2_32 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第五条（节选）　有关部门按照各自职责做好相关专项规划、区域规划的拟订编制、组织实施、监测评估等工作。
职责分工事项
-/
def check_f20523b276f8_5 : Rule := ⟨.allocated, "有关部门", "做好相关专项规划、区域规划的拟订编制、组织实施、监测评估等工作"⟩
theorem rule_f20523b276f8_5 (x : Record) :
    assess check_f20523b276f8_5 x = .missing ↔
      x.inScope check_f20523b276f8_5.office check_f20523b276f8_5.matter = .yes ∧
      allocation check_f20523b276f8_5 x = .yes ∧ x.performed check_f20523b276f8_5.office check_f20523b276f8_5.matter = .no :=
  missing_iff _ _
example : tests check_f20523b276f8_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第五条（节选）　自然资源规划部门负责做好和美乡村建设的土地管理、监督和规划管理等工作。
直接负责事项
-/
def check_11cef00b7965_5 : Rule := ⟨.direct, "自然资源规划部门", "做好和美乡村建设的土地管理、监督和规划管理等工作"⟩
theorem rule_11cef00b7965_5 (x : Record) :
    assess check_11cef00b7965_5 x = .missing ↔
      x.inScope check_11cef00b7965_5.office check_11cef00b7965_5.matter = .yes ∧
      allocation check_11cef00b7965_5 x = .yes ∧ x.performed check_11cef00b7965_5.office check_11cef00b7965_5.matter = .no :=
  missing_iff _ _
example : tests check_11cef00b7965_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第五条（节选）　市、县级市人民政府地名委员会负责组织、协调本行政区域内的地名管理工作。
直接负责事项
-/
def check_38bfce2b8504_5 : Rule := ⟨.direct, "市、县级市人民政府地名委员会", "组织、协调本行政区域内的地名管理工作"⟩
theorem rule_38bfce2b8504_5 (x : Record) :
    assess check_38bfce2b8504_5 x = .missing ↔
      x.inScope check_38bfce2b8504_5.office check_38bfce2b8504_5.matter = .yes ∧
      allocation check_38bfce2b8504_5 x = .yes ∧ x.performed check_38bfce2b8504_5.office check_38bfce2b8504_5.matter = .no :=
  missing_iff _ _
example : tests check_38bfce2b8504_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第五条（节选）　市、县级市城市照明行政主管部门负责本行政区域内城市照明监督管理工作。
直接负责事项
-/
def check_40e31bcb6950_5 : Rule := ⟨.direct, "市、县级市城市照明行政主管部门", "本行政区域内城市照明监督管理工作"⟩
theorem rule_40e31bcb6950_5 (x : Record) :
    assess check_40e31bcb6950_5 x = .missing ↔
      x.inScope check_40e31bcb6950_5.office check_40e31bcb6950_5.matter = .yes ∧
      allocation check_40e31bcb6950_5 x = .yes ∧ x.performed check_40e31bcb6950_5.office check_40e31bcb6950_5.matter = .no :=
  missing_iff _ _
example : tests check_40e31bcb6950_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第六条（节选）　发展和改革、城乡规划、建设、财政、公安、城市管理、交通运输、住房保障和房产管理等部门应当按照各自职责，共同做好城市照明相关工作。
职责分工事项
-/
def check_40e31bcb6950_6 : Rule := ⟨.allocated, "发展和改革、城乡规划、建设、财政、公安、城市管理、交通运输、住房保障和房产管理等部门", "共同做好城市照明相关工作"⟩
theorem rule_40e31bcb6950_6 (x : Record) :
    assess check_40e31bcb6950_6 x = .missing ↔
      x.inScope check_40e31bcb6950_6.office check_40e31bcb6950_6.matter = .yes ∧
      allocation check_40e31bcb6950_6 x = .yes ∧ x.performed check_40e31bcb6950_6.office check_40e31bcb6950_6.matter = .no :=
  missing_iff _ _
example : tests check_40e31bcb6950_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第三条（节选）　镇人民政府、街道办事处和开发区（园区）管理机构负责本辖区内的城市绿化工作。
直接负责事项
-/
def check_de93a6ce8d7a_3 : Rule := ⟨.direct, "镇人民政府、街道办事处和开发区（园区）管理机构", "本辖区内的城市绿化工作"⟩
theorem rule_de93a6ce8d7a_3 (x : Record) :
    assess check_de93a6ce8d7a_3 x = .missing ↔
      x.inScope check_de93a6ce8d7a_3.office check_de93a6ce8d7a_3.matter = .yes ∧
      allocation check_de93a6ce8d7a_3 x = .yes ∧ x.performed check_de93a6ce8d7a_3.office check_de93a6ce8d7a_3.matter = .no :=
  missing_iff _ _
example : tests check_de93a6ce8d7a_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第四条（节选）　区市政行政主管部门负责职责和权限范围内的城市道路管理工作。
直接负责事项
-/
def check_c208b48f7dc5_4 : Rule := ⟨.direct, "区市政行政主管部门", "职责和权限范围内的城市道路管理工作"⟩
theorem rule_c208b48f7dc5_4 (x : Record) :
    assess check_c208b48f7dc5_4 x = .missing ↔
      x.inScope check_c208b48f7dc5_4.office check_c208b48f7dc5_4.matter = .yes ∧
      allocation check_c208b48f7dc5_4 x = .yes ∧ x.performed check_c208b48f7dc5_4.office check_c208b48f7dc5_4.matter = .no :=
  missing_iff _ _
example : tests check_c208b48f7dc5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市外送快餐卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf
原文节选
第三条（节选）　其他有关行政部门应当在各自职责范围内做好外送快餐的监督管理工作。
职责分工事项
-/
def check_4d530027a2df_3 : Rule := ⟨.allocated, "其他有关行政部门", "做好外送快餐的监督管理工作"⟩
theorem rule_4d530027a2df_3 (x : Record) :
    assess check_4d530027a2df_3 x = .missing ↔
      x.inScope check_4d530027a2df_3.office check_4d530027a2df_3.matter = .yes ∧
      allocation check_4d530027a2df_3 x = .yes ∧ x.performed check_4d530027a2df_3.office check_4d530027a2df_3.matter = .no :=
  missing_iff _ _
example : tests check_4d530027a2df_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第六条（节选）　市、县级市、区人民政府有关部门应当按照各自职责，共同做好见义勇为人员的奖励和保护工作。
职责分工事项
-/
def check_58f8394d5e5b_6 : Rule := ⟨.allocated, "市、县级市、区人民政府有关部门", "共同做好见义勇为人员的奖励和保护工作"⟩
theorem rule_58f8394d5e5b_6 (x : Record) :
    assess check_58f8394d5e5b_6 x = .missing ↔
      x.inScope check_58f8394d5e5b_6.office check_58f8394d5e5b_6.matter = .yes ∧
      allocation check_58f8394d5e5b_6 x = .yes ∧ x.performed check_58f8394d5e5b_6.office check_58f8394d5e5b_6.matter = .no :=
  missing_iff _ _
example : tests check_58f8394d5e5b_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第五条（节选）　城市管理部门负责本行政区域内的市容环卫管理工作。
直接负责事项
-/
def check_c19bf90261c5_5 : Rule := ⟨.direct, "城市管理部门", "本行政区域内的市容环卫管理工作"⟩
theorem rule_c19bf90261c5_5 (x : Record) :
    assess check_c19bf90261c5_5 x = .missing ↔
      x.inScope check_c19bf90261c5_5.office check_c19bf90261c5_5.matter = .yes ∧
      allocation check_c19bf90261c5_5 x = .yes ∧ x.performed check_c19bf90261c5_5.office check_c19bf90261c5_5.matter = .no :=
  missing_iff _ _
example : tests check_c19bf90261c5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第五条（节选）　住房城乡建设、市政园林、水利、交通运输等部门负责对本行业建设工程建筑垃圾源头减量以及相关污染环境防治等活动进行指导和监督管理。
直接负责事项
-/
def check_48608b8dc31b_5 : Rule := ⟨.direct, "住房城乡建设、市政园林、水利、交通运输等部门", "对本行业建设工程建筑垃圾源头减量以及相关污染环境防治等活动进行指导和监督管理"⟩
theorem rule_48608b8dc31b_5 (x : Record) :
    assess check_48608b8dc31b_5 x = .missing ↔
      x.inScope check_48608b8dc31b_5.office check_48608b8dc31b_5.matter = .yes ∧
      allocation check_48608b8dc31b_5 x = .yes ∧ x.performed check_48608b8dc31b_5.office check_48608b8dc31b_5.matter = .no :=
  missing_iff _ _
example : tests check_48608b8dc31b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第四条（节选）　市、县级市、区住房城乡建设部门负责本行政区域内建设工程安全生产监督管理工作；
直接负责事项
-/
def check_ba9e1a2068c9_4 : Rule := ⟨.direct, "市、县级市、区住房城乡建设部门", "本行政区域内建设工程安全生产监督管理工作"⟩
theorem rule_ba9e1a2068c9_4 (x : Record) :
    assess check_ba9e1a2068c9_4 x = .missing ↔
      x.inScope check_ba9e1a2068c9_4.office check_ba9e1a2068c9_4.matter = .yes ∧
      allocation check_ba9e1a2068c9_4 x = .yes ∧ x.performed check_ba9e1a2068c9_4.office check_ba9e1a2068c9_4.matter = .no :=
  missing_iff _ _
example : tests check_ba9e1a2068c9_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第四条（节选）　市、县级市、区住房城乡建设部门负责本行政区域内建设工程质量监督管理工作；
直接负责事项
-/
def check_baea46f1855e_4 : Rule := ⟨.direct, "市、县级市、区住房城乡建设部门", "本行政区域内建设工程质量监督管理工作"⟩
theorem rule_baea46f1855e_4 (x : Record) :
    assess check_baea46f1855e_4 x = .missing ↔
      x.inScope check_baea46f1855e_4.office check_baea46f1855e_4.matter = .yes ∧
      allocation check_baea46f1855e_4 x = .yes ∧ x.performed check_baea46f1855e_4.office check_baea46f1855e_4.matter = .no :=
  missing_iff _ _
example : tests check_baea46f1855e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第五条（节选）　市住房城乡建设部门负责本行政区域内房屋安全的统一指导和综合监督管理工作。
直接负责事项
-/
def check_f073d67d341c_5 : Rule := ⟨.direct, "市住房城乡建设部门", "本行政区域内房屋安全的统一指导和综合监督管理工作"⟩
theorem rule_f073d67d341c_5 (x : Record) :
    assess check_f073d67d341c_5 x = .missing ↔
      x.inScope check_f073d67d341c_5.office check_f073d67d341c_5.matter = .yes ∧
      allocation check_f073d67d341c_5 x = .yes ∧ x.performed check_f073d67d341c_5.office check_f073d67d341c_5.matter = .no :=
  missing_iff _ _
example : tests check_f073d67d341c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第四条（节选）　发展改革、自然资源规划、住房城乡建设、生态环境、水利、行政审批等部门应当按照各自的职责，协同做好排水管理工作。
职责分工事项
-/
def check_949201351e5f_4 : Rule := ⟨.allocated, "发展改革、自然资源规划、住房城乡建设、生态环境、水利、行政审批等部门", "协同做好排水管理工作"⟩
theorem rule_949201351e5f_4 (x : Record) :
    assess check_949201351e5f_4 x = .missing ↔
      x.inScope check_949201351e5f_4.office check_949201351e5f_4.matter = .yes ∧
      allocation check_949201351e5f_4 x = .yes ∧ x.performed check_949201351e5f_4.office check_949201351e5f_4.matter = .no :=
  missing_iff _ _
example : tests check_949201351e5f_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第二十条（节选）　市排水行政主管部门负责市区范围内排水许可证的核发和监管。
直接负责事项
-/
def check_949201351e5f_20 : Rule := ⟨.direct, "市排水行政主管部门", "市区范围内排水许可证的核发和监管"⟩
theorem rule_949201351e5f_20 (x : Record) :
    assess check_949201351e5f_20 x = .missing ↔
      x.inScope check_949201351e5f_20.office check_949201351e5f_20.matter = .yes ∧
      allocation check_949201351e5f_20 x = .yes ∧ x.performed check_949201351e5f_20.office check_949201351e5f_20.matter = .no :=
  missing_iff _ _
example : tests check_949201351e5f_20 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc44d9e663186
原文节选
第五条（节选）　市、县级市、区人民政府教育督导主管部门负责统筹、协调、指导本行政区域内的教育督导工作。
直接负责事项
-/
def check_a851c0dc8868_5 : Rule := ⟨.direct, "市、县级市、区人民政府教育督导主管部门", "统筹、协调、指导本行政区域内的教育督导工作"⟩
theorem rule_a851c0dc8868_5 (x : Record) :
    assess check_a851c0dc8868_5 x = .missing ↔
      x.inScope check_a851c0dc8868_5.office check_a851c0dc8868_5.matter = .yes ∧
      allocation check_a851c0dc8868_5 x = .yes ∧ x.performed check_a851c0dc8868_5.office check_a851c0dc8868_5.matter = .no :=
  missing_iff _ _
example : tests check_a851c0dc8868_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第五条（节选）　市、县级市、区数据主管部门负责统筹推进本行政区域内数字化转型工作。
直接负责事项
-/
def check_0274cc242b2c_5 : Rule := ⟨.direct, "市、县级市、区数据主管部门", "统筹推进本行政区域内数字化转型工作"⟩
theorem rule_0274cc242b2c_5 (x : Record) :
    assess check_0274cc242b2c_5 x = .missing ↔
      x.inScope check_0274cc242b2c_5.office check_0274cc242b2c_5.matter = .yes ∧
      allocation check_0274cc242b2c_5 x = .yes ∧ x.performed check_0274cc242b2c_5.office check_0274cc242b2c_5.matter = .no :=
  missing_iff _ _
example : tests check_0274cc242b2c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第五条（节选）　市、县级市、区旅游主管部门负责促进旅游业发展的指导、服务、协调以及相关管理工作。
直接负责事项
-/
def check_f83dc4fde213_5 : Rule := ⟨.direct, "市、县级市、区旅游主管部门", "促进旅游业发展的指导、服务、协调以及相关管理工作"⟩
theorem rule_f83dc4fde213_5 (x : Record) :
    assess check_f83dc4fde213_5 x = .missing ↔
      x.inScope check_f83dc4fde213_5.office check_f83dc4fde213_5.matter = .yes ∧
      allocation check_f83dc4fde213_5 x = .yes ∧ x.performed check_f83dc4fde213_5.office check_f83dc4fde213_5.matter = .no :=
  missing_iff _ _
example : tests check_f83dc4fde213_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第二十三条（节选）　旅游主管部门负责职责范围内旅游安全宣传教育、监督检查和应急管理等工作。
直接负责事项
-/
def check_59f5b49100cd_23 : Rule := ⟨.direct, "旅游主管部门", "职责范围内旅游安全宣传教育、监督检查和应急管理等工作"⟩
theorem rule_59f5b49100cd_23 (x : Record) :
    assess check_59f5b49100cd_23 x = .missing ↔
      x.inScope check_59f5b49100cd_23.office check_59f5b49100cd_23.matter = .yes ∧
      allocation check_59f5b49100cd_23 x = .yes ∧ x.performed check_59f5b49100cd_23.office check_59f5b49100cd_23.matter = .no :=
  missing_iff _ _
example : tests check_59f5b49100cd_23 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第三十一条（节选）　旅游主管部门负责旅游市场综合监管的具体工作。
直接负责事项
-/
def check_59f5b49100cd_31 : Rule := ⟨.direct, "旅游主管部门", "旅游市场综合监管的具体工作"⟩
theorem rule_59f5b49100cd_31 (x : Record) :
    assess check_59f5b49100cd_31 x = .missing ↔
      x.inScope check_59f5b49100cd_31.office check_59f5b49100cd_31.matter = .yes ∧
      allocation check_59f5b49100cd_31 x = .yes ∧ x.performed check_59f5b49100cd_31.office check_59f5b49100cd_31.matter = .no :=
  missing_iff _ _
example : tests check_59f5b49100cd_31 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市水土保持规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b722cbad449d1
原文节选
第三条（节选）　发展改革、财政、自然资源规划、生态环境、农业农村、住房城乡建设、交通运输、城市管理等部门按照各自职责，做好生产建设项目水土保持相关工作。
职责分工事项
-/
def check_75a4bf7afca4_3 : Rule := ⟨.allocated, "发展改革、财政、自然资源规划、生态环境、农业农村、住房城乡建设、交通运输、城市管理等部门", "做好生产建设项目水土保持相关工作"⟩
theorem rule_75a4bf7afca4_3 (x : Record) :
    assess check_75a4bf7afca4_3 x = .missing ↔
      x.inScope check_75a4bf7afca4_3.office check_75a4bf7afca4_3.matter = .yes ∧
      allocation check_75a4bf7afca4_3 x = .yes ∧ x.performed check_75a4bf7afca4_3.office check_75a4bf7afca4_3.matter = .no :=
  missing_iff _ _
example : tests check_75a4bf7afca4_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第五条（节选）　交通运输部门负责对船舶污染水域的防治等实施监督管理。
直接负责事项
-/
def check_163d6b0a7b41_5 : Rule := ⟨.direct, "交通运输部门", "对船舶污染水域的防治等实施监督管理"⟩
theorem rule_163d6b0a7b41_5 (x : Record) :
    assess check_163d6b0a7b41_5 x = .missing ↔
      x.inScope check_163d6b0a7b41_5.office check_163d6b0a7b41_5.matter = .yes ∧
      allocation check_163d6b0a7b41_5 x = .yes ∧ x.performed check_163d6b0a7b41_5.office check_163d6b0a7b41_5.matter = .no :=
  missing_iff _ _
example : tests check_163d6b0a7b41_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第五十八条（节选）　市、县级市、区人民政府负责组织突发水污染事件的预防准备、监测预警、应急处置、调查评估和事后恢复等工作；
直接负责事项
-/
def check_163d6b0a7b41_58 : Rule := ⟨.direct, "市、县级市、区人民政府", "组织突发水污染事件的预防准备、监测预警、应急处置、调查评估和事后恢复等工作"⟩
theorem rule_163d6b0a7b41_58 (x : Record) :
    assess check_163d6b0a7b41_58 x = .missing ↔
      x.inScope check_163d6b0a7b41_58.office check_163d6b0a7b41_58.matter = .yes ∧
      allocation check_163d6b0a7b41_58 x = .yes ∧ x.performed check_163d6b0a7b41_58.office check_163d6b0a7b41_58.matter = .no :=
  missing_iff _ _
example : tests check_163d6b0a7b41_58 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第五条（节选）　发展改革、自然资源规划、交通运输、住房城乡建设、生态环境、市政园林、城市管理、农业农村、文广旅游等部门应当按照各自职责做好河道管理的有关工作。
职责分工事项
-/
def check_5aba2b9d4b26_5 : Rule := ⟨.allocated, "发展改革、自然资源规划、交通运输、住房城乡建设、生态环境、市政园林、城市管理、农业农村、文广旅游等部门", "做好河道管理的有关工作"⟩
theorem rule_5aba2b9d4b26_5 (x : Record) :
    assess check_5aba2b9d4b26_5 x = .missing ↔
      x.inScope check_5aba2b9d4b26_5.office check_5aba2b9d4b26_5.matter = .yes ∧
      allocation check_5aba2b9d4b26_5 x = .yes ∧ x.performed check_5aba2b9d4b26_5.office check_5aba2b9d4b26_5.matter = .no :=
  missing_iff _ _
example : tests check_5aba2b9d4b26_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第七条（节选）　市、县级市测绘主管部门负责管理本级基础测绘。
直接负责事项
-/
def check_e4502911af3b_7 : Rule := ⟨.direct, "市、县级市测绘主管部门", "管理本级基础测绘"⟩
theorem rule_e4502911af3b_7 (x : Record) :
    assess check_e4502911af3b_7 x = .missing ↔
      x.inScope check_e4502911af3b_7.office check_e4502911af3b_7.matter = .yes ∧
      allocation check_e4502911af3b_7 x = .yes ∧ x.performed check_e4502911af3b_7.office check_e4502911af3b_7.matter = .no :=
  missing_iff _ _
example : tests check_e4502911af3b_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第三十四条（节选）　自然资源规划、民政、新闻出版、教育、市场监管、国家安全等部门按照各自职责分工，对地图及地图产品和地理信息市场实施监督管理。
职责分工事项
-/
def check_e4502911af3b_34 : Rule := ⟨.allocated, "自然资源规划、民政、新闻出版、教育、市场监管、国家安全等部门", "对地图及地图产品和地理信息市场实施监督管理"⟩
theorem rule_e4502911af3b_34 (x : Record) :
    assess check_e4502911af3b_34 x = .missing ↔
      x.inScope check_e4502911af3b_34.office check_e4502911af3b_34.matter = .yes ∧
      allocation check_e4502911af3b_34 x = .yes ∧ x.performed check_e4502911af3b_34.office check_e4502911af3b_34.matter = .no :=
  missing_iff _ _
example : tests check_e4502911af3b_34 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第四条（节选）　各级人民政府负责本行政区域内的消防工作。
直接负责事项
-/
def check_93335003cc38_4 : Rule := ⟨.direct, "各级人民政府", "本行政区域内的消防工作"⟩
theorem rule_93335003cc38_4 (x : Record) :
    assess check_93335003cc38_4 x = .missing ↔
      x.inScope check_93335003cc38_4.office check_93335003cc38_4.matter = .yes ∧
      allocation check_93335003cc38_4 x = .yes ∧ x.performed check_93335003cc38_4.office check_93335003cc38_4.matter = .no :=
  missing_iff _ _
example : tests check_93335003cc38_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第七条（节选）　水利部门负责湿地的水害防治、水土保持、水资源管理等工作。
直接负责事项
-/
def check_11af47361a40_7 : Rule := ⟨.direct, "水利部门", "湿地的水害防治、水土保持、水资源管理等工作"⟩
theorem rule_11af47361a40_7 (x : Record) :
    assess check_11af47361a40_7 x = .missing ↔
      x.inScope check_11af47361a40_7.office check_11af47361a40_7.matter = .yes ∧
      allocation check_11af47361a40_7 x = .yes ∧ x.performed check_11af47361a40_7.office check_11af47361a40_7.matter = .no :=
  missing_iff _ _
example : tests check_11af47361a40_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第四十三条（节选）　湿地行政主管部门以及水利、农业农村、生态环境等部门应当按照各自职责，对湿地进行动态监测。
职责分工事项
-/
def check_11af47361a40_43 : Rule := ⟨.allocated, "湿地行政主管部门以及水利、农业农村、生态环境等部门", "对湿地进行动态监测"⟩
theorem rule_11af47361a40_43 (x : Record) :
    assess check_11af47361a40_43 x = .missing ↔
      x.inScope check_11af47361a40_43.office check_11af47361a40_43.matter = .yes ∧
      allocation check_11af47361a40_43 x = .yes ∧ x.performed check_11af47361a40_43.office check_11af47361a40_43.matter = .no :=
  missing_iff _ _
example : tests check_11af47361a40_43 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第五条（节选）　市、县级市、区燃气主管部门负责本行政区域内的燃气管理工作。
直接负责事项
-/
def check_4034f05c8b82_5 : Rule := ⟨.direct, "市、县级市、区燃气主管部门", "本行政区域内的燃气管理工作"⟩
theorem rule_4034f05c8b82_5 (x : Record) :
    assess check_4034f05c8b82_5 x = .missing ↔
      x.inScope check_4034f05c8b82_5.office check_4034f05c8b82_5.matter = .yes ∧
      allocation check_4034f05c8b82_5 x = .yes ∧ x.performed check_4034f05c8b82_5.office check_4034f05c8b82_5.matter = .no :=
  missing_iff _ _
example : tests check_4034f05c8b82_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第四条（节选）　发展改革、民政、财政、自然资源规划、城市管理、公安、市政园林、人民防空等相关部门应当按照各自职责，共同做好物业管理活动的有关监督管理工作。
职责分工事项
-/
def check_0ff0fc08b1af_4 : Rule := ⟨.allocated, "发展改革、民政、财政、自然资源规划、城市管理、公安、市政园林、人民防空等相关部门", "共同做好物业管理活动的有关监督管理工作"⟩
theorem rule_0ff0fc08b1af_4 (x : Record) :
    assess check_0ff0fc08b1af_4 x = .missing ↔
      x.inScope check_0ff0fc08b1af_4.office check_0ff0fc08b1af_4.matter = .yes ∧
      allocation check_0ff0fc08b1af_4 x = .yes ∧ x.performed check_0ff0fc08b1af_4.office check_0ff0fc08b1af_4.matter = .no :=
  missing_iff _ _
example : tests check_0ff0fc08b1af_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第五十条（节选）　城市管理部门负责违法搭建、占道摆摊、损坏绿地、有关社会生活噪声超标等监督检查。
直接负责事项
-/
def check_0ff0fc08b1af_50 : Rule := ⟨.direct, "城市管理部门", "违法搭建、占道摆摊、损坏绿地、有关社会生活噪声超标等监督检查"⟩
theorem rule_0ff0fc08b1af_50 (x : Record) :
    assess check_0ff0fc08b1af_50 x = .missing ↔
      x.inScope check_0ff0fc08b1af_50.office check_0ff0fc08b1af_50.matter = .yes ∧
      allocation check_0ff0fc08b1af_50 x = .yes ∧ x.performed check_0ff0fc08b1af_50.office check_0ff0fc08b1af_50.matter = .no :=
  missing_iff _ _
example : tests check_0ff0fc08b1af_50 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第五十九条（节选）　城市管理、公安、市政园林、市场监管等行政管理部门应当按照各自职责，做好旧住宅小区管理的有关工作。
职责分工事项
-/
def check_0ff0fc08b1af_59 : Rule := ⟨.allocated, "城市管理、公安、市政园林、市场监管等行政管理部门", "做好旧住宅小区管理的有关工作"⟩
theorem rule_0ff0fc08b1af_59 (x : Record) :
    assess check_0ff0fc08b1af_59 x = .missing ↔
      x.inScope check_0ff0fc08b1af_59.office check_0ff0fc08b1af_59.matter = .yes ∧
      allocation check_0ff0fc08b1af_59 x = .yes ∧ x.performed check_0ff0fc08b1af_59.office check_0ff0fc08b1af_59.matter = .no :=
  missing_iff _ _
example : tests check_0ff0fc08b1af_59 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市生态补偿条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784
原文节选
第五条（节选）　财政部门负责组织生态补偿资金的预算编制执行、监督检查和重点项目绩效评价工作。
直接负责事项
-/
def check_1699a8a9a1bc_5 : Rule := ⟨.direct, "财政部门", "组织生态补偿资金的预算编制执行、监督检查和重点项目绩效评价工作"⟩
theorem rule_1699a8a9a1bc_5 (x : Record) :
    assess check_1699a8a9a1bc_5 x = .missing ↔
      x.inScope check_1699a8a9a1bc_5.office check_1699a8a9a1bc_5.matter = .yes ∧
      allocation check_1699a8a9a1bc_5 x = .yes ∧ x.performed check_1699a8a9a1bc_5.office check_1699a8a9a1bc_5.matter = .no :=
  missing_iff _ _
example : tests check_1699a8a9a1bc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第六条（节选）　住房城乡建设行政管理部门负责督促物业服务人开展生活垃圾分类工作。
直接负责事项
-/
def check_9e42d22ba14c_6 : Rule := ⟨.direct, "住房城乡建设行政管理部门", "督促物业服务人开展生活垃圾分类工作"⟩
theorem rule_9e42d22ba14c_6 (x : Record) :
    assess check_9e42d22ba14c_6 x = .missing ↔
      x.inScope check_9e42d22ba14c_6.office check_9e42d22ba14c_6.matter = .yes ∧
      allocation check_9e42d22ba14c_6 x = .yes ∧ x.performed check_9e42d22ba14c_6.office check_9e42d22ba14c_6.matter = .no :=
  missing_iff _ _
example : tests check_9e42d22ba14c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第四条（节选）　市场监督管理部门负责本行政区域内电梯安全监督管理工作。
直接负责事项
-/
def check_899c1a097606_4 : Rule := ⟨.direct, "市场监督管理部门", "本行政区域内电梯安全监督管理工作"⟩
theorem rule_899c1a097606_4 (x : Record) :
    assess check_899c1a097606_4 x = .missing ↔
      x.inScope check_899c1a097606_4.office check_899c1a097606_4.matter = .yes ∧
      allocation check_899c1a097606_4 x = .yes ∧ x.performed check_899c1a097606_4.office check_899c1a097606_4.matter = .no :=
  missing_iff _ _
example : tests check_899c1a097606_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e
原文节选
第二十七条（节选）　市场监管（知识产权）部门负责指导、协调知识产权评议工作。
直接负责事项
-/
def check_dbbea5e914b4_27 : Rule := ⟨.direct, "市场监管（知识产权）部门", "指导、协调知识产权评议工作"⟩
theorem rule_dbbea5e914b4_27 (x : Record) :
    assess check_dbbea5e914b4_27 x = .missing ↔
      x.inScope check_dbbea5e914b4_27.office check_dbbea5e914b4_27.matter = .yes ∧
      allocation check_dbbea5e914b4_27 x = .yes ∧ x.performed check_dbbea5e914b4_27.office check_dbbea5e914b4_27.matter = .no :=
  missing_iff _ _
example : tests check_dbbea5e914b4_27 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文节选
第四条（节选）　市、县级市、区卫生健康部门负责本行政区域内社会医疗机构的监督管理工作。
直接负责事项
-/
def check_ae5cdf40cfd9_4 : Rule := ⟨.direct, "市、县级市、区卫生健康部门", "本行政区域内社会医疗机构的监督管理工作"⟩
theorem rule_ae5cdf40cfd9_4 (x : Record) :
    assess check_ae5cdf40cfd9_4 x = .missing ↔
      x.inScope check_ae5cdf40cfd9_4.office check_ae5cdf40cfd9_4.matter = .yes ∧
      allocation check_ae5cdf40cfd9_4 x = .yes ∧ x.performed check_ae5cdf40cfd9_4.office check_ae5cdf40cfd9_4.matter = .no :=
  missing_iff _ _
example : tests check_ae5cdf40cfd9_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第五条（节选）　监察委员会、人民法院、人民检察院按照各自职责做好社会治理相关工作。
职责分工事项
-/
def check_db966d46a0bc_5 : Rule := ⟨.allocated, "监察委员会、人民法院、人民检察院", "做好社会治理相关工作"⟩
theorem rule_db966d46a0bc_5 (x : Record) :
    assess check_db966d46a0bc_5 x = .missing ↔
      x.inScope check_db966d46a0bc_5.office check_db966d46a0bc_5.matter = .yes ∧
      allocation check_db966d46a0bc_5 x = .yes ∧ x.performed check_db966d46a0bc_5.office check_db966d46a0bc_5.matter = .no :=
  missing_iff _ _
example : tests check_db966d46a0bc_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第二十一条（节选）　其他相关部门负责本部门处置突发事件所需应急物资和装备的采购、储备、管理工作。
直接负责事项
-/
def check_db966d46a0bc_21 : Rule := ⟨.direct, "其他相关部门", "本部门处置突发事件所需应急物资和装备的采购、储备、管理工作"⟩
theorem rule_db966d46a0bc_21 (x : Record) :
    assess check_db966d46a0bc_21 x = .missing ↔
      x.inScope check_db966d46a0bc_21.office check_db966d46a0bc_21.matter = .yes ∧
      allocation check_db966d46a0bc_21 x = .yes ∧ x.performed check_db966d46a0bc_21.office check_db966d46a0bc_21.matter = .no :=
  missing_iff _ _
example : tests check_db966d46a0bc_21 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第五条（节选）　市、县级市、区禁毒委员会负责组织、协调、指导本行政区域内社区戒毒康复工作。
直接负责事项
-/
def check_53e35a4c877b_5 : Rule := ⟨.direct, "市、县级市、区禁毒委员会", "组织、协调、指导本行政区域内社区戒毒康复工作"⟩
theorem rule_53e35a4c877b_5 (x : Record) :
    assess check_53e35a4c877b_5 x = .missing ↔
      x.inScope check_53e35a4c877b_5.office check_53e35a4c877b_5.matter = .yes ∧
      allocation check_53e35a4c877b_5 x = .yes ∧ x.performed check_53e35a4c877b_5.office check_53e35a4c877b_5.matter = .no :=
  missing_iff _ _
example : tests check_53e35a4c877b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805edb900ec5
原文节选
第四条（节选）　应急管理部门负责生产、经营烟花爆竹的监督管理工作。
直接负责事项
-/
def check_9ef4363a3ad0_4 : Rule := ⟨.direct, "应急管理部门", "生产、经营烟花爆竹的监督管理工作"⟩
theorem rule_9ef4363a3ad0_4 (x : Record) :
    assess check_9ef4363a3ad0_4 x = .missing ↔
      x.inScope check_9ef4363a3ad0_4.office check_9ef4363a3ad0_4.matter = .yes ∧
      allocation check_9ef4363a3ad0_4 x = .yes ∧ x.performed check_9ef4363a3ad0_4.office check_9ef4363a3ad0_4.matter = .no :=
  missing_iff _ _
example : tests check_9ef4363a3ad0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第七条（节选）　科技行政主管部门负责本行政区域内科技创新促进活动的组织协调和指导监督。
直接负责事项
-/
def check_89eadd110cc4_7 : Rule := ⟨.direct, "科技行政主管部门", "本行政区域内科技创新促进活动的组织协调和指导监督"⟩
theorem rule_89eadd110cc4_7 (x : Record) :
    assess check_89eadd110cc4_7 x = .missing ↔
      x.inScope check_89eadd110cc4_7.office check_89eadd110cc4_7.matter = .yes ∧
      allocation check_89eadd110cc4_7 x = .yes ∧ x.performed check_89eadd110cc4_7.office check_89eadd110cc4_7.matter = .no :=
  missing_iff _ _
example : tests check_89eadd110cc4_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第五条（节选）　发展改革、司法行政、财政、人力资源社会保障、退役军人、应急管理、市场监管等部门和消防救援机构在各自职责范围内，负责精神卫生相关工作。
职责分工事项
-/
def check_e19c0cc1029a_5 : Rule := ⟨.allocated, "发展改革、司法行政、财政、人力资源社会保障、退役军人、应急管理、市场监管等部门和消防救援机构", "负责精神卫生相关工作"⟩
theorem rule_e19c0cc1029a_5 (x : Record) :
    assess check_e19c0cc1029a_5 x = .missing ↔
      x.inScope check_e19c0cc1029a_5.office check_e19c0cc1029a_5.matter = .yes ∧
      allocation check_e19c0cc1029a_5 x = .yes ∧ x.performed check_e19c0cc1029a_5.office check_e19c0cc1029a_5.matter = .no :=
  missing_iff _ _
example : tests check_e19c0cc1029a_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第六条（节选）　教育部门负责职业教育的统筹协调和综合管理工作；
直接负责事项
-/
def check_1b9d89d6a25f_6 : Rule := ⟨.direct, "教育部门", "职业教育的统筹协调和综合管理工作"⟩
theorem rule_1b9d89d6a25f_6 (x : Record) :
    assess check_1b9d89d6a25f_6 x = .missing ↔
      x.inScope check_1b9d89d6a25f_6.office check_1b9d89d6a25f_6.matter = .yes ∧
      allocation check_1b9d89d6a25f_6 x = .yes ∧ x.performed check_1b9d89d6a25f_6.office check_1b9d89d6a25f_6.matter = .no :=
  missing_iff _ _
example : tests check_1b9d89d6a25f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第五条（节选）　市工业和信息化主管部门负责本行政区域内车联网发展促进工作的组织协调、统筹实施和指导监督。
直接负责事项
-/
def check_1449a441bb63_5 : Rule := ⟨.direct, "市工业和信息化主管部门", "本行政区域内车联网发展促进工作的组织协调、统筹实施和指导监督"⟩
theorem rule_1449a441bb63_5 (x : Record) :
    assess check_1449a441bb63_5 x = .missing ↔
      x.inScope check_1449a441bb63_5.office check_1449a441bb63_5.matter = .yes ∧
      allocation check_1449a441bb63_5 x = .yes ∧ x.performed check_1449a441bb63_5.office check_1449a441bb63_5.matter = .no :=
  missing_iff _ _
example : tests check_1449a441bb63_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
