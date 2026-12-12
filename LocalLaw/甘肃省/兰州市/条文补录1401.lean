import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文节选
第三条（节选）　事故的预防应当坚持安全优先、各司其职、多方配合的原则。
并列原则核对
-/
def check_96a78d067c72_3 : Rule := ⟨.principles, "事故的预防", "坚持", "安全优先", ["各司其职", "多方配合"]⟩
theorem rule_96a78d067c72_3 (e : Evidence) :
    review check_96a78d067c72_3 e = .unmet ↔ gap check_96a78d067c72_3 e :=
  gap_iff check_96a78d067c72_3 e
example : tests check_96a78d067c72_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文节选
第三条（节选）　古梨树的保护、管理和利用应当坚持规划先行、科学管理、保护优先、合理利用的原则。
并列原则核对
-/
def check_452a65d7b3fd_3 : Rule := ⟨.principles, "古梨树的保护、管理和利用", "坚持", "规划先行", ["科学管理", "保护优先", "合理利用"]⟩
theorem rule_452a65d7b3fd_3 (e : Evidence) :
    review check_452a65d7b3fd_3 e = .unmet ↔ gap check_452a65d7b3fd_3 e :=
  gap_iff check_452a65d7b3fd_3 e
example : tests check_452a65d7b3fd_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第二十一条（节选）　饮用水水质应当符合国家规定的生活饮用水卫生标准。
标准规范核对
-/
def check_e6bc8387b3b0_21 : Rule := ⟨.technical, "饮用水水质", "符合", "国家规定的生活饮用水卫生标准", []⟩
theorem rule_e6bc8387b3b0_21 (e : Evidence) :
    review check_e6bc8387b3b0_21 e = .unmet ↔ gap check_e6bc8387b3b0_21 e :=
  gap_iff check_e6bc8387b3b0_21 e
example : tests check_e6bc8387b3b0_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第十四条（节选）　需要供热的新建民用建筑应当执行国家供热计量和分室控制的强制规定，
规定要求核对
-/
def check_196f303b1151_14 : Rule := ⟨.provisions, "需要供热的新建民用建筑", "执行", "国家供热计量和分室控制的强制规定", []⟩
theorem rule_196f303b1151_14 (e : Evidence) :
    review check_196f303b1151_14 e = .unmet ↔ gap check_196f303b1151_14 e :=
  gap_iff check_196f303b1151_14 e
example : tests check_196f303b1151_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第十五条（节选）　供热设施建设使用的设备、管材和器具，应当符合国家和地方相关标准。
标准规范核对
-/
def check_196f303b1151_15 : Rule := ⟨.technical, "供热设施建设使用的设备、管材和器具，", "符合", "国家和地方相关标准", []⟩
theorem rule_196f303b1151_15 (e : Evidence) :
    review check_196f303b1151_15 e = .unmet ↔ gap check_196f303b1151_15 e :=
  gap_iff check_196f303b1151_15 e
example : tests check_196f303b1151_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市保障重点工程建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed16e62cd7
原文节选
第七条（节选）　城市规划区内的重点工程建设，应当符合城市总体规划，
规划方案核对
-/
def check_c5bd880177c3_7 : Rule := ⟨.planning, "城市规划区内的重点工程建设，", "符合", "城市总体规划", []⟩
theorem rule_c5bd880177c3_7 (e : Evidence) :
    review check_c5bd880177c3_7 e = .unmet ↔ gap check_c5bd880177c3_7 e :=
  gap_iff check_c5bd880177c3_7 e
example : tests check_c5bd880177c3_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第三十一条（节选）　在南北两山绿化建设范围内批准建设的建（构）筑物，应当符合南北两山绿化规划的要求。
规划方案核对
-/
def check_c7b9dc5af577_31 : Rule := ⟨.planning, "在南北两山绿化建设范围内批准建设的建（构）筑物，", "符合", "南北两山绿化规划的要求", []⟩
theorem rule_c7b9dc5af577_31 (e : Evidence) :
    review check_c7b9dc5af577_31 e = .unmet ↔ gap check_c7b9dc5af577_31 e :=
  gap_iff check_c7b9dc5af577_31 e
example : tests check_c7b9dc5af577_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第三条（节选）　公共汽车客运应当遵循政府主导、优先发展、统筹规划、安全运营、节能环保、方便群众的原则。
并列原则核对
-/
def check_22902c37acd9_3 : Rule := ⟨.principles, "公共汽车客运", "遵循", "政府主导", ["优先发展", "统筹规划", "安全运营", "节能环保", "方便群众"]⟩
theorem rule_22902c37acd9_3 (e : Evidence) :
    review check_22902c37acd9_3 e = .unmet ↔ gap check_22902c37acd9_3 e :=
  gap_iff check_22902c37acd9_3 e
example : tests check_22902c37acd9_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第七条（节选）　城市中的建（构）筑物、公共设施、广告标志、门头牌匾等，应当符合规定的城市容貌标准，
标准规范核对
-/
def check_1fa8fa7fea79_7 : Rule := ⟨.technical, "城市中的建（构）筑物、公共设施、广告标志、门头牌匾等，", "符合", "规定的城市容貌标准", []⟩
theorem rule_1fa8fa7fea79_7 (e : Evidence) :
    review check_1fa8fa7fea79_7 e = .unmet ↔ gap check_1fa8fa7fea79_7 e :=
  gap_iff check_1fa8fa7fea79_7 e
example : tests check_1fa8fa7fea79_7 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市城市节约用水管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1135451b19a0
原文节选
第三条（节选）　城市节约用水应当遵循节水优先、统筹规划、合理配置、总量控制、计划用水、定额管理的原则。
并列原则核对
-/
def check_56c3efcd5cb8_3 : Rule := ⟨.principles, "城市节约用水", "遵循", "节水优先", ["统筹规划", "合理配置", "总量控制", "计划用水", "定额管理"]⟩
theorem rule_56c3efcd5cb8_3 (e : Evidence) :
    review check_56c3efcd5cb8_3 e = .unmet ↔ gap check_56c3efcd5cb8_3 e :=
  gap_iff check_56c3efcd5cb8_3 e
example : tests check_56c3efcd5cb8_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第十六条（节选）　向大气排放污染物的单位，应当遵守相关强制性标准，
标准规范核对
-/
def check_50618bb65177_16 : Rule := ⟨.technical, "向大气排放污染物的单位，", "遵守", "相关强制性标准", []⟩
theorem rule_50618bb65177_16 (e : Evidence) :
    review check_50618bb65177_16 e = .unmet ↔ gap check_50618bb65177_16 e :=
  gap_iff check_50618bb65177_16 e
example : tests check_50618bb65177_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第三十三条（节选）　机动车污染物排放应当符合本市执行的国家机动车排放标准。
标准规范核对
-/
def check_50618bb65177_33 : Rule := ⟨.technical, "机动车污染物排放", "符合", "本市执行的国家机动车排放标准", []⟩
theorem rule_50618bb65177_33 (e : Evidence) :
    review check_50618bb65177_33 e = .unmet ↔ gap check_50618bb65177_33 e :=
  gap_iff check_50618bb65177_33 e
example : tests check_50618bb65177_33 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第三十四条（节选）　船舶污染物排放应当符合国家有关大气污染物排放标准。
标准规范核对
-/
def check_50618bb65177_34 : Rule := ⟨.technical, "船舶污染物排放", "符合", "国家有关大气污染物排放标准", []⟩
theorem rule_50618bb65177_34 (e : Evidence) :
    review check_50618bb65177_34 e = .unmet ↔ gap check_50618bb65177_34 e :=
  gap_iff check_50618bb65177_34 e
example : tests check_50618bb65177_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第三十五条（节选）　非道路移动机械及其发动机向大气排放污染物，应当符合本市执行的国家排放标准。
标准规范核对
-/
def check_50618bb65177_35 : Rule := ⟨.technical, "非道路移动机械及其发动机向大气排放污染物，", "符合", "本市执行的国家排放标准", []⟩
theorem rule_50618bb65177_35 (e : Evidence) :
    review check_50618bb65177_35 e = .unmet ↔ gap check_50618bb65177_35 e :=
  gap_iff check_50618bb65177_35 e
example : tests check_50618bb65177_35 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第三条（节选）　客运出租汽车经营管理应当遵循科学规划、统筹发展、合法经营、公平竞争、安全运营、优质服务、节能环保的原则。
并列原则核对
-/
def check_b5f79c8eeb78_3 : Rule := ⟨.principles, "客运出租汽车经营管理", "遵循", "科学规划", ["统筹发展", "合法经营", "公平竞争", "安全运营", "优质服务", "节能环保"]⟩
theorem rule_b5f79c8eeb78_3 (e : Evidence) :
    review check_b5f79c8eeb78_3 e = .unmet ↔ gap check_b5f79c8eeb78_3 e :=
  gap_iff check_b5f79c8eeb78_3 e
example : tests check_b5f79c8eeb78_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第四十六条（节选）　建设方案应当符合城市排水专项规划，
规划方案核对
-/
def check_2d08586e9de8_46 : Rule := ⟨.planning, "建设方案", "符合", "城市排水专项规划", []⟩
theorem rule_2d08586e9de8_46 (e : Evidence) :
    review check_2d08586e9de8_46 e = .unmet ↔ gap check_2d08586e9de8_46 e :=
  gap_iff check_2d08586e9de8_46 e
example : tests check_2d08586e9de8_46 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第十二条（节选）　上述专项规划应当符合黄河流域生态保护和高质量发展规划、国土空间规划，
规划方案核对
-/
def check_f772148ff8c2_12 : Rule := ⟨.planning, "上述专项规划", "符合", "黄河流域生态保护和高质量发展规划、国土空间规划", []⟩
theorem rule_f772148ff8c2_12 (e : Evidence) :
    review check_f772148ff8c2_12 e = .unmet ↔ gap check_f772148ff8c2_12 e :=
  gap_iff check_f772148ff8c2_12 e
example : tests check_f772148ff8c2_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第二十条（节选）　单位和个人在港口、码头岸线设置与航运有关的趸船等浮动设施，应当符合水域岸线保护与利用规划和防洪总体要求，
规定要求核对
-/
def check_f772148ff8c2_20 : Rule := ⟨.provisions, "单位和个人在港口、码头岸线设置与航运有关的趸船等浮动设施，", "符合", "水域岸线保护与利用规划和防洪总体要求", []⟩
theorem rule_f772148ff8c2_20 (e : Evidence) :
    review check_f772148ff8c2_20 e = .unmet ↔ gap check_f772148ff8c2_20 e :=
  gap_iff check_f772148ff8c2_20 e
example : tests check_f772148ff8c2_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第二十五条（节选）　在汛期，应当遵守法律、法规关于河道涉水安全的规定，
规定要求核对
-/
def check_f772148ff8c2_25 : Rule := ⟨.provisions, "在汛期，", "遵守", "法律、法规关于河道涉水安全的规定", []⟩
theorem rule_f772148ff8c2_25 (e : Evidence) :
    review check_f772148ff8c2_25 e = .unmet ↔ gap check_f772148ff8c2_25 e :=
  gap_iff check_f772148ff8c2_25 e
example : tests check_f772148ff8c2_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第三条（节选）　燃气管理应当坚持统筹规划、科学设计、保障安全、确保供应、规范服务、节能高效的原则。
并列原则核对
-/
def check_5e104a6dae02_3 : Rule := ⟨.principles, "燃气管理", "坚持", "统筹规划", ["科学设计", "保障安全", "确保供应", "规范服务", "节能高效"]⟩
theorem rule_5e104a6dae02_3 (e : Evidence) :
    review check_5e104a6dae02_3 e = .unmet ↔ gap check_5e104a6dae02_3 e :=
  gap_iff check_5e104a6dae02_3 e
example : tests check_5e104a6dae02_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dc7e8dd41333b
原文节选
第二十五条（节选）　燃气燃烧器具、燃气泄漏安全保护装置、家用燃气泄漏报警器的安装、维修，应当符合国家有关标准。
标准规范核对
-/
def check_5e104a6dae02_25 : Rule := ⟨.technical, "燃气燃烧器具、燃气泄漏安全保护装置、家用燃气泄漏报警器的安装、维修，", "符合", "国家有关标准", []⟩
theorem rule_5e104a6dae02_25 (e : Evidence) :
    review check_5e104a6dae02_25 e = .unmet ↔ gap check_5e104a6dae02_25 e :=
  gap_iff check_5e104a6dae02_25 e
example : tests check_5e104a6dae02_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4d346e33515
原文节选
第二十一条（节选）　农村生活污水处理、公厕、生活垃圾收集和中转等卫生基础设施的布局和建设，应当符合相关规划和要求。
规定要求核对
-/
def check_8633607682b5_21 : Rule := ⟨.provisions, "农村生活污水处理、公厕、生活垃圾收集和中转等卫生基础设施的布局和建设，", "符合", "相关规划和要求", []⟩
theorem rule_8633607682b5_21 (e : Evidence) :
    review check_8633607682b5_21 e = .unmet ↔ gap check_8633607682b5_21 e :=
  gap_iff check_8633607682b5_21 e
example : tests check_8633607682b5_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第三条（节选）　本市物业管理应当遵循业主自治、专业服务、社区指导、政府监管的原则。
并列原则核对
-/
def check_1688784fbd3c_3 : Rule := ⟨.principles, "本市物业管理", "遵循", "业主自治", ["专业服务", "社区指导", "政府监管"]⟩
theorem rule_1688784fbd3c_3 (e : Evidence) :
    review check_1688784fbd3c_3 e = .unmet ↔ gap check_1688784fbd3c_3 e :=
  gap_iff check_1688784fbd3c_3 e
example : tests check_1688784fbd3c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第十二条（节选）　航道建设应当符合行洪安全要求，
规定要求核对
-/
def check_4f5ac9f18c67_12 : Rule := ⟨.provisions, "航道建设", "符合", "行洪安全要求", []⟩
theorem rule_4f5ac9f18c67_12 (e : Evidence) :
    review check_4f5ac9f18c67_12 e = .unmet ↔ gap check_4f5ac9f18c67_12 e :=
  gap_iff check_4f5ac9f18c67_12 e
example : tests check_4f5ac9f18c67_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第三条（节选）　轨道交通管理应当遵循统一规划、政府主导、多元投资、安全运营、规范服务的原则。
并列原则核对
-/
def check_2472ad7ec116_3 : Rule := ⟨.principles, "轨道交通管理", "遵循", "统一规划", ["政府主导", "多元投资", "安全运营", "规范服务"]⟩
theorem rule_2472ad7ec116_3 (e : Evidence) :
    review check_2472ad7ec116_3 e = .unmet ↔ gap check_2472ad7ec116_3 e :=
  gap_iff check_2472ad7ec116_3 e
example : tests check_2472ad7ec116_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第十五条（节选）　轨道交通工程建设项目的勘察、设计、施工、监理、检测、监测等，应当符合国家规定的技术标准，
标准规范核对
-/
def check_2472ad7ec116_15 : Rule := ⟨.technical, "轨道交通工程建设项目的勘察、设计、施工、监理、检测、监测等，", "符合", "国家规定的技术标准", []⟩
theorem rule_2472ad7ec116_15 (e : Evidence) :
    review check_2472ad7ec116_15 e = .unmet ↔ gap check_2472ad7ec116_15 e :=
  gap_iff check_2472ad7ec116_15 e
example : tests check_2472ad7ec116_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第二十条（节选）　征集、收购、交换应当遵循公平、自愿的原则。
并列原则核对
-/
def check_e5b7f3e671d2_20 : Rule := ⟨.principles, "征集、收购、交换", "遵循", "公平", ["自愿"]⟩
theorem rule_e5b7f3e671d2_20 (e : Evidence) :
    review check_e5b7f3e671d2_20 e = .unmet ↔ gap check_e5b7f3e671d2_20 e :=
  gap_iff check_e5b7f3e671d2_20 e
example : tests check_e5b7f3e671d2_20 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《兰州市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a55e22f13d53
原文节选
第二十九条（节选）　开发建设黄河文化旅游项目应当符合黄河防洪和河道管理要求，
规定要求核对
-/
def check_e5b7f3e671d2_29 : Rule := ⟨.provisions, "开发建设黄河文化旅游项目", "符合", "黄河防洪和河道管理要求", []⟩
theorem rule_e5b7f3e671d2_29 (e : Evidence) :
    review check_e5b7f3e671d2_29 e = .unmet ↔ gap check_e5b7f3e671d2_29 e :=
  gap_iff check_e5b7f3e671d2_29 e
example : tests check_e5b7f3e671d2_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第四条（节选）　大景区保护管理应当坚持保护优先、科学规划、统一管理、服务公众、永续利用的原则，
并列原则核对
-/
def check_02bf2fd9aeaf_4 : Rule := ⟨.principles, "大景区保护管理", "坚持", "保护优先", ["科学规划", "统一管理", "服务公众", "永续利用"]⟩
theorem rule_02bf2fd9aeaf_4 (e : Evidence) :
    review check_02bf2fd9aeaf_4 e = .unmet ↔ gap check_02bf2fd9aeaf_4 e :=
  gap_iff check_02bf2fd9aeaf_4 e
example : tests check_02bf2fd9aeaf_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第三条（节选）　兰州牛肉拉面产业促进工作应当坚持政府引导、市场主导、行业推动、标准引领、质量保障、品牌驱动、守正创新的原则。
并列原则核对
-/
def check_738d7c8bed5c_3 : Rule := ⟨.principles, "兰州牛肉拉面产业促进工作", "坚持", "政府引导", ["市场主导", "行业推动", "标准引领", "质量保障", "品牌驱动", "守正创新"]⟩
theorem rule_738d7c8bed5c_3 (e : Evidence) :
    review check_738d7c8bed5c_3 e = .unmet ↔ gap check_738d7c8bed5c_3 e :=
  gap_iff check_738d7c8bed5c_3 e
example : tests check_738d7c8bed5c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《兰州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a
原文节选
第九条（节选）　开发区管委会及其工作人员应当遵循廉洁、高效和公开、公平、公正的原则，
并列原则核对
-/
def check_b0d80e4bd7f5_9 : Rule := ⟨.principles, "开发区管委会及其工作人员", "遵循", "廉洁", ["高效和公开", "公平", "公正"]⟩
theorem rule_b0d80e4bd7f5_9 (e : Evidence) :
    review check_b0d80e4bd7f5_9 e = .unmet ↔ gap check_b0d80e4bd7f5_9 e :=
  gap_iff check_b0d80e4bd7f5_9 e
example : tests check_b0d80e4bd7f5_9 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第三十二条（节选）　高新区的信息化建设应当符合本市信息化建设总体规划，
规划方案核对
-/
def check_946244cafcce_32 : Rule := ⟨.planning, "高新区的信息化建设", "符合", "本市信息化建设总体规划", []⟩
theorem rule_946244cafcce_32 (e : Evidence) :
    review check_946244cafcce_32 e = .unmet ↔ gap check_946244cafcce_32 e :=
  gap_iff check_946244cafcce_32 e
example : tests check_946244cafcce_32 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《连城国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324
原文节选
第四条（节选）　保护区的建设和管理应当坚持依法保护、生态优先、协调发展的原则。
并列原则核对
-/
def check_0f0b676b9184_4 : Rule := ⟨.principles, "保护区的建设和管理", "坚持", "依法保护", ["生态优先", "协调发展"]⟩
theorem rule_0f0b676b9184_4 (e : Evidence) :
    review check_0f0b676b9184_4 e = .unmet ↔ gap check_0f0b676b9184_4 e :=
  gap_iff check_0f0b676b9184_4 e
example : tests check_0f0b676b9184_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《连城国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324
原文节选
第十七条（节选）　进入保护区的外国人，应当遵守有关保护区的法律、法规和规定，
规定要求核对
-/
def check_0f0b676b9184_17 : Rule := ⟨.provisions, "进入保护区的外国人，", "遵守", "有关保护区的法律、法规和规定", []⟩
theorem rule_0f0b676b9184_17 (e : Evidence) :
    review check_0f0b676b9184_17 e = .unmet ↔ gap check_0f0b676b9184_17 e :=
  gap_iff check_0f0b676b9184_17 e
example : tests check_0f0b676b9184_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
