import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第六十三条（节选）　市、县人民政府应当依照《陕西省历史文化名城名镇名村保护条例》的规定，组织资源规划主管部门会同保护对象主管部门，
依明示要求办理
-/
def check_d27836e9ba4b_63 : Rule := ⟨"市、县人民政府", .instruction, "依照《陕西省历史文化名城名镇名村保护条例》的规定", "组织资源规划主管部门会同保护对象主管部门"⟩
theorem rule_d27836e9ba4b_63 (e : Evidence) :
    review check_d27836e9ba4b_63 e = .missing ↔ gap check_d27836e9ba4b_63 e :=
  gap_iff check_d27836e9ba4b_63 e
example : tests check_d27836e9ba4b_63 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文节选
第二十二条（节选）　在古树名木保护范围周边从事建设活动，可能影响古树名木正常生长的，建设单位应当按照古树名木保护行政管理部门的要求，采取相应的保护措施。
依明示要求办理
-/
def check_61d81efdf0f2_22 : Rule := ⟨"在古树名木保护范围周边从事建设活动，可能影响古树名木正常生长的，建设单位", .instruction, "按照古树名木保护行政管理部门的要求", "采取相应的保护措施"⟩
theorem rule_61d81efdf0f2_22 (e : Evidence) :
    review check_61d81efdf0f2_22 e = .missing ↔ gap check_61d81efdf0f2_22 e :=
  gap_iff check_61d81efdf0f2_22 e
example : tests check_61d81efdf0f2_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第六十六条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院应当按照常务委员会的要求，报告地方性法规的贯彻执行情况。
依明示要求办理
-/
def check_3c64ec771c33_66 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院", .instruction, "按照常务委员会的要求", "报告地方性法规的贯彻执行情况"⟩
theorem rule_3c64ec771c33_66 (e : Evidence) :
    review check_3c64ec771c33_66 e = .missing ↔ gap check_3c64ec771c33_66 e :=
  gap_iff check_3c64ec771c33_66 e
example : tests check_3c64ec771c33_66 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第四条（节选）　城乡建设档案管理应当按照国家有关城乡建设档案归属与流向的规定，坚持集中管理与分级管理相结合的原则，
依明示要求办理
-/
def check_9c186aef0df5_4 : Rule := ⟨"城乡建设档案管理", .instruction, "按照国家有关城乡建设档案归属与流向的规定", "坚持集中管理与分级管理相结合的原则"⟩
theorem rule_9c186aef0df5_4 (e : Evidence) :
    review check_9c186aef0df5_4 e = .missing ↔ gap check_9c186aef0df5_4 e :=
  gap_iff check_9c186aef0df5_4 e
example : tests check_9c186aef0df5_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第十三条（节选）　市、县人民政府应当根据区域经济社会发展的需要，组织编制区域性城镇体系规划，
根据实际情况办理
-/
def check_c9ea1e6622f2_13 : Rule := ⟨"市、县人民政府", .circumstance, "根据区域经济社会发展的需要", "组织编制区域性城镇体系规划"⟩
theorem rule_c9ea1e6622f2_13 (e : Evidence) :
    review check_c9ea1e6622f2_13 e = .missing ↔ gap check_c9ea1e6622f2_13 e :=
  gap_iff check_c9ea1e6622f2_13 e
example : tests check_c9ea1e6622f2_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第五十四条（节选）　城市规划区内的村庄和村民住宅建设，应当按照城市规划的要求，鼓励集中建设符合国家规定占地面积和建筑面积的村民住宅小区；
依明示要求办理
-/
def check_c9ea1e6622f2_54 : Rule := ⟨"城市规划区内的村庄和村民住宅建设，", .instruction, "按照城市规划的要求", "鼓励集中建设符合国家规定占地面积和建筑面积的村民住宅小区"⟩
theorem rule_c9ea1e6622f2_54 (e : Evidence) :
    review check_c9ea1e6622f2_54 e = .missing ↔ gap check_c9ea1e6622f2_54 e :=
  gap_iff check_c9ea1e6622f2_54 e
example : tests check_c9ea1e6622f2_54 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第十二条（节选）　城市新区、各类园区、成片开发区域的新建道路应当根据综合管廊专项规划要求，同步建设综合管廊。
依明示要求办理
-/
def check_917b78c19c03_12 : Rule := ⟨"城市新区、各类园区、成片开发区域的新建道路", .instruction, "根据综合管廊专项规划要求", "同步建设综合管廊"⟩
theorem rule_917b78c19c03_12 (e : Evidence) :
    review check_917b78c19c03_12 e = .missing ↔ gap check_917b78c19c03_12 e :=
  gap_iff check_917b78c19c03_12 e
example : tests check_917b78c19c03_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第六条（节选）　应急、资源规划、城管、教育、文化旅游、体育、民族宗教、卫生健康、商务、财政、市场监管、公安等相关部门，应当按照各自职责，做好房屋使用安全相关管理工作。
依明示要求办理
-/
def check_6308d9e71cf0_6 : Rule := ⟨"应急、资源规划、城管、教育、文化旅游、体育、民族宗教、卫生健康、商务、财政、市场监管、公安等相关部门，", .instruction, "按照各自职责", "做好房屋使用安全相关管理工作"⟩
theorem rule_6308d9e71cf0_6 (e : Evidence) :
    review check_6308d9e71cf0_6 e = .missing ↔ gap check_6308d9e71cf0_6 e :=
  gap_iff check_6308d9e71cf0_6 e
example : tests check_6308d9e71cf0_6 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第四条（节选）　发改、财政、生态环境、资源规划、住建、农业、公安等部门应当依据职责，做好城市污水处理和再生水利用的相关工作。
依明示要求办理
-/
def check_c71cad8116bb_4 : Rule := ⟨"发改、财政、生态环境、资源规划、住建、农业、公安等部门", .instruction, "依据职责", "做好城市污水处理和再生水利用的相关工作"⟩
theorem rule_c71cad8116bb_4 (e : Evidence) :
    review check_c71cad8116bb_4 e = .missing ↔ gap check_c71cad8116bb_4 e :=
  gap_iff check_c71cad8116bb_4 e
example : tests check_c71cad8116bb_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第十三条（节选）　市水行政主管部门，阎良区、临潼区、长安区、高陵区、鄠邑区、蓝田县、周至县水行政主管部门、城市污水处理行政主管部门，开发区管委会应当依据城市排水规划及污水处理和再生水利用规划、区域规划，制定城市排水管网及污水处理和再生水利用设施建设计划。
依明示要求办理
-/
def check_c71cad8116bb_13 : Rule := ⟨"市水行政主管部门，阎良区、临潼区、长安区、高陵区、鄠邑区、蓝田县、周至县水行政主管部门、城市污水处理行政主管部门，开发区管委会", .instruction, "依据城市排水规划及污水处理和再生水利用规划、区域规划", "制定城市排水管网及污水处理和再生水利用设施建设计划"⟩
theorem rule_c71cad8116bb_13 (e : Evidence) :
    review check_c71cad8116bb_13 e = .missing ↔ gap check_c71cad8116bb_13 e :=
  gap_iff check_c71cad8116bb_13 e
example : tests check_c71cad8116bb_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第五条（节选）　住建、资源规划、生态环境、市场监管、民政、公安等有关部门，应当按照各自职责分工，共同做好城管执法有关工作。
依明示要求办理
-/
def check_48651fa8bb4e_5 : Rule := ⟨"住建、资源规划、生态环境、市场监管、民政、公安等有关部门，", .instruction, "按照各自职责分工", "共同做好城管执法有关工作"⟩
theorem rule_48651fa8bb4e_5 (e : Evidence) :
    review check_48651fa8bb4e_5 e = .missing ↔ gap check_48651fa8bb4e_5 e :=
  gap_iff check_48651fa8bb4e_5 e
example : tests check_48651fa8bb4e_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第五十四条（节选）　城市轨道交通建设、运营发生突发事件，市人民政府相关部门、突发事件所在地区、县人民政府以及供电、供水、供气、供热、通信等单位，应当按照城市轨道交通突发事件应急预案的规定，进行应急保障和抢险救援，
依明示要求办理
-/
def check_8b2372de0ece_54 : Rule := ⟨"城市轨道交通建设、运营发生突发事件，市人民政府相关部门、突发事件所在地区、县人民政府以及供电、供水、供气、供热、通信等单位，", .instruction, "按照城市轨道交通突发事件应急预案的规定", "进行应急保障和抢险救援"⟩
theorem rule_8b2372de0ece_54 (e : Evidence) :
    review check_8b2372de0ece_54 e = .missing ↔ gap check_8b2372de0ece_54 e :=
  gap_iff check_8b2372de0ece_54 e
example : tests check_8b2372de0ece_54 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第六十三条（节选）　市、区县人民政府和开发区管理委员会应当根据区域环境特点，加强区域生态建设，
根据实际情况办理
-/
def check_cb6296618fdc_63 : Rule := ⟨"市、区县人民政府和开发区管理委员会", .circumstance, "根据区域环境特点", "加强区域生态建设"⟩
theorem rule_cb6296618fdc_63 (e : Evidence) :
    review check_cb6296618fdc_63 e = .missing ↔ gap check_cb6296618fdc_63 e :=
  gap_iff check_cb6296618fdc_63 e
example : tests check_cb6296618fdc_63 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文节选
第十四条（节选）　区县人民政府应当根据实际需要，组织协调相关部门在城中村、老旧小区、棚户区等居民住宅区周边，
根据实际情况办理
-/
def check_077758eb21d3_14 : Rule := ⟨"区县人民政府", .circumstance, "根据实际需要", "组织协调相关部门在城中村、老旧小区、棚户区等居民住宅区周边"⟩
theorem rule_077758eb21d3_14 (e : Evidence) :
    review check_077758eb21d3_14 e = .missing ↔ gap check_077758eb21d3_14 e :=
  gap_iff check_077758eb21d3_14 e
example : tests check_077758eb21d3_14 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第十六条（节选）　建设、设计、施工、监理单位及其他与装饰装修工程安全生产有关的单位应当依照安全生产法律、法规的规定，建立健全全员安全生产责任制，
依明示要求办理
-/
def check_f4013dba9c85_16 : Rule := ⟨"建设、设计、施工、监理单位及其他与装饰装修工程安全生产有关的单位", .instruction, "依照安全生产法律、法规的规定", "建立健全全员安全生产责任制"⟩
theorem rule_f4013dba9c85_16 (e : Evidence) :
    review check_f4013dba9c85_16 e = .missing ↔ gap check_f4013dba9c85_16 e :=
  gap_iff check_f4013dba9c85_16 e
example : tests check_f4013dba9c85_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第三十三条（节选）　公安、交通、建设、城市管理、市政公用等有关行政管理部门应当根据文明行为促进工作需要，制定完善具体办法，
根据实际情况办理
-/
def check_b941546247ee_33 : Rule := ⟨"公安、交通、建设、城市管理、市政公用等有关行政管理部门", .circumstance, "根据文明行为促进工作需要", "制定完善具体办法"⟩
theorem rule_b941546247ee_33 (e : Evidence) :
    review check_b941546247ee_33 e = .missing ↔ gap check_b941546247ee_33 e :=
  gap_iff check_b941546247ee_33 e
example : tests check_b941546247ee_33 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第八条（节选）　市、区县文化旅游主管部门应当根据国民经济和社会发展规划、旅游发展的实际需要，组织编制旅游发展规划，
根据实际情况办理
-/
def check_14146639e4df_8 : Rule := ⟨"市、区县文化旅游主管部门", .circumstance, "根据国民经济和社会发展规划、旅游发展的实际需要", "组织编制旅游发展规划"⟩
theorem rule_14146639e4df_8 (e : Evidence) :
    review check_14146639e4df_8 e = .missing ↔ gap check_14146639e4df_8 e :=
  gap_iff check_14146639e4df_8 e
example : tests check_14146639e4df_8 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第十八条（节选）　本市注册登记的重型柴油车、重型燃气车和使用的非道路移动机械应当按照国家规定，安装远程排放监控设备和精准定位系统，
依明示要求办理
-/
def check_ae33cec9d551_18 : Rule := ⟨"本市注册登记的重型柴油车、重型燃气车和使用的非道路移动机械", .instruction, "按照国家规定", "安装远程排放监控设备和精准定位系统"⟩
theorem rule_ae33cec9d551_18 (e : Evidence) :
    review check_ae33cec9d551_18 e = .missing ↔ gap check_ae33cec9d551_18 e :=
  gap_iff check_ae33cec9d551_18 e
example : tests check_ae33cec9d551_18 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第二十二条（节选）　机动车应当按照国家、省和本市有关规定，接受排放检验。
依明示要求办理
-/
def check_ae33cec9d551_22 : Rule := ⟨"机动车", .instruction, "按照国家、省和本市有关规定", "接受排放检验"⟩
theorem rule_ae33cec9d551_22 (e : Evidence) :
    review check_ae33cec9d551_22 e = .missing ↔ gap check_ae33cec9d551_22 e :=
  gap_iff check_ae33cec9d551_22 e
example : tests check_ae33cec9d551_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第七条（节选）　市、区县人民政府应当根据统筹城乡发展和社会主义新农村建设的实际需要制定本辖区村镇建设中长期发展规划，加强村镇基础设施、公共设施建设，
依明示要求办理
-/
def check_d93acc19c5bc_7 : Rule := ⟨"市、区县人民政府", .instruction, "根据统筹城乡发展和社会主义新农村建设的实际需要制定本辖区村镇建设中长期发展规划", "加强村镇基础设施、公共设施建设"⟩
theorem rule_d93acc19c5bc_7 (e : Evidence) :
    review check_d93acc19c5bc_7 e = .missing ↔ gap check_d93acc19c5bc_7 e :=
  gap_iff check_d93acc19c5bc_7 e
example : tests check_d93acc19c5bc_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第十二条（节选）　市、区县人民政府应当根据依法批准的河流、湖泊的流域水污染防治规划，组织编制本行政区域的水污染防治规划，
依明示要求办理
-/
def check_13c7196527c7_12 : Rule := ⟨"市、区县人民政府", .instruction, "根据依法批准的河流、湖泊的流域水污染防治规划", "组织编制本行政区域的水污染防治规划"⟩
theorem rule_13c7196527c7_12 (e : Evidence) :
    review check_13c7196527c7_12 e = .missing ↔ gap check_13c7196527c7_12 e :=
  gap_iff check_13c7196527c7_12 e
example : tests check_13c7196527c7_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第二十六条（节选）　市、区县人民政府应当依照《中华人民共和国突发事件应对法》的规定，组织编制水污染事故处理应急预案，
依明示要求办理
-/
def check_13c7196527c7_26 : Rule := ⟨"市、区县人民政府", .instruction, "依照《中华人民共和国突发事件应对法》的规定", "组织编制水污染事故处理应急预案"⟩
theorem rule_13c7196527c7_26 (e : Evidence) :
    review check_13c7196527c7_26 e = .missing ↔ gap check_13c7196527c7_26 e :=
  gap_iff check_13c7196527c7_26 e
example : tests check_13c7196527c7_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第二十九条（节选）　市、区县人民政府应当按照国家有关环境保护、清洁生产的规定，引导工业企业进行技术改造，
依明示要求办理
-/
def check_13c7196527c7_29 : Rule := ⟨"市、区县人民政府", .instruction, "按照国家有关环境保护、清洁生产的规定", "引导工业企业进行技术改造"⟩
theorem rule_13c7196527c7_29 (e : Evidence) :
    review check_13c7196527c7_29 e = .missing ↔ gap check_13c7196527c7_29 e :=
  gap_iff check_13c7196527c7_29 e
example : tests check_13c7196527c7_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第八条（节选）　市、区县人民政府和开发区管理委员会应当根据燃气发展规划，加大对燃气设施建设的投入，
依明示要求办理
-/
def check_4e370f67cd8c_8 : Rule := ⟨"市、区县人民政府和开发区管理委员会", .instruction, "根据燃气发展规划", "加大对燃气设施建设的投入"⟩
theorem rule_4e370f67cd8c_8 (e : Evidence) :
    review check_4e370f67cd8c_8 e = .missing ↔ gap check_4e370f67cd8c_8 e :=
  gap_iff check_4e370f67cd8c_8 e
example : tests check_4e370f67cd8c_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第七十三条（节选）　配套设施不齐全的老旧住宅小区应当按照政府补助、单位自主、居民自愿的原则，逐步改造提升。
依明示要求办理
-/
def check_299bd6a0a564_73 : Rule := ⟨"配套设施不齐全的老旧住宅小区", .instruction, "按照政府补助、单位自主、居民自愿的原则", "逐步改造提升"⟩
theorem rule_299bd6a0a564_73 (e : Evidence) :
    review check_299bd6a0a564_73 e = .missing ↔ gap check_299bd6a0a564_73 e :=
  gap_iff check_299bd6a0a564_73 e
example : tests check_299bd6a0a564_73 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第三十一条（节选）　市、区县人民政府应当按照有关规划及标准规范，组织建设与生活垃圾分类管理相适应的生活垃圾转运站、可回收物分拣和大件垃圾拆分中心、有害垃圾暂存点等设施。
依明示要求办理
-/
def check_bd90f033091b_31 : Rule := ⟨"市、区县人民政府", .instruction, "按照有关规划及标准规范", "组织建设与生活垃圾分类管理相适应的生活垃圾转运站、可回收物分拣和大件垃圾拆分中心、有害垃圾暂存点等设施"⟩
theorem rule_bd90f033091b_31 (e : Evidence) :
    review check_bd90f033091b_31 e = .missing ↔ gap check_bd90f033091b_31 e :=
  gap_iff check_bd90f033091b_31 e
example : tests check_bd90f033091b_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第四十七条（节选）　政府采购应当按照规定，优先采购可循环利用的产品。
依明示要求办理
-/
def check_bd90f033091b_47 : Rule := ⟨"政府采购", .instruction, "按照规定", "优先采购可循环利用的产品"⟩
theorem rule_bd90f033091b_47 (e : Evidence) :
    review check_bd90f033091b_47 e = .missing ↔ gap check_bd90f033091b_47 e :=
  gap_iff check_bd90f033091b_47 e
example : tests check_bd90f033091b_47 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec90118c71ce
原文节选
第十五条（节选）　农业农村、林业主管部门应当按照职责分工，加强植物新品种的保护，
依明示要求办理
-/
def check_37092a90541d_15 : Rule := ⟨"农业农村、林业主管部门", .instruction, "按照职责分工", "加强植物新品种的保护"⟩
theorem rule_37092a90541d_15 (e : Evidence) :
    review check_37092a90541d_15 e = .missing ↔ gap check_37092a90541d_15 e :=
  gap_iff check_37092a90541d_15 e
example : tests check_37092a90541d_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第三十一条（节选）　各类规划应当依照国家有关规定，纳入国土空间规划体系，
依明示要求办理
-/
def check_d3c2dd0ec7f5_31 : Rule := ⟨"各类规划", .instruction, "依照国家有关规定", "纳入国土空间规划体系"⟩
theorem rule_d3c2dd0ec7f5_31 (e : Evidence) :
    review check_d3c2dd0ec7f5_31 e = .missing ↔ gap check_d3c2dd0ec7f5_31 e :=
  gap_iff check_d3c2dd0ec7f5_31 e
example : tests check_d3c2dd0ec7f5_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第四十九条（节选）　市、相关区县人民政府及其有关部门应当依照有关法律法规，制定野生动物及其栖息地、野生植物及其生长环境相关保护规划和措施，
依明示要求办理
-/
def check_d3c2dd0ec7f5_49 : Rule := ⟨"市、相关区县人民政府及其有关部门", .instruction, "依照有关法律法规", "制定野生动物及其栖息地、野生植物及其生长环境相关保护规划和措施"⟩
theorem rule_d3c2dd0ec7f5_49 (e : Evidence) :
    review check_d3c2dd0ec7f5_49 e = .missing ↔ gap check_d3c2dd0ec7f5_49 e :=
  gap_iff check_d3c2dd0ec7f5_49 e
example : tests check_d3c2dd0ec7f5_49 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第六十五条（节选）　建设项目开工前，应当依照有关法律法规，进行环境影响评价、地质灾害危险性评估，
依明示要求办理
-/
def check_d3c2dd0ec7f5_65 : Rule := ⟨"建设项目开工前，", .instruction, "依照有关法律法规", "进行环境影响评价、地质灾害危险性评估"⟩
theorem rule_d3c2dd0ec7f5_65 (e : Evidence) :
    review check_d3c2dd0ec7f5_65 e = .missing ↔ gap check_d3c2dd0ec7f5_65 e :=
  gap_iff check_d3c2dd0ec7f5_65 e
example : tests check_d3c2dd0ec7f5_65 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《西安市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
原文节选
第七条（节选）　市、区县人民政府应当根据本市城市总体规划和土地利用总体规划，制定蔬菜基地专业规划，
依明示要求办理
-/
def check_3b62a3db8c7f_7 : Rule := ⟨"市、区县人民政府", .instruction, "根据本市城市总体规划和土地利用总体规划", "制定蔬菜基地专业规划"⟩
theorem rule_3b62a3db8c7f_7 (e : Evidence) :
    review check_3b62a3db8c7f_7 e = .missing ↔ gap check_3b62a3db8c7f_7 e :=
  gap_iff check_3b62a3db8c7f_7 e
example : tests check_3b62a3db8c7f_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
