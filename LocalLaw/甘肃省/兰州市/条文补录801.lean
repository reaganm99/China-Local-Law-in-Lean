import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第五条（节选）　市供水行政主管部门负责本市城乡供用水管理工作。
直接负责事项
-/
def check_e6bc8387b3b0_5 : Rule := ⟨.direct, "市供水行政主管部门", "本市城乡供用水管理工作"⟩
theorem rule_e6bc8387b3b0_5 (x : Record) :
    assess check_e6bc8387b3b0_5 x = .missing ↔
      x.inScope check_e6bc8387b3b0_5.office check_e6bc8387b3b0_5.matter = .yes ∧
      allocation check_e6bc8387b3b0_5 x = .yes ∧ x.performed check_e6bc8387b3b0_5.office check_e6bc8387b3b0_5.matter = .no :=
  missing_iff _ _
example : tests check_e6bc8387b3b0_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《兰州市保障重点工程建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed16e62cd7
原文节选
第四条（节选）　市人民政府负责本规定的组织实施。
直接负责事项
-/
def check_c5bd880177c3_4 : Rule := ⟨.direct, "市人民政府", "本规定的组织实施"⟩
theorem rule_c5bd880177c3_4 (x : Record) :
    assess check_c5bd880177c3_4 x = .missing ↔
      x.inScope check_c5bd880177c3_4.office check_c5bd880177c3_4.matter = .yes ∧
      allocation check_c5bd880177c3_4 x = .yes ∧ x.performed check_c5bd880177c3_4.office check_c5bd880177c3_4.matter = .no :=
  missing_iff _ _
example : tests check_c5bd880177c3_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第五条（节选）　市、县（区）人民政府有关部门在各自职责范围内，配合做好南北两山绿化管理的相关工作。
职责分工事项
-/
def check_c7b9dc5af577_5 : Rule := ⟨.allocated, "市、县（区）人民政府有关部门", "配合做好南北两山绿化管理的相关工作"⟩
theorem rule_c7b9dc5af577_5 (x : Record) :
    assess check_c7b9dc5af577_5 x = .missing ↔
      x.inScope check_c7b9dc5af577_5.office check_c7b9dc5af577_5.matter = .yes ∧
      allocation check_c7b9dc5af577_5 x = .yes ∧ x.performed check_c7b9dc5af577_5.office check_c7b9dc5af577_5.matter = .no :=
  missing_iff _ _
example : tests check_c7b9dc5af577_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第六十二条（节选）　市人民代表大会常务委员会有关工作机构负责对口联系部门、单位的法规清理工作的督促、检查和指导工作。
直接负责事项
-/
def check_e40e3e9871ba_62 : Rule := ⟨.direct, "市人民代表大会常务委员会有关工作机构", "对口联系部门、单位的法规清理工作的督促、检查和指导工作"⟩
theorem rule_e40e3e9871ba_62 (x : Record) :
    assess check_e40e3e9871ba_62 x = .missing ↔
      x.inScope check_e40e3e9871ba_62.office check_e40e3e9871ba_62.matter = .yes ∧
      allocation check_e40e3e9871ba_62 x = .yes ∧ x.performed check_e40e3e9871ba_62.office check_e40e3e9871ba_62.matter = .no :=
  missing_iff _ _
example : tests check_e40e3e9871ba_62 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第六条（节选）　市人民政府城乡规划主管部门负责全市的城乡规划管理工作。
直接负责事项
-/
def check_63e4f5ba690c_6 : Rule := ⟨.direct, "市人民政府城乡规划主管部门", "全市的城乡规划管理工作"⟩
theorem rule_63e4f5ba690c_6 (x : Record) :
    assess check_63e4f5ba690c_6 x = .missing ↔
      x.inScope check_63e4f5ba690c_6.office check_63e4f5ba690c_6.matter = .yes ∧
      allocation check_63e4f5ba690c_6 x = .yes ∧ x.performed check_63e4f5ba690c_6.office check_63e4f5ba690c_6.matter = .no :=
  missing_iff _ _
example : tests check_63e4f5ba690c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《兰州市城市园林绿化管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d602722a3176
原文节选
第四条（节选）　街道办事处和有关乡（镇）人民政府负责组织、督促辖区单位和居住区的绿化建设、管护和责任落实工作。
直接负责事项
-/
def check_ea376b4fdee0_4 : Rule := ⟨.direct, "街道办事处和有关乡（镇）人民政府", "组织、督促辖区单位和居住区的绿化建设、管护和责任落实工作"⟩
theorem rule_ea376b4fdee0_4 (x : Record) :
    assess check_ea376b4fdee0_4 x = .missing ↔
      x.inScope check_ea376b4fdee0_4.office check_ea376b4fdee0_4.matter = .yes ∧
      allocation check_ea376b4fdee0_4 x = .yes ∧ x.performed check_ea376b4fdee0_4.office check_ea376b4fdee0_4.matter = .no :=
  missing_iff _ _
example : tests check_ea376b4fdee0_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第三条（节选）　市人民政府市容环境卫生主管部门负责全市城市市容和环境卫生管理工作。
直接负责事项
-/
def check_1fa8fa7fea79_3 : Rule := ⟨.direct, "市人民政府市容环境卫生主管部门", "全市城市市容和环境卫生管理工作"⟩
theorem rule_1fa8fa7fea79_3 (x : Record) :
    assess check_1fa8fa7fea79_3 x = .missing ↔
      x.inScope check_1fa8fa7fea79_3.office check_1fa8fa7fea79_3.matter = .yes ∧
      allocation check_1fa8fa7fea79_3 x = .yes ∧ x.performed check_1fa8fa7fea79_3.office check_1fa8fa7fea79_3.matter = .no :=
  missing_iff _ _
example : tests check_1fa8fa7fea79_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第十七条（节选）　街道办事处或者有关镇人民政府负责与责任区的责任单位签订责任书。
直接负责事项
-/
def check_1fa8fa7fea79_17 : Rule := ⟨.direct, "街道办事处或者有关镇人民政府", "与责任区的责任单位签订责任书"⟩
theorem rule_1fa8fa7fea79_17 (x : Record) :
    assess check_1fa8fa7fea79_17 x = .missing ↔
      x.inScope check_1fa8fa7fea79_17.office check_1fa8fa7fea79_17.matter = .yes ∧
      allocation check_1fa8fa7fea79_17 x = .yes ∧ x.performed check_1fa8fa7fea79_17.office check_1fa8fa7fea79_17.matter = .no :=
  missing_iff _ _
example : tests check_1fa8fa7fea79_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第五条（节选）　公安、市场监管、发展改革、网信、工信、人社、财政、自然资源、住建等部门按照各自职责做好客运出租汽车经营的相关监督管理工作。
职责分工事项
-/
def check_b5f79c8eeb78_5 : Rule := ⟨.allocated, "公安、市场监管、发展改革、网信、工信、人社、财政、自然资源、住建等部门", "做好客运出租汽车经营的相关监督管理工作"⟩
theorem rule_b5f79c8eeb78_5 (x : Record) :
    assess check_b5f79c8eeb78_5 x = .missing ↔
      x.inScope check_b5f79c8eeb78_5.office check_b5f79c8eeb78_5.matter = .yes ∧
      allocation check_b5f79c8eeb78_5 x = .yes ∧ x.performed check_b5f79c8eeb78_5.office check_b5f79c8eeb78_5.matter = .no :=
  missing_iff _ _
example : tests check_b5f79c8eeb78_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第三条（节选）　市、县(区)农业行政主管部门负责无公害蔬菜的监督管理工作。
直接负责事项
-/
def check_903d833d992e_3 : Rule := ⟨.direct, "市、县(区)农业行政主管部门", "无公害蔬菜的监督管理工作"⟩
theorem rule_903d833d992e_3 (x : Record) :
    assess check_903d833d992e_3 x = .missing ↔
      x.inScope check_903d833d992e_3.office check_903d833d992e_3.matter = .yes ∧
      allocation check_903d833d992e_3 x = .yes ∧ x.performed check_903d833d992e_3.office check_903d833d992e_3.matter = .no :=
  missing_iff _ _
example : tests check_903d833d992e_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第二十条（节选）　市、县（区）农业行政主管部门负责组织协调无公害蔬菜产品的认证和标志管理工作。
直接负责事项
-/
def check_903d833d992e_20 : Rule := ⟨.direct, "市、县（区）农业行政主管部门", "组织协调无公害蔬菜产品的认证和标志管理工作"⟩
theorem rule_903d833d992e_20 (x : Record) :
    assess check_903d833d992e_20 x = .missing ↔
      x.inScope check_903d833d992e_20.office check_903d833d992e_20.matter = .yes ∧
      allocation check_903d833d992e_20 x = .yes ∧ x.performed check_903d833d992e_20.office check_903d833d992e_20.matter = .no :=
  missing_iff _ _
example : tests check_903d833d992e_20 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文节选
第六条（节选）　各级公安、工商、卫生、计划、建设、规划土地、环保、市容环境、林业、物价等部门在各自职责范围内，协同民政部门做好殡葬设施建设和殡葬活动的管理工作。
职责分工事项
-/
def check_1bbf353f357e_6 : Rule := ⟨.allocated, "各级公安、工商、卫生、计划、建设、规划土地、环保、市容环境、林业、物价等部门", "协同民政部门做好殡葬设施建设和殡葬活动的管理工作"⟩
theorem rule_1bbf353f357e_6 (x : Record) :
    assess check_1bbf353f357e_6 x = .missing ↔
      x.inScope check_1bbf353f357e_6.office check_1bbf353f357e_6.matter = .yes ∧
      allocation check_1bbf353f357e_6 x = .yes ∧ x.performed check_1bbf353f357e_6.office check_1bbf353f357e_6.matter = .no :=
  missing_iff _ _
example : tests check_1bbf353f357e_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017456b29ba010bf
原文节选
第五条（节选）　市、县（区）气象主管机构负责灾害性天气的监测、预报、预警以及气象灾害风险评估、气候可行性论证、雷电灾害防御、人工影响天气等气象灾害防御管理工作。
直接负责事项
-/
def check_dd3e8bf2a08b_5 : Rule := ⟨.direct, "市、县（区）气象主管机构", "灾害性天气的监测、预报、预警以及气象灾害风险评估、气候可行性论证、雷电灾害防御、人工影响天气等气象灾害防御管理工作"⟩
theorem rule_dd3e8bf2a08b_5 (x : Record) :
    assess check_dd3e8bf2a08b_5 x = .missing ↔
      x.inScope check_dd3e8bf2a08b_5.office check_dd3e8bf2a08b_5.matter = .yes ∧
      allocation check_dd3e8bf2a08b_5 x = .yes ∧ x.performed check_dd3e8bf2a08b_5.office check_dd3e8bf2a08b_5.matter = .no :=
  missing_iff _ _
example : tests check_dd3e8bf2a08b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第五条（节选）　市人民政府水行政主管部门所属的黄河河道管理机构负责黄河干流兰州城区段河道的日常管理工作。
直接负责事项
-/
def check_f772148ff8c2_5 : Rule := ⟨.direct, "市人民政府水行政主管部门所属的黄河河道管理机构", "黄河干流兰州城区段河道的日常管理工作"⟩
theorem rule_f772148ff8c2_5 (x : Record) :
    assess check_f772148ff8c2_5 x = .missing ↔
      x.inScope check_f772148ff8c2_5.office check_f772148ff8c2_5.matter = .yes ∧
      allocation check_f772148ff8c2_5 x = .yes ∧ x.performed check_f772148ff8c2_5.office check_f772148ff8c2_5.matter = .no :=
  missing_iff _ _
example : tests check_f772148ff8c2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《兰州市清真食品管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f86dc93908
原文节选
第三条（节选）　各级工商行政管理部门、行业主管部门和其他有关部门在各自职责范围内，协助做好清真食品的监督管理工作。
职责分工事项
-/
def check_b7995debe37b_3 : Rule := ⟨.allocated, "各级工商行政管理部门、行业主管部门和其他有关部门", "协助做好清真食品的监督管理工作"⟩
theorem rule_b7995debe37b_3 (x : Record) :
    assess check_b7995debe37b_3 x = .missing ↔
      x.inScope check_b7995debe37b_3.office check_b7995debe37b_3.matter = .yes ∧
      allocation check_b7995debe37b_3 x = .yes ∧ x.performed check_b7995debe37b_3.office check_b7995debe37b_3.matter = .no :=
  missing_iff _ _
example : tests check_b7995debe37b_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4f368613616
原文节选
第十一条（节选）　市应急管理部门负责烟花爆竹批发经营布点的审批和批发许可证的颁发、管理。
直接负责事项
-/
def check_ce5c991bd739_11 : Rule := ⟨.direct, "市应急管理部门", "烟花爆竹批发经营布点的审批和批发许可证的颁发、管理"⟩
theorem rule_ce5c991bd739_11 (x : Record) :
    assess check_ce5c991bd739_11 x = .missing ↔
      x.inScope check_ce5c991bd739_11.office check_ce5c991bd739_11.matter = .yes ∧
      allocation check_ce5c991bd739_11 x = .yes ∧ x.performed check_ce5c991bd739_11.office check_ce5c991bd739_11.matter = .no :=
  missing_iff _ _
example : tests check_ce5c991bd739_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第五条（节选）　市、县（区）人民政府其他有关部门在各自职责范围内，做好燃气管理工作。
职责分工事项
-/
def check_5e104a6dae02_5 : Rule := ⟨.allocated, "市、县（区）人民政府其他有关部门", "做好燃气管理工作"⟩
theorem rule_5e104a6dae02_5 (x : Record) :
    assess check_5e104a6dae02_5 x = .missing ↔
      x.inScope check_5e104a6dae02_5.office check_5e104a6dae02_5.matter = .yes ∧
      allocation check_5e104a6dae02_5 x = .yes ∧ x.performed check_5e104a6dae02_5.office check_5e104a6dae02_5.matter = .no :=
  missing_iff _ _
example : tests check_5e104a6dae02_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第六条（节选）　市、区（县）住房和城乡建设行政主管部门负责本行政区域内物业服务管理活动的监督管理工作。
直接负责事项
-/
def check_1688784fbd3c_6 : Rule := ⟨.direct, "市、区（县）住房和城乡建设行政主管部门", "本行政区域内物业服务管理活动的监督管理工作"⟩
theorem rule_1688784fbd3c_6 (x : Record) :
    assess check_1688784fbd3c_6 x = .missing ↔
      x.inScope check_1688784fbd3c_6.office check_1688784fbd3c_6.matter = .yes ∧
      allocation check_1688784fbd3c_6 x = .yes ∧ x.performed check_1688784fbd3c_6.office check_1688784fbd3c_6.matter = .no :=
  missing_iff _ _
example : tests check_1688784fbd3c_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第五条（节选）　发展改革、教育、科技、工信、民政、司法行政、财政、人社、自然资源、生态环境、文旅、卫生健康、应急、市场监管、体育、城管等有关部门按照各自职责做好基层治理相关工作。
职责分工事项
-/
def check_a6cc13ee45bf_5 : Rule := ⟨.allocated, "发展改革、教育、科技、工信、民政、司法行政、财政、人社、自然资源、生态环境、文旅、卫生健康、应急、市场监管、体育、城管等有关部门", "做好基层治理相关工作"⟩
theorem rule_a6cc13ee45bf_5 (x : Record) :
    assess check_a6cc13ee45bf_5 x = .missing ↔
      x.inScope check_a6cc13ee45bf_5.office check_a6cc13ee45bf_5.matter = .yes ∧
      allocation check_a6cc13ee45bf_5 x = .yes ∧ x.performed check_a6cc13ee45bf_5.office check_a6cc13ee45bf_5.matter = .no :=
  missing_iff _ _
example : tests check_a6cc13ee45bf_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第四条（节选）　县（区）人民政府负责推进本行政区域内的科学技术进步工作。
直接负责事项
-/
def check_7e245bdd920b_4 : Rule := ⟨.direct, "县（区）人民政府", "推进本行政区域内的科学技术进步工作"⟩
theorem rule_7e245bdd920b_4 (x : Record) :
    assess check_7e245bdd920b_4 x = .missing ↔
      x.inScope check_7e245bdd920b_4.office check_7e245bdd920b_4.matter = .yes ∧
      allocation check_7e245bdd920b_4 x = .yes ∧ x.performed check_7e245bdd920b_4.office check_7e245bdd920b_4.matter = .no :=
  missing_iff _ _
example : tests check_7e245bdd920b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第五条（节选）　市、县（区）科学技术行政主管部门负责本行政区域内科学技术进步工作的协调、指导、服务、监督和管理。
直接负责事项
-/
def check_7e245bdd920b_5 : Rule := ⟨.direct, "市、县（区）科学技术行政主管部门", "本行政区域内科学技术进步工作的协调、指导、服务、监督和管理"⟩
theorem rule_7e245bdd920b_5 (x : Record) :
    assess check_7e245bdd920b_5 x = .missing ↔
      x.inScope check_7e245bdd920b_5.office check_7e245bdd920b_5.matter = .yes ∧
      allocation check_7e245bdd920b_5 x = .yes ∧ x.performed check_7e245bdd920b_5.office check_7e245bdd920b_5.matter = .no :=
  missing_iff _ _
example : tests check_7e245bdd920b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第五条（节选）　市人民政府交通运输主管部门及其所属机构负责航道的具体管理工作。
直接负责事项
-/
def check_4f5ac9f18c67_5 : Rule := ⟨.direct, "市人民政府交通运输主管部门及其所属机构", "航道的具体管理工作"⟩
theorem rule_4f5ac9f18c67_5 (x : Record) :
    assess check_4f5ac9f18c67_5 x = .missing ↔
      x.inScope check_4f5ac9f18c67_5.office check_4f5ac9f18c67_5.matter = .yes ∧
      allocation check_4f5ac9f18c67_5 x = .yes ∧ x.performed check_4f5ac9f18c67_5.office check_4f5ac9f18c67_5.matter = .no :=
  missing_iff _ _
example : tests check_4f5ac9f18c67_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第四条（节选）　其他有关行政管理部门应当按照各自职责，依法做好药品和医疗器械流通的相关监督管理工作。
职责分工事项
-/
def check_42fd2c4c8f83_4 : Rule := ⟨.allocated, "其他有关行政管理部门", "依法做好药品和医疗器械流通的相关监督管理工作"⟩
theorem rule_42fd2c4c8f83_4 (x : Record) :
    assess check_42fd2c4c8f83_4 x = .missing ↔
      x.inScope check_42fd2c4c8f83_4.office check_42fd2c4c8f83_4.matter = .yes ∧
      allocation check_42fd2c4c8f83_4 x = .yes ∧ x.performed check_42fd2c4c8f83_4.office check_42fd2c4c8f83_4.matter = .no :=
  missing_iff _ _
example : tests check_42fd2c4c8f83_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第四条（节选）　公安机关交通管理部门负责本行政区域内的道路交通安全管理工作。
直接负责事项
-/
def check_8e6dd975685d_4 : Rule := ⟨.direct, "公安机关交通管理部门", "本行政区域内的道路交通安全管理工作"⟩
theorem rule_8e6dd975685d_4 (x : Record) :
    assess check_8e6dd975685d_4 x = .missing ↔
      x.inScope check_8e6dd975685d_4.office check_8e6dd975685d_4.matter = .yes ∧
      allocation check_8e6dd975685d_4 x = .yes ∧ x.performed check_8e6dd975685d_4.office check_8e6dd975685d_4.matter = .no :=
  missing_iff _ _
example : tests check_8e6dd975685d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第五条（节选）　市、县（区）人民政府文化和旅游主管部门负责黄河文化保护传承弘扬工作的组织实施和监督管理。
直接负责事项
-/
def check_e5b7f3e671d2_5 : Rule := ⟨.direct, "市、县（区）人民政府文化和旅游主管部门", "黄河文化保护传承弘扬工作的组织实施和监督管理"⟩
theorem rule_e5b7f3e671d2_5 (x : Record) :
    assess check_e5b7f3e671d2_5 x = .missing ↔
      x.inScope check_e5b7f3e671d2_5.office check_e5b7f3e671d2_5.matter = .yes ∧
      allocation check_e5b7f3e671d2_5 x = .yes ∧ x.performed check_e5b7f3e671d2_5.office check_e5b7f3e671d2_5.matter = .no :=
  missing_iff _ _
example : tests check_e5b7f3e671d2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第五条（节选）　市、县（区）人民政府农业农村部门负责兰州牛肉拉面原材料种植养殖相关活动的指导、服务、监督和管理等工作。
直接负责事项
-/
def check_738d7c8bed5c_5 : Rule := ⟨.direct, "市、县（区）人民政府农业农村部门", "兰州牛肉拉面原材料种植养殖相关活动的指导、服务、监督和管理等工作"⟩
theorem rule_738d7c8bed5c_5 (x : Record) :
    assess check_738d7c8bed5c_5 x = .missing ↔
      x.inScope check_738d7c8bed5c_5.office check_738d7c8bed5c_5.matter = .yes ∧
      allocation check_738d7c8bed5c_5 x = .yes ∧ x.performed check_738d7c8bed5c_5.office check_738d7c8bed5c_5.matter = .no :=
  missing_iff _ _
example : tests check_738d7c8bed5c_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第四条（节选）　市人民政府各部门和各县、区人民政府应当在各自的职责范围内，支持、配合高新区管委会做好管理和服务工作。
职责分工事项
-/
def check_946244cafcce_4 : Rule := ⟨.allocated, "市人民政府各部门和各县、区人民政府", "支持、配合高新区管委会做好管理和服务工作"⟩
theorem rule_946244cafcce_4 (x : Record) :
    assess check_946244cafcce_4 x = .missing ↔
      x.inScope check_946244cafcce_4.office check_946244cafcce_4.matter = .yes ∧
      allocation check_946244cafcce_4 x = .yes ∧ x.performed check_946244cafcce_4.office check_946244cafcce_4.matter = .no :=
  missing_iff _ _
example : tests check_946244cafcce_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《连城国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324
原文节选
第六条（节选）　市林业行政主管部门负责保护区的保护、建设和管理工作。
直接负责事项
-/
def check_0f0b676b9184_6 : Rule := ⟨.direct, "市林业行政主管部门", "保护区的保护、建设和管理工作"⟩
theorem rule_0f0b676b9184_6 (x : Record) :
    assess check_0f0b676b9184_6 x = .missing ↔
      x.inScope check_0f0b676b9184_6.office check_0f0b676b9184_6.matter = .yes ∧
      allocation check_0f0b676b9184_6 x = .yes ∧ x.performed check_0f0b676b9184_6.office check_0f0b676b9184_6.matter = .no :=
  missing_iff _ _
example : tests check_0f0b676b9184_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
