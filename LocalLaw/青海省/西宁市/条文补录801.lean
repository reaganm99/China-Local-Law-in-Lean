import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文节选
第十四条（节选）　生态环境主管部门负责规模化养犬企业污染环境行为的查处。
直接负责事项
-/
def check_b4919a16664c_14 : Rule := ⟨.direct, "生态环境主管部门", "规模化养犬企业污染环境行为的查处"⟩
theorem rule_b4919a16664c_14 (x : Record) :
    assess check_b4919a16664c_14 x = .missing ↔
      x.inScope check_b4919a16664c_14.office check_b4919a16664c_14.matter = .yes ∧
      allocation check_b4919a16664c_14 x = .yes ∧ x.performed check_b4919a16664c_14.office check_b4919a16664c_14.matter = .no :=
  missing_iff _ _
example : tests check_b4919a16664c_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文节选
第四条（节选）　市、县（区）公安、市场监管、行政审批、税务等有关部门按照各自职责协同做好出租汽车客运管理工作。
职责分工事项
-/
def check_8dfa612722eb_4 : Rule := ⟨.allocated, "市、县（区）公安、市场监管、行政审批、税务等有关部门", "协同做好出租汽车客运管理工作"⟩
theorem rule_8dfa612722eb_4 (x : Record) :
    assess check_8dfa612722eb_4 x = .missing ↔
      x.inScope check_8dfa612722eb_4.office check_8dfa612722eb_4.matter = .yes ∧
      allocation check_8dfa612722eb_4 x = .yes ∧ x.performed check_8dfa612722eb_4.office check_8dfa612722eb_4.matter = .no :=
  missing_iff _ _
example : tests check_8dfa612722eb_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729
原文节选
第三条（节选）　市、县（区）人民政府城乡建设主管部门负责房屋建筑工程和市政工程施工活动噪声污染防治监督管理。
直接负责事项
-/
def check_c2cb99ba4d3c_3 : Rule := ⟨.direct, "市、县（区）人民政府城乡建设主管部门", "房屋建筑工程和市政工程施工活动噪声污染防治监督管理"⟩
theorem rule_c2cb99ba4d3c_3 (x : Record) :
    assess check_c2cb99ba4d3c_3 x = .missing ↔
      x.inScope check_c2cb99ba4d3c_3.office check_c2cb99ba4d3c_3.matter = .yes ∧
      allocation check_c2cb99ba4d3c_3 x = .yes ∧ x.performed check_c2cb99ba4d3c_3.office check_c2cb99ba4d3c_3.matter = .no :=
  missing_iff _ _
example : tests check_c2cb99ba4d3c_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第三条（节选）　市、县（区）自然资源规划主管部门负责本行政区域内的城乡规划管理工作。
直接负责事项
-/
def check_162beafa22b5_3 : Rule := ⟨.direct, "市、县（区）自然资源规划主管部门", "本行政区域内的城乡规划管理工作"⟩
theorem rule_162beafa22b5_3 (x : Record) :
    assess check_162beafa22b5_3 x = .missing ↔
      x.inScope check_162beafa22b5_3.office check_162beafa22b5_3.matter = .yes ∧
      allocation check_162beafa22b5_3 x = .yes ∧ x.performed check_162beafa22b5_3.office check_162beafa22b5_3.matter = .no :=
  missing_iff _ _
example : tests check_162beafa22b5_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第四十一条（节选）　县（区）人民政府负责辖区内未经规划许可的违法建设行为的查处。
直接负责事项
-/
def check_162beafa22b5_41 : Rule := ⟨.direct, "县（区）人民政府", "辖区内未经规划许可的违法建设行为的查处"⟩
theorem rule_162beafa22b5_41 (x : Record) :
    assess check_162beafa22b5_41 x = .missing ↔
      x.inScope check_162beafa22b5_41.office check_162beafa22b5_41.matter = .yes ∧
      allocation check_162beafa22b5_41 x = .yes ∧ x.performed check_162beafa22b5_41.office check_162beafa22b5_41.matter = .no :=
  missing_iff _ _
example : tests check_162beafa22b5_41 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第五条（节选）　市、县（区）人民政府城市供水主管部门和园区建设管理机构负责本行政区域内城市供水用水的监督管理。
直接负责事项
-/
def check_a9b90ffd6e59_5 : Rule := ⟨.direct, "市、县（区）人民政府城市供水主管部门和园区建设管理机构", "本行政区域内城市供水用水的监督管理"⟩
theorem rule_a9b90ffd6e59_5 (x : Record) :
    assess check_a9b90ffd6e59_5 x = .missing ↔
      x.inScope check_a9b90ffd6e59_5.office check_a9b90ffd6e59_5.matter = .yes ∧
      allocation check_a9b90ffd6e59_5 x = .yes ∧ x.performed check_a9b90ffd6e59_5.office check_a9b90ffd6e59_5.matter = .no :=
  missing_iff _ _
example : tests check_a9b90ffd6e59_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第六条（节选）　市园林绿化行政主管部门负责全市园林绿化工作。
直接负责事项
-/
def check_1afd785b7837_6 : Rule := ⟨.direct, "市园林绿化行政主管部门", "全市园林绿化工作"⟩
theorem rule_1afd785b7837_6 (x : Record) :
    assess check_1afd785b7837_6 x = .missing ↔
      x.inScope check_1afd785b7837_6.office check_1afd785b7837_6.matter = .yes ∧
      allocation check_1afd785b7837_6 x = .yes ∧ x.performed check_1afd785b7837_6.office check_1afd785b7837_6.matter = .no :=
  missing_iff _ _
example : tests check_1afd785b7837_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
原文节选
第四条（节选）　市发展改革、工业和信息化、财政、自然资源和规划、生态环境、城市管理、交通运输、水务、文化旅游广电、应急管理等有关部门按照各自职责做好管廊相关工作。
职责分工事项
-/
def check_fc1a75d9e9cf_4 : Rule := ⟨.allocated, "市发展改革、工业和信息化、财政、自然资源和规划、生态环境、城市管理、交通运输、水务、文化旅游广电、应急管理等有关部门", "做好管廊相关工作"⟩
theorem rule_fc1a75d9e9cf_4 (x : Record) :
    assess check_fc1a75d9e9cf_4 x = .missing ↔
      x.inScope check_fc1a75d9e9cf_4.office check_fc1a75d9e9cf_4.matter = .yes ∧
      allocation check_fc1a75d9e9cf_4 x = .yes ∧ x.performed check_fc1a75d9e9cf_4.office check_fc1a75d9e9cf_4.matter = .no :=
  missing_iff _ _
example : tests check_fc1a75d9e9cf_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第四条（节选）　市人民政府住房保障房产主管部门负责全市房地产开发经营活动的监督管理工作。
直接负责事项
-/
def check_9fb75a0608cc_4 : Rule := ⟨.direct, "市人民政府住房保障房产主管部门", "全市房地产开发经营活动的监督管理工作"⟩
theorem rule_9fb75a0608cc_4 (x : Record) :
    assess check_9fb75a0608cc_4 x = .missing ↔
      x.inScope check_9fb75a0608cc_4.office check_9fb75a0608cc_4.matter = .yes ∧
      allocation check_9fb75a0608cc_4 x = .yes ∧ x.performed check_9fb75a0608cc_4.office check_9fb75a0608cc_4.matter = .no :=
  missing_iff _ _
example : tests check_9fb75a0608cc_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西宁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f07250cce707c
原文节选
第六条（节选）　科技、财政、人力资源社会保障、数据等其他有关部门在各自职责范围内做好安全生产支持保障工作。
职责分工事项
-/
def check_19e1887cc19d_6 : Rule := ⟨.allocated, "科技、财政、人力资源社会保障、数据等其他有关部门", "做好安全生产支持保障工作"⟩
theorem rule_19e1887cc19d_6 (x : Record) :
    assess check_19e1887cc19d_6 x = .missing ↔
      x.inScope check_19e1887cc19d_6.office check_19e1887cc19d_6.matter = .yes ∧
      allocation check_19e1887cc19d_6 x = .yes ∧ x.performed check_19e1887cc19d_6.office check_19e1887cc19d_6.matter = .no :=
  missing_iff _ _
example : tests check_19e1887cc19d_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第五条（节选）　市市容环境卫生行政主管部门负责本市市容环境卫生管理工作。
直接负责事项
-/
def check_c1b654bc03ab_5 : Rule := ⟨.direct, "市市容环境卫生行政主管部门", "本市市容环境卫生管理工作"⟩
theorem rule_c1b654bc03ab_5 (x : Record) :
    assess check_c1b654bc03ab_5 x = .missing ↔
      x.inScope check_c1b654bc03ab_5.office check_c1b654bc03ab_5.matter = .yes ∧
      allocation check_c1b654bc03ab_5 x = .yes ∧ x.performed check_c1b654bc03ab_5.office check_c1b654bc03ab_5.matter = .no :=
  missing_iff _ _
example : tests check_c1b654bc03ab_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第五条（节选）　发展改革、水务、公安、交通运输、城管、工信、园林绿化、国防动员、生态环境、民政、市场监管等部门应当按照各自职责协同做好市政设施管理工作。
职责分工事项
-/
def check_972e51a6eb71_5 : Rule := ⟨.allocated, "发展改革、水务、公安、交通运输、城管、工信、园林绿化、国防动员、生态环境、民政、市场监管等部门", "协同做好市政设施管理工作"⟩
theorem rule_972e51a6eb71_5 (x : Record) :
    assess check_972e51a6eb71_5 x = .missing ↔
      x.inScope check_972e51a6eb71_5.office check_972e51a6eb71_5.matter = .yes ∧
      allocation check_972e51a6eb71_5 x = .yes ∧ x.performed check_972e51a6eb71_5.office check_972e51a6eb71_5.matter = .no :=
  missing_iff _ _
example : tests check_972e51a6eb71_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
原文节选
第六条（节选）　市、县（区）市政设施管理维护机构应当在各自职责范围内做好市政设施日常巡查、养护、维修等工作。
职责分工事项
-/
def check_972e51a6eb71_6 : Rule := ⟨.allocated, "市、县（区）市政设施管理维护机构", "做好市政设施日常巡查、养护、维修等工作"⟩
theorem rule_972e51a6eb71_6 (x : Record) :
    assess check_972e51a6eb71_6 x = .missing ↔
      x.inScope check_972e51a6eb71_6.office check_972e51a6eb71_6.matter = .yes ∧
      allocation check_972e51a6eb71_6 x = .yes ∧ x.performed check_972e51a6eb71_6.office check_972e51a6eb71_6.matter = .no :=
  missing_iff _ _
example : tests check_972e51a6eb71_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市建设工程抗震设防要求和地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d0c13ec81e49
原文节选
第四条（节选）　市地震工作主管部门负责本行政区域内建设工程抗震设防要求和地震安全性评价的监督管理工作。
直接负责事项
-/
def check_1d9a8cfb5862_4 : Rule := ⟨.direct, "市地震工作主管部门", "本行政区域内建设工程抗震设防要求和地震安全性评价的监督管理工作"⟩
theorem rule_1d9a8cfb5862_4 (x : Record) :
    assess check_1d9a8cfb5862_4 x = .missing ↔
      x.inScope check_1d9a8cfb5862_4.office check_1d9a8cfb5862_4.matter = .yes ∧
      allocation check_1d9a8cfb5862_4 x = .yes ∧ x.performed check_1d9a8cfb5862_4.office check_1d9a8cfb5862_4.matter = .no :=
  missing_iff _ _
example : tests check_1d9a8cfb5862_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第五条（节选）　市、县（区）人民政府发展改革部门负责本行政区域内建设示范中心城市工作。
直接负责事项
-/
def check_97d706d20909_5 : Rule := ⟨.direct, "市、县（区）人民政府发展改革部门", "本行政区域内建设示范中心城市工作"⟩
theorem rule_97d706d20909_5 (x : Record) :
    assess check_97d706d20909_5 x = .missing ↔
      x.inScope check_97d706d20909_5.office check_97d706d20909_5.matter = .yes ∧
      allocation check_97d706d20909_5 x = .yes ∧ x.performed check_97d706d20909_5.office check_97d706d20909_5.matter = .no :=
  missing_iff _ _
example : tests check_97d706d20909_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第六条（节选）　市科学技术行政管理部门负责本市行政区域内技术市场的监督管理工作。
直接负责事项
-/
def check_c66e1fa99fdb_6 : Rule := ⟨.direct, "市科学技术行政管理部门", "本市行政区域内技术市场的监督管理工作"⟩
theorem rule_c66e1fa99fdb_6 (x : Record) :
    assess check_c66e1fa99fdb_6 x = .missing ↔
      x.inScope check_c66e1fa99fdb_6.office check_c66e1fa99fdb_6.matter = .yes ∧
      allocation check_c66e1fa99fdb_6 x = .yes ∧ x.performed check_c66e1fa99fdb_6.office check_c66e1fa99fdb_6.matter = .no :=
  missing_iff _ _
example : tests check_c66e1fa99fdb_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西宁市服务行业环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4
原文节选
第四条（节选）　区生态环境主管部门负责本行政区域内服务行业环境保护的监督和管理工作。
直接负责事项
-/
def check_61f8618d7f65_4 : Rule := ⟨.direct, "区生态环境主管部门", "本行政区域内服务行业环境保护的监督和管理工作"⟩
theorem rule_61f8618d7f65_4 (x : Record) :
    assess check_61f8618d7f65_4 x = .missing ↔
      x.inScope check_61f8618d7f65_4.office check_61f8618d7f65_4.matter = .yes ∧
      allocation check_61f8618d7f65_4 x = .yes ∧ x.performed check_61f8618d7f65_4.office check_61f8618d7f65_4.matter = .no :=
  missing_iff _ _
example : tests check_61f8618d7f65_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第四条（节选）　公安、市场监管、自然资源规划、卫生健康、生态环境、城乡建设、城管、林草、民宗、物价等管理部门应当按照各自的职责，协助做好殡葬管理工作。
职责分工事项
-/
def check_907ec1880fad_4 : Rule := ⟨.allocated, "公安、市场监管、自然资源规划、卫生健康、生态环境、城乡建设、城管、林草、民宗、物价等管理部门", "协助做好殡葬管理工作"⟩
theorem rule_907ec1880fad_4 (x : Record) :
    assess check_907ec1880fad_4 x = .missing ↔
      x.inScope check_907ec1880fad_4.office check_907ec1880fad_4.matter = .yes ∧
      allocation check_907ec1880fad_4 x = .yes ∧ x.performed check_907ec1880fad_4.office check_907ec1880fad_4.matter = .no :=
  missing_iff _ _
example : tests check_907ec1880fad_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6266e2ec70d4
原文节选
第四条（节选）　市、县（区）人民政府有关部门在各自职责范围内，依法做好消防工作。
职责分工事项
-/
def check_628a85878e3b_4 : Rule := ⟨.allocated, "市、县（区）人民政府有关部门", "依法做好消防工作"⟩
theorem rule_628a85878e3b_4 (x : Record) :
    assess check_628a85878e3b_4 x = .missing ↔
      x.inScope check_628a85878e3b_4.office check_628a85878e3b_4.matter = .yes ∧
      allocation check_628a85878e3b_4 x = .yes ∧ x.performed check_628a85878e3b_4.office check_628a85878e3b_4.matter = .no :=
  missing_iff _ _
example : tests check_628a85878e3b_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6266e2ec70d4
原文节选
第十五条（节选）　消防救援机构负责火灾事故调查工作。
直接负责事项
-/
def check_628a85878e3b_15 : Rule := ⟨.direct, "消防救援机构", "火灾事故调查工作"⟩
theorem rule_628a85878e3b_15 (x : Record) :
    assess check_628a85878e3b_15 x = .missing ↔
      x.inScope check_628a85878e3b_15.office check_628a85878e3b_15.matter = .yes ∧
      allocation check_628a85878e3b_15 x = .yes ∧ x.performed check_628a85878e3b_15.office check_628a85878e3b_15.matter = .no :=
  missing_iff _ _
example : tests check_628a85878e3b_15 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第五条（节选）　市、县（区）物业管理行政主管部门负责本行政区域内物业管理活动的监督管理工作。
直接负责事项
-/
def check_0e50ab69a8e7_5 : Rule := ⟨.direct, "市、县（区）物业管理行政主管部门", "本行政区域内物业管理活动的监督管理工作"⟩
theorem rule_0e50ab69a8e7_5 (x : Record) :
    assess check_0e50ab69a8e7_5 x = .missing ↔
      x.inScope check_0e50ab69a8e7_5.office check_0e50ab69a8e7_5.matter = .yes ∧
      allocation check_0e50ab69a8e7_5 x = .yes ∧ x.performed check_0e50ab69a8e7_5.office check_0e50ab69a8e7_5.matter = .no :=
  missing_iff _ _
example : tests check_0e50ab69a8e7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第八条（节选）　生态环境主管部门负责监督管理有害垃圾收集、贮存、转移、处置过程中环境污染防治工作。
直接负责事项
-/
def check_31c67b253720_8 : Rule := ⟨.direct, "生态环境主管部门", "监督管理有害垃圾收集、贮存、转移、处置过程中环境污染防治工作"⟩
theorem rule_31c67b253720_8 (x : Record) :
    assess check_31c67b253720_8 x = .missing ↔
      x.inScope check_31c67b253720_8.office check_31c67b253720_8.matter = .yes ∧
      allocation check_31c67b253720_8 x = .yes ∧ x.performed check_31c67b253720_8.office check_31c67b253720_8.matter = .no :=
  missing_iff _ _
example : tests check_31c67b253720_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第六条（节选）　市、县（区）人民政府负责特种设备安全监督管理的部门是本行政区域内电梯安全监督管理的行政主管部门。
直接负责事项
-/
def check_fa6a11f072a8_6 : Rule := ⟨.direct, "市、县（区）人民政府", "特种设备安全监督管理的部门是本行政区域内电梯安全监督管理的行政主管部门"⟩
theorem rule_fa6a11f072a8_6 (x : Record) :
    assess check_fa6a11f072a8_6 x = .missing ↔
      x.inScope check_fa6a11f072a8_6.office check_fa6a11f072a8_6.matter = .yes ∧
      allocation check_fa6a11f072a8_6 x = .yes ∧ x.performed check_fa6a11f072a8_6.office check_fa6a11f072a8_6.matter = .no :=
  missing_iff _ _
example : tests check_fa6a11f072a8_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西宁市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864f23e23db
原文节选
第八条（节选）　社会治安综合治理委员会负责指导、协调社会治安综合治理工作。
直接负责事项
-/
def check_bafad276c53f_8 : Rule := ⟨.direct, "社会治安综合治理委员会", "指导、协调社会治安综合治理工作"⟩
theorem rule_bafad276c53f_8 (x : Record) :
    assess check_bafad276c53f_8 x = .missing ↔
      x.inScope check_bafad276c53f_8.office check_bafad276c53f_8.matter = .yes ∧
      allocation check_bafad276c53f_8 x = .yes ∧ x.performed check_bafad276c53f_8.office check_bafad276c53f_8.matter = .no :=
  missing_iff _ _
example : tests check_bafad276c53f_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西宁市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cfc4c1951fb7
原文节选
第十六条（节选）　市、县气象主管机构负责组织雷电灾害调查、统计、评估和鉴定工作。
直接负责事项
-/
def check_c9ecac3a64b9_16 : Rule := ⟨.direct, "市、县气象主管机构", "组织雷电灾害调查、统计、评估和鉴定工作"⟩
theorem rule_c9ecac3a64b9_16 (x : Record) :
    assess check_c9ecac3a64b9_16 x = .missing ↔
      x.inScope check_c9ecac3a64b9_16.office check_c9ecac3a64b9_16.matter = .yes ∧
      allocation check_c9ecac3a64b9_16 x = .yes ∧ x.performed check_c9ecac3a64b9_16.office check_c9ecac3a64b9_16.matter = .no :=
  missing_iff _ _
example : tests check_c9ecac3a64b9_16 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文节选
第五条（节选）　市市容环境卫生主管部门负责本市行政区域内城市餐厨垃圾收集、运输、处理监督的管理工作。
直接负责事项
-/
def check_d4c7f8dc6bba_5 : Rule := ⟨.direct, "市市容环境卫生主管部门", "本市行政区域内城市餐厨垃圾收集、运输、处理监督的管理工作"⟩
theorem rule_d4c7f8dc6bba_5 (x : Record) :
    assess check_d4c7f8dc6bba_5 x = .missing ↔
      x.inScope check_d4c7f8dc6bba_5.office check_d4c7f8dc6bba_5.matter = .yes ∧
      allocation check_d4c7f8dc6bba_5 x = .yes ∧ x.performed check_d4c7f8dc6bba_5.office check_d4c7f8dc6bba_5.matter = .no :=
  missing_iff _ _
example : tests check_d4c7f8dc6bba_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
