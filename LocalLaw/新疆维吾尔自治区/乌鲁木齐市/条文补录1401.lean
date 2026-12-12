import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文节选
第九条（节选）　管廊专项规划应当符合本市国土空间总体规划要求，
规划方案核对
-/
def check_34e5a026d9a4_9 : Rule := ⟨.planning, "管廊专项规划", "符合", "本市国土空间总体规划要求", []⟩
theorem rule_34e5a026d9a4_9 (e : Evidence) :
    review check_34e5a026d9a4_9 e = .unmet ↔ gap check_34e5a026d9a4_9 e :=
  gap_iff check_34e5a026d9a4_9 e
example : tests check_34e5a026d9a4_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文节选
第十条（节选）　管廊工程的设计应当符合管廊和各入廊管线相关标准和技术规范，
标准规范核对
-/
def check_34e5a026d9a4_10 : Rule := ⟨.technical, "管廊工程的设计", "符合", "管廊和各入廊管线相关标准和技术规范", []⟩
theorem rule_34e5a026d9a4_10 (e : Evidence) :
    review check_34e5a026d9a4_10 e = .unmet ↔ gap check_34e5a026d9a4_10 e :=
  gap_iff check_34e5a026d9a4_10 e
example : tests check_34e5a026d9a4_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文节选
第十四条（节选）　管廊建设工程的勘察、设计、施工，应当符合有关技术规范和标准。
标准规范核对
-/
def check_34e5a026d9a4_14 : Rule := ⟨.technical, "管廊建设工程的勘察、设计、施工，", "符合", "有关技术规范和标准", []⟩
theorem rule_34e5a026d9a4_14 (e : Evidence) :
    review check_34e5a026d9a4_14 e = .unmet ↔ gap check_34e5a026d9a4_14 e :=
  gap_iff check_34e5a026d9a4_14 e
example : tests check_34e5a026d9a4_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea
原文节选
第十条（节选）　乡规划、村规划应当符合城市总体规划、镇总体规划及相邻地区规划。
规划方案核对
-/
def check_4c38efe96492_10 : Rule := ⟨.planning, "乡规划、村规划", "符合", "城市总体规划、镇总体规划及相邻地区规划", []⟩
theorem rule_4c38efe96492_10 (e : Evidence) :
    review check_4c38efe96492_10 e = .unmet ↔ gap check_4c38efe96492_10 e :=
  gap_iff check_4c38efe96492_10 e
example : tests check_4c38efe96492_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第十一条（节选）　城市供水使用的设备、管材和器具，应当符合国家标准和行业标准。
标准规范核对
-/
def check_59caad0b5898_11 : Rule := ⟨.technical, "城市供水使用的设备、管材和器具，", "符合", "国家标准和行业标准", []⟩
theorem rule_59caad0b5898_11 (e : Evidence) :
    review check_59caad0b5898_11 e = .unmet ↔ gap check_59caad0b5898_11 e :=
  gap_iff check_59caad0b5898_11 e
example : tests check_59caad0b5898_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第二十八条（节选）　制定城市供水价格应当遵循补偿成本、合理收益、节约用水、公平负担的原则，
并列原则核对
-/
def check_59caad0b5898_28 : Rule := ⟨.principles, "制定城市供水价格", "遵循", "补偿成本", ["合理收益", "节约用水", "公平负担"]⟩
theorem rule_59caad0b5898_28 (e : Evidence) :
    review check_59caad0b5898_28 e = .unmet ↔ gap check_59caad0b5898_28 e :=
  gap_iff check_59caad0b5898_28 e
example : tests check_59caad0b5898_28 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第十六条（节选）　清扫保洁必须符合城市市容环境卫生管理的要求。
规定要求核对
-/
def check_c566d4a0ec6d_16 : Rule := ⟨.provisions, "清扫保洁", "符合", "城市市容环境卫生管理的要求", []⟩
theorem rule_c566d4a0ec6d_16 (e : Evidence) :
    review check_c566d4a0ec6d_16 e = .unmet ↔ gap check_c566d4a0ec6d_16 e :=
  gap_iff check_c566d4a0ec6d_16 e
example : tests check_c566d4a0ec6d_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079
原文节选
第三十四条（节选）　城市环境卫生设施，应当符合国家规定的城市环境卫生标准。
标准规范核对
-/
def check_c566d4a0ec6d_34 : Rule := ⟨.technical, "城市环境卫生设施，", "符合", "国家规定的城市环境卫生标准", []⟩
theorem rule_c566d4a0ec6d_34 (e : Evidence) :
    review check_c566d4a0ec6d_34 e = .unmet ↔ gap check_c566d4a0ec6d_34 e :=
  gap_iff check_c566d4a0ec6d_34 e
example : tests check_c566d4a0ec6d_34 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第十八条（节选）　排水单位排放的污水、废水，应当符合国家规定的污水、废水水质排放标准。
标准规范核对
-/
def check_50a753d7c8bd_18 : Rule := ⟨.technical, "排水单位排放的污水、废水，", "符合", "国家规定的污水、废水水质排放标准", []⟩
theorem rule_50a753d7c8bd_18 (e : Evidence) :
    review check_50a753d7c8bd_18 e = .unmet ↔ gap check_50a753d7c8bd_18 e :=
  gap_iff check_50a753d7c8bd_18 e
example : tests check_50a753d7c8bd_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第三十一条（节选）　供热企业的生产经营活动应当符合环境保护相关法律法规规定。
规定要求核对
-/
def check_b5316fb27c78_31 : Rule := ⟨.provisions, "供热企业的生产经营活动", "符合", "环境保护相关法律法规规定", []⟩
theorem rule_b5316fb27c78_31 (e : Evidence) :
    review check_b5316fb27c78_31 e = .unmet ↔ gap check_b5316fb27c78_31 e :=
  gap_iff check_b5316fb27c78_31 e
example : tests check_b5316fb27c78_31 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文节选
第五条（节选）　城市管理行政综合执法机关实施行政处罚，应当遵循合法、公正、公开的原则，
并列原则核对
-/
def check_bc659efdb77f_5 : Rule := ⟨.principles, "城市管理行政综合执法机关实施行政处罚，", "遵循", "合法", ["公正", "公开"]⟩
theorem rule_bc659efdb77f_5 (e : Evidence) :
    review check_bc659efdb77f_5 e = .unmet ↔ gap check_bc659efdb77f_5 e :=
  gap_iff check_bc659efdb77f_5 e
example : tests check_bc659efdb77f_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市道路照明设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f
原文节选
第十一条（节选）　单位投资建设的城市道路照明设施应当符合城市道路照明设施建设规划和安装、施工质量标准。
标准规范核对
-/
def check_8486c41c8afe_11 : Rule := ⟨.technical, "单位投资建设的城市道路照明设施", "符合", "城市道路照明设施建设规划和安装、施工质量标准", []⟩
theorem rule_8486c41c8afe_11 (e : Evidence) :
    review check_8486c41c8afe_11 e = .unmet ↔ gap check_8486c41c8afe_11 e :=
  gap_iff check_8486c41c8afe_11 e
example : tests check_8486c41c8afe_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142
原文节选
第十四条（节选）　新建、改建和扩建道路、公共交通设施、建筑物、居住区等应当符合国家无障碍设施工程建设标准。
标准规范核对
-/
def check_8bd8b17d80c3_14 : Rule := ⟨.technical, "新建、改建和扩建道路、公共交通设施、建筑物、居住区等", "符合", "国家无障碍设施工程建设标准", []⟩
theorem rule_8bd8b17d80c3_14 (e : Evidence) :
    review check_8bd8b17d80c3_14 e = .unmet ↔ gap check_8bd8b17d80c3_14 e :=
  gap_iff check_8bd8b17d80c3_14 e
example : tests check_8bd8b17d80c3_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文节选
第五条（节选）　机动车停车场的设置和管理应当遵循统一规划、分级管理、配套建设、方便群众、确保城市交通畅通的原则。
并列原则核对
-/
def check_3d742c8d7643_5 : Rule := ⟨.principles, "机动车停车场的设置和管理", "遵循", "统一规划", ["分级管理", "配套建设", "方便群众", "确保城市交通畅通"]⟩
theorem rule_3d742c8d7643_5 (e : Evidence) :
    review check_3d742c8d7643_5 e = .unmet ↔ gap check_3d742c8d7643_5 e :=
  gap_iff check_3d742c8d7643_5 e
example : tests check_3d742c8d7643_5 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第二十四条（节选）　非道路移动机械排放大气污染物应当符合本市执行的排放标准。
标准规范核对
-/
def check_bb0aee8de5a2_24 : Rule := ⟨.technical, "非道路移动机械排放大气污染物", "符合", "本市执行的排放标准", []⟩
theorem rule_bb0aee8de5a2_24 (e : Evidence) :
    review check_bb0aee8de5a2_24 e = .unmet ↔ gap check_bb0aee8de5a2_24 e :=
  gap_iff check_bb0aee8de5a2_24 e
example : tests check_bb0aee8de5a2_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d
原文节选
第四条（节选）　开发、利用和保护水资源，应当坚持全面规划、统筹兼顾、标本兼治、综合利用的原则，
并列原则核对
-/
def check_d381e2ed950a_4 : Rule := ⟨.principles, "开发、利用和保护水资源，", "坚持", "全面规划", ["统筹兼顾", "标本兼治", "综合利用"]⟩
theorem rule_d381e2ed950a_4 (e : Evidence) :
    review check_d381e2ed950a_4 e = .unmet ↔ gap check_d381e2ed950a_4 e :=
  gap_iff check_d381e2ed950a_4 e
example : tests check_d381e2ed950a_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第二十一条（节选）　用于出租的房屋，应当符合消防安全要求。
规定要求核对
-/
def check_1750f1c76530_21 : Rule := ⟨.provisions, "用于出租的房屋，", "符合", "消防安全要求", []⟩
theorem rule_1750f1c76530_21 (e : Evidence) :
    review check_1750f1c76530_21 e = .unmet ↔ gap check_1750f1c76530_21 e :=
  gap_iff check_1750f1c76530_21 e
example : tests check_1750f1c76530_21 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第二十条（节选）　公共供水管网漏损率应当符合国家标准，
标准规范核对
-/
def check_6ecc7719b904_20 : Rule := ⟨.technical, "公共供水管网漏损率", "符合", "国家标准", []⟩
theorem rule_6ecc7719b904_20 (e : Evidence) :
    review check_6ecc7719b904_20 e = .unmet ↔ gap check_6ecc7719b904_20 e :=
  gap_iff check_6ecc7719b904_20 e
example : tests check_6ecc7719b904_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
原文节选
第十二条（节选）　邮政企业向用户提供邮政普遍服务，应当执行国家规定的标准。
标准规范核对
-/
def check_eb4dafc7cff9_12 : Rule := ⟨.technical, "邮政企业向用户提供邮政普遍服务，", "执行", "国家规定的标准", []⟩
theorem rule_eb4dafc7cff9_12 (e : Evidence) :
    review check_eb4dafc7cff9_12 e = .unmet ↔ gap check_eb4dafc7cff9_12 e :=
  gap_iff check_eb4dafc7cff9_12 e
example : tests check_eb4dafc7cff9_12 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文节选
第十四条（节选）　各类建（构）筑物、场所和设施安装的防雷装置应当符合国家有关防雷标准的规定，
规定要求核对
-/
def check_4dbf274a3075_14 : Rule := ⟨.provisions, "各类建（构）筑物、场所和设施安装的防雷装置", "符合", "国家有关防雷标准的规定", []⟩
theorem rule_4dbf274a3075_14 (e : Evidence) :
    review check_4dbf274a3075_14 e = .unmet ↔ gap check_4dbf274a3075_14 e :=
  gap_iff check_4dbf274a3075_14 e
example : tests check_4dbf274a3075_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐市防雷减灾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161
原文节选
第十九条（节选）　防雷装置检测单位应当执行国家有关技术标准和规范，
规定要求核对
-/
def check_4dbf274a3075_19 : Rule := ⟨.provisions, "防雷装置检测单位", "执行", "国家有关技术标准和规范", []⟩
theorem rule_4dbf274a3075_19 (e : Evidence) :
    review check_4dbf274a3075_19 e = .unmet ↔ gap check_4dbf274a3075_19 e :=
  gap_iff check_4dbf274a3075_19 e
example : tests check_4dbf274a3075_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
原文节选
第三条（节选）　乌鲁木齐甘泉堡经济技术开发区（工业区）（以下简称开发区）的建设和发展应当坚持规划引领、市场导向、创新驱动、产业集聚、生态优先、用地集约的原则。
并列原则核对
-/
def check_e5b16929f94c_3 : Rule := ⟨.principles, "乌鲁木齐甘泉堡经济技术开发区（工业区）（以下简称开发区）的建设和发展", "坚持", "规划引领", ["市场导向", "创新驱动", "产业集聚", "生态优先", "用地集约"]⟩
theorem rule_e5b16929f94c_3 (e : Evidence) :
    review check_e5b16929f94c_3 e = .unmet ↔ gap check_e5b16929f94c_3 e :=
  gap_iff check_e5b16929f94c_3 e
example : tests check_e5b16929f94c_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
原文节选
第二十条（节选）　开发区应当执行国家、自治区、市有关劳动用工、劳动保护、安全生产、工业卫生、社会保障等方面的规定，
规定要求核对
-/
def check_e5b16929f94c_20 : Rule := ⟨.provisions, "开发区", "执行", "国家、自治区、市有关劳动用工、劳动保护、安全生产、工业卫生、社会保障等方面的规定", []⟩
theorem rule_e5b16929f94c_20 (e : Evidence) :
    review check_e5b16929f94c_20 e = .unmet ↔ gap check_e5b16929f94c_20 e :=
  gap_iff check_e5b16929f94c_20 e
example : tests check_e5b16929f94c_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
