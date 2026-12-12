import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
原文节选
第十五条（节选）　市、县（区）交通运输主管部门应当建立完善出租汽车经营者、驾驶员信用管理和服务质量信誉考核制度，
建立与健全事项
-/
def check_8dfa612722eb_15 : Rule := ⟨.both, "市、县（区）交通运输主管部门", "出租汽车经营者、驾驶员信用管理和服务质量信誉考核制度"⟩
theorem rule_8dfa612722eb_15 (e : Evidence) :
    review check_8dfa612722eb_15 e = .missing ↔ gap check_8dfa612722eb_15 e :=
  gap_iff check_8dfa612722eb_15 e
example : tests check_8dfa612722eb_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第四条（节选）　市、区（县）人民政府应当将南北山绿化建设和管护资金纳入年度财政预算。
纳入或列入事项
-/
def check_313ea1f1c963_4 : Rule := ⟨.includeIn "年度财政预算", "市、区（县）人民政府", "南北山绿化建设和管护资金"⟩
theorem rule_313ea1f1c963_4 (e : Evidence) :
    review check_313ea1f1c963_4 e = .missing ↔ gap check_313ea1f1c963_4 e :=
  gap_iff check_313ea1f1c963_4 e
example : tests check_313ea1f1c963_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第五条（节选）　市、县（区）、乡（镇）人民政府应当将城乡规划的编制和管理经费纳入本级财政预算。
纳入或列入事项
-/
def check_162beafa22b5_5 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）、乡（镇）人民政府", "城乡规划的编制和管理经费"⟩
theorem rule_162beafa22b5_5 (e : Evidence) :
    review check_162beafa22b5_5 e = .missing ↔ gap check_162beafa22b5_5 e :=
  gap_iff check_162beafa22b5_5 e
example : tests check_162beafa22b5_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第四条（节选）　市、县（区）人民政府、园区管委会应当将发展城市供水事业纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_a9b90ffd6e59_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "市、县（区）人民政府、园区管委会", "发展城市供水事业"⟩
theorem rule_a9b90ffd6e59_4 (e : Evidence) :
    review check_a9b90ffd6e59_4 e = .missing ↔ gap check_a9b90ffd6e59_4 e :=
  gap_iff check_a9b90ffd6e59_4 e
example : tests check_a9b90ffd6e59_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第五条（节选）　市、县（区）人民政府、园区管委会应当把城市园林绿化事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_1afd785b7837_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府、园区管委会", "城市园林绿化事业"⟩
theorem rule_1afd785b7837_5 (e : Evidence) :
    review check_1afd785b7837_5 e = .missing ↔ gap check_1afd785b7837_5 e :=
  gap_iff check_1afd785b7837_5 e
example : tests check_1afd785b7837_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文节选
第十七条（节选）　市城建档案馆应当制定城建档案的接收标准，
制定文件
-/
def check_a064dd8dea17_17 : Rule := ⟨.formulate, "市城建档案馆", "城建档案的接收标准"⟩
theorem rule_a064dd8dea17_17 (e : Evidence) :
    review check_a064dd8dea17_17 e = .missing ↔ gap check_a064dd8dea17_17 e :=
  gap_iff check_a064dd8dea17_17 e
example : tests check_a064dd8dea17_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第九条（节选）　市、县（区）人民政府应当完善大气污染举报制度，
健全或完善事项
-/
def check_28e72d5853b2_9 : Rule := ⟨.improve, "市、县（区）人民政府", "大气污染举报制度"⟩
theorem rule_28e72d5853b2_9 (e : Evidence) :
    review check_28e72d5853b2_9 e = .missing ↔ gap check_28e72d5853b2_9 e :=
  gap_iff check_28e72d5853b2_9 e
example : tests check_28e72d5853b2_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第十四条（节选）　向大气排放污染物的企业事业单位和其他生产经营者，应当建立大气污染防治和污染物排放管理责任制度，
建立或设立事项
-/
def check_28e72d5853b2_14 : Rule := ⟨.establish, "向大气排放污染物的企业事业单位和其他生产经营者，", "大气污染防治和污染物排放管理责任制度"⟩
theorem rule_28e72d5853b2_14 (e : Evidence) :
    review check_28e72d5853b2_14 e = .missing ↔ gap check_28e72d5853b2_14 e :=
  gap_iff check_28e72d5853b2_14 e
example : tests check_28e72d5853b2_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第四十条（节选）　从事房屋建筑、市政基础设施建设、河道整治、建筑物拆除、园林绿化等活动，建设单位应当制定扬尘污染防治方案，
制定文件
-/
def check_28e72d5853b2_40 : Rule := ⟨.formulate, "从事房屋建筑、市政基础设施建设、河道整治、建筑物拆除、园林绿化等活动，建设单位", "扬尘污染防治方案"⟩
theorem rule_28e72d5853b2_40 (e : Evidence) :
    review check_28e72d5853b2_40 e = .missing ↔ gap check_28e72d5853b2_40 e :=
  gap_iff check_28e72d5853b2_40 e
example : tests check_28e72d5853b2_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第四条（节选）　市、区（县）人民政府、经济技术开发区所属园区管委会应当将市容环境卫生事业纳入国民经济和社会发展规划和年度计划，
纳入或列入事项
-/
def check_c1b654bc03ab_4 : Rule := ⟨.includeIn "国民经济和社会发展规划和年度计划", "市、区（县）人民政府、经济技术开发区所属园区管委会", "市容环境卫生事业"⟩
theorem rule_c1b654bc03ab_4 (e : Evidence) :
    review check_c1b654bc03ab_4 e = .missing ↔ gap check_c1b654bc03ab_4 e :=
  gap_iff check_c1b654bc03ab_4 e
example : tests check_c1b654bc03ab_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第三十二条（节选）　市、县（区）人民政府应当将建设示范中心城市所需工作经费纳入本级财政预算，
纳入或列入事项
-/
def check_97d706d20909_32 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "建设示范中心城市所需工作经费"⟩
theorem rule_97d706d20909_32 (e : Evidence) :
    review check_97d706d20909_32 e = .missing ↔ gap check_97d706d20909_32 e :=
  gap_iff check_97d706d20909_32 e
example : tests check_97d706d20909_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第三十九条（节选）　市、县（区）人民政府、园区管委会应当建立绿色发展监督员制度，
建立或设立事项
-/
def check_1445905ad4fa_39 : Rule := ⟨.establish, "市、县（区）人民政府、园区管委会", "绿色发展监督员制度"⟩
theorem rule_1445905ad4fa_39 (e : Evidence) :
    review check_1445905ad4fa_39 e = .missing ↔ gap check_1445905ad4fa_39 e :=
  gap_iff check_1445905ad4fa_39 e
example : tests check_1445905ad4fa_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第四十条（节选）　市、县（区）人民政府应当建立绿色评估机制，
建立或设立事项
-/
def check_1445905ad4fa_40 : Rule := ⟨.establish, "市、县（区）人民政府", "绿色评估机制"⟩
theorem rule_1445905ad4fa_40 (e : Evidence) :
    review check_1445905ad4fa_40 e = .missing ↔ gap check_1445905ad4fa_40 e :=
  gap_iff check_1445905ad4fa_40 e
example : tests check_1445905ad4fa_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第四十一条（节选）　市、县（区）人民政府、园区管委会应当建立政府投资项目绿色发展符合性评价机制，
建立或设立事项
-/
def check_1445905ad4fa_41 : Rule := ⟨.establish, "市、县（区）人民政府、园区管委会", "政府投资项目绿色发展符合性评价机制"⟩
theorem rule_1445905ad4fa_41 (e : Evidence) :
    review check_1445905ad4fa_41 e = .missing ↔ gap check_1445905ad4fa_41 e :=
  gap_iff check_1445905ad4fa_41 e
example : tests check_1445905ad4fa_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71
原文节选
第六条（节选）　学校应当将控制吸烟的宣传教育纳入学校健康教育计划，
纳入或列入事项
-/
def check_6468c4915423_6 : Rule := ⟨.includeIn "学校健康教育计划", "学校", "控制吸烟的宣传教育"⟩
theorem rule_6468c4915423_6 (e : Evidence) :
    review check_6468c4915423_6 e = .missing ↔ gap check_6468c4915423_6 e :=
  gap_iff check_6468c4915423_6 e
example : tests check_6468c4915423_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71
原文节选
第七条（节选）　各单位应当将创建无烟环境纳入日常管理工作。
纳入或列入事项
-/
def check_6468c4915423_7 : Rule := ⟨.includeIn "日常管理工作", "各单位", "创建无烟环境"⟩
theorem rule_6468c4915423_7 (e : Evidence) :
    review check_6468c4915423_7 e = .missing ↔ gap check_6468c4915423_7 e :=
  gap_iff check_6468c4915423_7 e
example : tests check_6468c4915423_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
原文节选
第六条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划及年度计划，
纳入或列入事项
-/
def check_c36ce0762149_6 : Rule := ⟨.includeIn "国民经济和社会发展规划及年度计划", "市、县（区）人民政府", "文明行为促进工作"⟩
theorem rule_c36ce0762149_6 (e : Evidence) :
    review check_c36ce0762149_6 e = .missing ↔ gap check_c36ce0762149_6 e :=
  gap_iff check_c36ce0762149_6 e
example : tests check_c36ce0762149_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第二十一条（节选）　市、县（区）人民政府应当健全完善综合研判机制，
健全或完善事项
-/
def check_2940e00c9d87_21 : Rule := ⟨.improve, "市、县（区）人民政府", "完善综合研判机制"⟩
theorem rule_2940e00c9d87_21 (e : Evidence) :
    review check_2940e00c9d87_21 e = .missing ↔ gap check_2940e00c9d87_21 e :=
  gap_iff check_2940e00c9d87_21 e
example : tests check_2940e00c9d87_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第二十五条（节选）　12345热线工作机构应当建立知识库内容更新机制，
建立或设立事项
-/
def check_2940e00c9d87_25 : Rule := ⟨.establish, "12345热线工作机构", "知识库内容更新机制"⟩
theorem rule_2940e00c9d87_25 (e : Evidence) :
    review check_2940e00c9d87_25 e = .missing ↔ gap check_2940e00c9d87_25 e :=
  gap_iff check_2940e00c9d87_25 e
example : tests check_2940e00c9d87_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第二十六条（节选）　本市应当建立健全有诉必应马上办工作考核评价机制，
建立与健全事项
-/
def check_2940e00c9d87_26 : Rule := ⟨.both, "本市", "有诉必应马上办工作考核评价机制"⟩
theorem rule_2940e00c9d87_26 (e : Evidence) :
    review check_2940e00c9d87_26 e = .missing ↔ gap check_2940e00c9d87_26 e :=
  gap_iff check_2940e00c9d87_26 e
example : tests check_2940e00c9d87_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第二十八条（节选）　市、县（区）人民政府应当将有诉必应马上办工作经费纳入本级财政预算。
纳入或列入事项
-/
def check_2940e00c9d87_28 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "有诉必应马上办工作经费"⟩
theorem rule_2940e00c9d87_28 (e : Evidence) :
    review check_2940e00c9d87_28 e = .missing ↔ gap check_2940e00c9d87_28 e :=
  gap_iff check_2940e00c9d87_28 e
example : tests check_2940e00c9d87_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第五条（节选）　市、县（区）人民政府应当把殡葬设施的建设纳入当地城乡建设规划和基本建设计划。
纳入或列入事项
-/
def check_907ec1880fad_5 : Rule := ⟨.includeIn "当地城乡建设规划和基本建设计划", "市、县（区）人民政府", "殡葬设施的建设"⟩
theorem rule_907ec1880fad_5 (e : Evidence) :
    review check_907ec1880fad_5 e = .missing ↔ gap check_907ec1880fad_5 e :=
  gap_iff check_907ec1880fad_5 e
example : tests check_907ec1880fad_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第二十一条（节选）　殡仪馆、医疗机构和其他有保管遗体业务的单位应当建立尸体登记制度，
建立或设立事项
-/
def check_907ec1880fad_21 : Rule := ⟨.establish, "殡仪馆、医疗机构和其他有保管遗体业务的单位", "尸体登记制度"⟩
theorem rule_907ec1880fad_21 (e : Evidence) :
    review check_907ec1880fad_21 e = .missing ↔ gap check_907ec1880fad_21 e :=
  gap_iff check_907ec1880fad_21 e
example : tests check_907ec1880fad_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
原文节选
第十二条（节选）　市、县（区）人民政府应当建立水资源联合调度机制，
建立或设立事项
-/
def check_87d5b40165a1_12 : Rule := ⟨.establish, "市、县（区）人民政府", "水资源联合调度机制"⟩
theorem rule_87d5b40165a1_12 (e : Evidence) :
    review check_87d5b40165a1_12 e = .missing ↔ gap check_87d5b40165a1_12 e :=
  gap_iff check_87d5b40165a1_12 e
example : tests check_87d5b40165a1_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
原文节选
第二十一条（节选）　新建、扩建、改建建设项目，应当制定节水方案，
制定文件
-/
def check_87d5b40165a1_21 : Rule := ⟨.formulate, "新建、扩建、改建建设项目，", "节水方案"⟩
theorem rule_87d5b40165a1_21 (e : Evidence) :
    review check_87d5b40165a1_21 e = .missing ↔ gap check_87d5b40165a1_21 e :=
  gap_iff check_87d5b40165a1_21 e
example : tests check_87d5b40165a1_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
原文节选
第五条（节选）　市、县（区）人民政府应当将湟水流域水生态环境保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_6ace1ba4279a_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "湟水流域水生态环境保护工作"⟩
theorem rule_6ace1ba4279a_5 (e : Evidence) :
    review check_6ace1ba4279a_5 e = .missing ↔ gap check_6ace1ba4279a_5 e :=
  gap_iff check_6ace1ba4279a_5 e
example : tests check_6ace1ba4279a_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第五十八条（节选）　对配套设施设备不齐全的老旧住宅区，市、县（区）级以上人民政府应当制定老旧住宅区物业改造规划和年度实施计划，
制定文件
-/
def check_0e50ab69a8e7_58 : Rule := ⟨.formulate, "对配套设施设备不齐全的老旧住宅区，市、县（区）级以上人民政府", "老旧住宅区物业改造规划和年度实施计划"⟩
theorem rule_0e50ab69a8e7_58 (e : Evidence) :
    review check_0e50ab69a8e7_58 e = .missing ↔ gap check_0e50ab69a8e7_58 e :=
  gap_iff check_0e50ab69a8e7_58 e
example : tests check_0e50ab69a8e7_58 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
原文节选
第五十九条（节选）　市、县（区）人民政府应当建立和完善物业管理工作奖惩机制，
建立与健全事项
-/
def check_0e50ab69a8e7_59 : Rule := ⟨.both, "市、县（区）人民政府", "物业管理工作奖惩机制"⟩
theorem rule_0e50ab69a8e7_59 (e : Evidence) :
    review check_0e50ab69a8e7_59 e = .missing ↔ gap check_0e50ab69a8e7_59 e :=
  gap_iff check_0e50ab69a8e7_59 e
example : tests check_0e50ab69a8e7_59 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第二十三条（节选）　市、县（区）人民政府应当将应对气候变化和控制温室气体排放纳入中长期发展规划，
纳入或列入事项
-/
def check_666ea80f18bf_23 : Rule := ⟨.includeIn "中长期发展规划", "市、县（区）人民政府", "应对气候变化和控制温室气体排放"⟩
theorem rule_666ea80f18bf_23 (e : Evidence) :
    review check_666ea80f18bf_23 e = .missing ↔ gap check_666ea80f18bf_23 e :=
  gap_iff check_666ea80f18bf_23 e
example : tests check_666ea80f18bf_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第十一条（节选）　市、县（区）人民政府应当建立生活垃圾分类激励机制。
建立或设立事项
-/
def check_31c67b253720_11 : Rule := ⟨.establish, "市、县（区）人民政府", "生活垃圾分类激励机制"⟩
theorem rule_31c67b253720_11 (e : Evidence) :
    review check_31c67b253720_11 e = .missing ↔ gap check_31c67b253720_11 e :=
  gap_iff check_31c67b253720_11 e
example : tests check_31c67b253720_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第十八条（节选）　市、县（区）人民政府应当制定可回收物回收利用的扶持政策，
制定文件
-/
def check_31c67b253720_18 : Rule := ⟨.formulate, "市、县（区）人民政府", "可回收物回收利用的扶持政策"⟩
theorem rule_31c67b253720_18 (e : Evidence) :
    review check_31c67b253720_18 e = .missing ↔ gap check_31c67b253720_18 e :=
  gap_iff check_31c67b253720_18 e
example : tests check_31c67b253720_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第三十七条（节选）　市、县（区）人民政府负责特种设备安全监督管理的部门应当建立健全电梯管理信用档案，
建立与健全事项
-/
def check_fa6a11f072a8_37 : Rule := ⟨.both, "市、县（区）人民政府负责特种设备安全监督管理的部门", "电梯管理信用档案"⟩
theorem rule_fa6a11f072a8_37 (e : Evidence) :
    review check_fa6a11f072a8_37 e = .missing ↔ gap check_fa6a11f072a8_37 e :=
  gap_iff check_fa6a11f072a8_37 e
example : tests check_fa6a11f072a8_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第三十九条（节选）　市、县（区）人民政府应当建立电梯事故应急处置协调机制，
建立或设立事项
-/
def check_fa6a11f072a8_39 : Rule := ⟨.establish, "市、县（区）人民政府", "电梯事故应急处置协调机制"⟩
theorem rule_fa6a11f072a8_39 (e : Evidence) :
    review check_fa6a11f072a8_39 e = .missing ↔ gap check_fa6a11f072a8_39 e :=
  gap_iff check_fa6a11f072a8_39 e
example : tests check_fa6a11f072a8_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864f23e23db
原文节选
第二十九条（节选）　市和区、县人民政府应当设立见义勇为奖励基金，
建立或设立事项
-/
def check_bafad276c53f_29 : Rule := ⟨.establish, "市和区、县人民政府", "见义勇为奖励基金"⟩
theorem rule_bafad276c53f_29 (e : Evidence) :
    review check_bafad276c53f_29 e = .missing ↔ gap check_bafad276c53f_29 e :=
  gap_iff check_bafad276c53f_29 e
example : tests check_bafad276c53f_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c
原文节选
第六条（节选）　市、县（区）人民政府教育主管部门应当将节约用水知识纳入学校教育内容，
纳入或列入事项
-/
def check_10aa276102e6_6 : Rule := ⟨.includeIn "学校教育内容", "市、县（区）人民政府教育主管部门", "节约用水知识"⟩
theorem rule_10aa276102e6_6 (e : Evidence) :
    review check_10aa276102e6_6 e = .missing ↔ gap check_10aa276102e6_6 e :=
  gap_iff check_10aa276102e6_6 e
example : tests check_10aa276102e6_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文节选
第二十六条（节选）　市、区市容环境卫生主管部门应当建立健全监督管理制度，
建立与健全事项
-/
def check_d4c7f8dc6bba_26 : Rule := ⟨.both, "市、区市容环境卫生主管部门", "监督管理制度"⟩
theorem rule_d4c7f8dc6bba_26 (e : Evidence) :
    review check_d4c7f8dc6bba_26 e = .missing ↔ gap check_d4c7f8dc6bba_26 e :=
  gap_iff check_d4c7f8dc6bba_26 e
example : tests check_d4c7f8dc6bba_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
