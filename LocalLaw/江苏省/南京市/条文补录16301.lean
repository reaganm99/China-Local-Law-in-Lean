import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第二十六条（节选）　历史城区保护责任人应当落实整体保护、全面保护、系统保护政策和措施，履行下列保护责任：（一）保护传统格局，合理控制建设规模，延续不同历史时期形成的风貌特征。（二）保护历史城区及其所依存的城址环境，保护历代都城格局，保护历史轴线、历史道路、历史街巷和特色林荫道。
按引导语核对前两项义务
-/
def check_9c6f3c48c5e0_26 : Rule :=
  ⟨"历史城区保护责任人应当落实整体保护、全面保护、系统保护政策和措施，履行下列保护责任", .must, "保护传统格局，合理控制建设规模，延续不同历史时期形成的风貌特征", "保护历史城区及其所依存的城址环境，保护历代都城格局，保护历史轴线、历史道路、历史街巷和特色林荫道"⟩
theorem rule_9c6f3c48c5e0_26 (e : Evidence) (i : Position) :
    review check_9c6f3c48c5e0_26 e i = .fulfilled ↔
    e.applies check_9c6f3c48c5e0_26 i (words check_9c6f3c48c5e0_26 i) = .yes ∧
    e.fact check_9c6f3c48c5e0_26 i (words check_9c6f3c48c5e0_26 i) = .yes :=
  positive_iff check_9c6f3c48c5e0_26 e i
example : tests check_9c6f3c48c5e0_26 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第五十五条（节选）　本条例下列用语的含义：（一）历史地段，是指未核定公布为历史文化街区，且不在历史文化名镇、名村和传统村落保护范围内，能够真实反映一定历史时期传统风貌、历史格局和文化特色，具有一定保护价值的地段。（二）古镇，是指尚未公布为历史文化名镇、具有特定历史时期传统风貌和格局的镇或者街道。
按引导语核对前两项的归属
-/
def check_9c6f3c48c5e0_55 : Rule :=
  ⟨"本条例下列用语的含义", .member, "历史地段，是指未核定公布为历史文化街区，且不在历史文化名镇、名村和传统村落保护范围内，能够真实反映一定历史时期传统风貌、历史格局和文化特色，具有一定保护价值的地段", "古镇，是指尚未公布为历史文化名镇、具有特定历史时期传统风貌和格局的镇或者街道"⟩
theorem rule_9c6f3c48c5e0_55 (e : Evidence) (i : Position) :
    review check_9c6f3c48c5e0_55 e i = .listed ↔
    e.applies check_9c6f3c48c5e0_55 i (words check_9c6f3c48c5e0_55 i) = .yes ∧
    e.fact check_9c6f3c48c5e0_55 i (words check_9c6f3c48c5e0_55 i) = .yes :=
  positive_iff check_9c6f3c48c5e0_55 e i
example : tests check_9c6f3c48c5e0_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第七十一条（节选）　市、区、江北新区相关行政主管部门应当按照各自职责，负责下列事项的管理工作：（一）城乡建设行政主管部门负责房屋建筑工程质量保修、燃气等监督检查；（二）规划和自然资源行政主管部门负责对建设工程实施规划管理；
按引导语核对前两项的归属
-/
def check_0d36b2fd5de1_71 : Rule :=
  ⟨"市、区、江北新区相关行政主管部门应当按照各自职责，负责下列事项的管理工作", .member, "城乡建设行政主管部门负责房屋建筑工程质量保修、燃气等监督检查", "规划和自然资源行政主管部门负责对建设工程实施规划管理"⟩
theorem rule_0d36b2fd5de1_71 (e : Evidence) (i : Position) :
    review check_0d36b2fd5de1_71 e i = .listed ↔
    e.applies check_0d36b2fd5de1_71 i (words check_0d36b2fd5de1_71 i) = .yes ∧
    e.fact check_0d36b2fd5de1_71 i (words check_0d36b2fd5de1_71 i) = .yes :=
  positive_iff check_0d36b2fd5de1_71 e i
example : tests check_0d36b2fd5de1_71 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第四十五条（节选）　供水设施的维护责任按照下列规定划分，法律、法规另有规定的除外：（一）居民住宅供水设施的维护，按照省、市物业管理和供水管理的规定执行；（二）非居民用户内部供水管道及其他供水设施的维护，由产权单位、使用单位或者其委托的单位负责。
按引导语核对前两项的归属
-/
def check_489c86034bc0_45 : Rule :=
  ⟨"供水设施的维护责任按照下列规定划分，法律、法规另有规定的除外", .member, "居民住宅供水设施的维护，按照省、市物业管理和供水管理的规定执行", "非居民用户内部供水管道及其他供水设施的维护，由产权单位、使用单位或者其委托的单位负责"⟩
theorem rule_489c86034bc0_45 (e : Evidence) (i : Position) :
    review check_489c86034bc0_45 e i = .listed ↔
    e.applies check_489c86034bc0_45 i (words check_489c86034bc0_45 i) = .yes ∧
    e.fact check_489c86034bc0_45 i (words check_489c86034bc0_45 i) = .yes :=
  positive_iff check_489c86034bc0_45 e i
example : tests check_489c86034bc0_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第四十八条（节选）　其他相关行政主管部门履行下列供节水监督管理职责：（一）发展和改革行政主管部门负责市级政府投资的供节水项目计划管理，统筹推进审批工作，制定和调整供水价格；（二）生态环境行政主管部门负责饮用水源地水质监测预警工作，会同有关行政主管部门负责饮用水源地生态环境保护的监督管理；
按引导语核对前两项的归属
-/
def check_489c86034bc0_48 : Rule :=
  ⟨"其他相关行政主管部门履行下列供节水监督管理职责", .member, "发展和改革行政主管部门负责市级政府投资的供节水项目计划管理，统筹推进审批工作，制定和调整供水价格", "生态环境行政主管部门负责饮用水源地水质监测预警工作，会同有关行政主管部门负责饮用水源地生态环境保护的监督管理"⟩
theorem rule_489c86034bc0_48 (e : Evidence) (i : Position) :
    review check_489c86034bc0_48 e i = .listed ↔
    e.applies check_489c86034bc0_48 i (words check_489c86034bc0_48 i) = .yes ∧
    e.fact check_489c86034bc0_48 i (words check_489c86034bc0_48 i) = .yes :=
  positive_iff check_489c86034bc0_48 e i
example : tests check_489c86034bc0_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第六条（节选）　在公路、公路用地范围内禁止下列行为:（一）设置棚屋、摊点、农贸市场、维修场、停车场、洗车场、加油站及其他类似设施；（二）采矿、取土、沤肥、烧窑、制坯、烧荒、引水灌溉、打谷晒场、种植作物及其他类似作业；
按引导语核对前两项禁止事项
-/
def check_62b28c224f87_6 : Rule :=
  ⟨"在公路、公路用地范围内禁止下列行为", .ban, "设置棚屋、摊点、农贸市场、维修场、停车场、洗车场、加油站及其他类似设施", "采矿、取土、沤肥、烧窑、制坯、烧荒、引水灌溉、打谷晒场、种植作物及其他类似作业"⟩
theorem rule_62b28c224f87_6 (e : Evidence) (i : Position) :
    review check_62b28c224f87_6 e i = .prohibited ↔
    e.applies check_62b28c224f87_6 i (words check_62b28c224f87_6 i) = .yes ∧
    e.fact check_62b28c224f87_6 i (words check_62b28c224f87_6 i) = .yes :=
  positive_iff check_62b28c224f87_6 e i
example : tests check_62b28c224f87_6 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第三十六条（节选）　本条例下列用语的含义是：（一）“公路”是指经公路主管部门验收认定的城间、城乡间、乡间能行驶汽车的公共道路。公路包括公路的路基、路面、桥梁、涵洞、隧道。（二）“公路用地”是指公路两侧边沟（或者截水沟）及边沟（或者截水沟）以外不少于一米范围的土地。
按引导语核对前两项的归属
-/
def check_62b28c224f87_36 : Rule :=
  ⟨"本条例下列用语的含义是", .member, "“公路”是指经公路主管部门验收认定的城间、城乡间、乡间能行驶汽车的公共道路。公路包括公路的路基、路面、桥梁、涵洞、隧道", "“公路用地”是指公路两侧边沟（或者截水沟）及边沟（或者截水沟）以外不少于一米范围的土地"⟩
theorem rule_62b28c224f87_36 (e : Evidence) (i : Position) :
    review check_62b28c224f87_36 e i = .listed ↔
    e.applies check_62b28c224f87_36 i (words check_62b28c224f87_36 i) = .yes ∧
    e.fact check_62b28c224f87_36 i (words check_62b28c224f87_36 i) = .yes :=
  positive_iff check_62b28c224f87_36 e i
example : tests check_62b28c224f87_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第十八条（节选）　公安部门应当建立重点管理区养犬管理电子档案，记载下列事项：（一）养犬人姓名或者单位名称、地址、联系方式；（二）犬只品种、照片、主要体貌特征；
按引导语核对前两项的归属
-/
def check_7856588b0f28_18 : Rule :=
  ⟨"公安部门应当建立重点管理区养犬管理电子档案，记载下列事项", .member, "养犬人姓名或者单位名称、地址、联系方式", "犬只品种、照片、主要体貌特征"⟩
theorem rule_7856588b0f28_18 (e : Evidence) (i : Position) :
    review check_7856588b0f28_18 e i = .listed ↔
    e.applies check_7856588b0f28_18 i (words check_7856588b0f28_18 i) = .yes ∧
    e.fact check_7856588b0f28_18 i (words check_7856588b0f28_18 i) = .yes :=
  positive_iff check_7856588b0f28_18 e i
example : tests check_7856588b0f28_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市农田水利条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f16c306f04e7
原文节选
第二十一条（节选）　农田水利工程管理范围内禁止下列活动：（一）堆放阻碍蓄水、输水、排水的物体；（二）建设妨碍蓄水、输水、排水的建（构）筑物；
按引导语核对前两项禁止事项
-/
def check_48671c1c494c_21 : Rule :=
  ⟨"农田水利工程管理范围内禁止下列活动", .ban, "堆放阻碍蓄水、输水、排水的物体", "建设妨碍蓄水、输水、排水的建（构）筑物"⟩
theorem rule_48671c1c494c_21 (e : Evidence) (i : Position) :
    review check_48671c1c494c_21 e i = .prohibited ↔
    e.applies check_48671c1c494c_21 i (words check_48671c1c494c_21 i) = .yes ∧
    e.fact check_48671c1c494c_21 i (words check_48671c1c494c_21 i) = .yes :=
  positive_iff check_48671c1c494c_21 e i
example : tests check_48671c1c494c_21 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第二十五条（节选）　禁止下列损害城市绿化行为:（一）在树木上刻划、钉钉，缠绕绳索，架设电线电缆或者照明设施；（二）擅自采摘花果、采收种条、采挖中草药或者种苗；
按引导语核对前两项禁止事项
-/
def check_6b6011b9f5ed_25 : Rule :=
  ⟨"禁止下列损害城市绿化行为", .ban, "在树木上刻划、钉钉，缠绕绳索，架设电线电缆或者照明设施", "擅自采摘花果、采收种条、采挖中草药或者种苗"⟩
theorem rule_6b6011b9f5ed_25 (e : Evidence) (i : Position) :
    review check_6b6011b9f5ed_25 e i = .prohibited ↔
    e.applies check_6b6011b9f5ed_25 i (words check_6b6011b9f5ed_25 i) = .yes ∧
    e.fact check_6b6011b9f5ed_25 i (words check_6b6011b9f5ed_25 i) = .yes :=
  positive_iff check_6b6011b9f5ed_25 e i
example : tests check_6b6011b9f5ed_25 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第二十六条（节选）　民政、财政、人力资源和社会保障行政主管部门及用人单位应当对见义勇为死亡人员的遗属，按照下列规定予以抚恤或者补助：（一）依法评定为烈士的，按照烈士遗属保障相关规定予以保障；（二）不符合烈士评定条件，属于视同因公牺牲情形的，参照国家有关军人抚恤优待的相关规定予以抚恤；
按引导语核对前两项的归属
-/
def check_7f7dfbdd987e_26 : Rule :=
  ⟨"民政、财政、人力资源和社会保障行政主管部门及用人单位应当对见义勇为死亡人员的遗属，按照下列规定予以抚恤或者补助", .member, "依法评定为烈士的，按照烈士遗属保障相关规定予以保障", "不符合烈士评定条件，属于视同因公牺牲情形的，参照国家有关军人抚恤优待的相关规定予以抚恤"⟩
theorem rule_7f7dfbdd987e_26 (e : Evidence) (i : Position) :
    review check_7f7dfbdd987e_26 e i = .listed ↔
    e.applies check_7f7dfbdd987e_26 i (words check_7f7dfbdd987e_26 i) = .yes ∧
    e.fact check_7f7dfbdd987e_26 i (words check_7f7dfbdd987e_26 i) = .yes :=
  positive_iff check_7f7dfbdd987e_26 e i
example : tests check_7f7dfbdd987e_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第四十五条（节选）　相关单位有下列情形之一的，由有关部门责令限期改正，情节严重的，依法追究有关主管人员和直接责任人员的责任；构成犯罪的，依法追究刑事责任：（一）应当受理举荐、申报见义勇为材料而未受理的；（二）未按照规定及时调查、核实、确认见义勇为的；
按引导语核对前两项的归属
-/
def check_7f7dfbdd987e_45 : Rule :=
  ⟨"相关单位有下列情形之一的，由有关部门责令限期改正，情节严重的，依法追究有关主管人员和直接责任人员的责任；构成犯罪的，依法追究刑事责任", .member, "应当受理举荐、申报见义勇为材料而未受理的", "未按照规定及时调查、核实、确认见义勇为的"⟩
theorem rule_7f7dfbdd987e_45 (e : Evidence) (i : Position) :
    review check_7f7dfbdd987e_45 e i = .listed ↔
    e.applies check_7f7dfbdd987e_45 i (words check_7f7dfbdd987e_45 i) = .yes ∧
    e.fact check_7f7dfbdd987e_45 i (words check_7f7dfbdd987e_45 i) = .yes :=
  positive_iff check_7f7dfbdd987e_45 e i
example : tests check_7f7dfbdd987e_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第十一条（节选）　生产经营单位应当根据本单位实际，建立并实施下列安全生产管理制度：（一）全员安全生产责任制；（二）安全生产会议制度；
按引导语核对前两项的归属
-/
def check_6ccc1caf355f_11 : Rule :=
  ⟨"生产经营单位应当根据本单位实际，建立并实施下列安全生产管理制度", .member, "全员安全生产责任制", "安全生产会议制度"⟩
theorem rule_6ccc1caf355f_11 (e : Evidence) (i : Position) :
    review check_6ccc1caf355f_11 e i = .listed ↔
    e.applies check_6ccc1caf355f_11 i (words check_6ccc1caf355f_11 i) = .yes ∧
    e.fact check_6ccc1caf355f_11 i (words check_6ccc1caf355f_11 i) = .yes :=
  positive_iff check_6ccc1caf355f_11 e i
example : tests check_6ccc1caf355f_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第四十六条（节选）　负有安全生产监督管理职责的部门应当运用信息化手段，开展下列安全风险防控工作：（一）加强感知设备建设规划和运用；（二）实行在线监管、远程监管、移动监管和智能预警等非现场监管；
按引导语核对前两项的归属
-/
def check_6ccc1caf355f_46 : Rule :=
  ⟨"负有安全生产监督管理职责的部门应当运用信息化手段，开展下列安全风险防控工作", .member, "加强感知设备建设规划和运用", "实行在线监管、远程监管、移动监管和智能预警等非现场监管"⟩
theorem rule_6ccc1caf355f_46 (e : Evidence) (i : Position) :
    review check_6ccc1caf355f_46 e i = .listed ↔
    e.applies check_6ccc1caf355f_46 i (words check_6ccc1caf355f_46 i) = .yes ∧
    e.fact check_6ccc1caf355f_46 i (words check_6ccc1caf355f_46 i) = .yes :=
  positive_iff check_6ccc1caf355f_46 e i
example : tests check_6ccc1caf355f_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第五十四条（节选）　农村房屋有下列危及公共安全情形之一的，由区房屋安全行政主管部门责令停止使用，必要时由区人民政府组织相关部门和镇人民政府、街道办事处实施应急抢险：（一）出现局部坍塌的；（二）随时有坍塌危险的；
按引导语核对前两项的归属
-/
def check_6d2f56e34b06_54 : Rule :=
  ⟨"农村房屋有下列危及公共安全情形之一的，由区房屋安全行政主管部门责令停止使用，必要时由区人民政府组织相关部门和镇人民政府、街道办事处实施应急抢险", .member, "出现局部坍塌的", "随时有坍塌危险的"⟩
theorem rule_6d2f56e34b06_54 (e : Evidence) (i : Position) :
    review check_6d2f56e34b06_54 e i = .listed ↔
    e.applies check_6d2f56e34b06_54 i (words check_6d2f56e34b06_54 i) = .yes ∧
    e.fact check_6d2f56e34b06_54 i (words check_6d2f56e34b06_54 i) = .yes :=
  positive_iff check_6d2f56e34b06_54 e i
example : tests check_6d2f56e34b06_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第二十三条（节选）　本市倡导下列文明行为：（一）低碳生活，节约水、电力、燃油、天然气等资源；（二）文明用餐，合理消费，推行分餐或者使用公筷、公勺，践行“光盘行动”；
按引导语核对前两项的归属
-/
def check_df0d94c62513_23 : Rule :=
  ⟨"本市倡导下列文明行为", .member, "低碳生活，节约水、电力、燃油、天然气等资源", "文明用餐，合理消费，推行分餐或者使用公筷、公勺，践行“光盘行动”"⟩
theorem rule_df0d94c62513_23 (e : Evidence) (i : Position) :
    review check_df0d94c62513_23 e i = .listed ↔
    e.applies check_df0d94c62513_23 i (words check_df0d94c62513_23 i) = .yes ∧
    e.fact check_df0d94c62513_23 i (words check_df0d94c62513_23 i) = .yes :=
  positive_iff check_df0d94c62513_23 e i
example : tests check_df0d94c62513_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文节选
第二十六条（节选）　旅游管理部门应当与有关部门共同做好假日旅游的下列管理和服务工作：（一）建立发布旅游信息统计预报系统；（二）制定重点旅游景区、景点分流预案，及时进行疏导；
按引导语核对前两项的归属
-/
def check_8467310cf4b0_26 : Rule :=
  ⟨"旅游管理部门应当与有关部门共同做好假日旅游的下列管理和服务工作", .member, "建立发布旅游信息统计预报系统", "制定重点旅游景区、景点分流预案，及时进行疏导"⟩
theorem rule_8467310cf4b0_26 (e : Evidence) (i : Position) :
    review check_8467310cf4b0_26 e i = .listed ↔
    e.applies check_8467310cf4b0_26 i (words check_8467310cf4b0_26 i) = .yes ∧
    e.fact check_8467310cf4b0_26 i (words check_8467310cf4b0_26 i) = .yes :=
  positive_iff check_8467310cf4b0_26 e i
example : tests check_8467310cf4b0_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第三十七条（节选）　生态环境主管部门履行下列职责：（一）负责水环境保护的统一监督管理，承担水环境保护推进机制的日常工作。（二）会同有关部门制定全市和各流域重点水污染物排放总量的分解方案和削减计划，定期公布重点水污染物排放总量控制指标及其完成情况。
按引导语核对前两项义务
-/
def check_ef787242ea2c_37 : Rule :=
  ⟨"生态环境主管部门履行下列职责", .must, "负责水环境保护的统一监督管理，承担水环境保护推进机制的日常工作", "会同有关部门制定全市和各流域重点水污染物排放总量的分解方案和削减计划，定期公布重点水污染物排放总量控制指标及其完成情况"⟩
theorem rule_ef787242ea2c_37 (e : Evidence) (i : Position) :
    review check_ef787242ea2c_37 e i = .fulfilled ↔
    e.applies check_ef787242ea2c_37 i (words check_ef787242ea2c_37 i) = .yes ∧
    e.fact check_ef787242ea2c_37 i (words check_ef787242ea2c_37 i) = .yes :=
  positive_iff check_ef787242ea2c_37 e i
example : tests check_ef787242ea2c_37 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《南京市渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b762492bf1bc1
原文节选
第十三条（节选）　禁止下列危害水生动植物的行为：（一）非法捕、杀国家和省重点保护的水生野生动物的;（二）非法出售、收购、运输、携带国家和省重点保护的水生野生动物及其产品的；
按引导语核对前两项禁止事项
-/
def check_1e05d82c6c55_13 : Rule :=
  ⟨"禁止下列危害水生动植物的行为", .ban, "非法捕、杀国家和省重点保护的水生野生动物的", "非法出售、收购、运输、携带国家和省重点保护的水生野生动物及其产品的"⟩
theorem rule_1e05d82c6c55_13 (e : Evidence) (i : Position) :
    review check_1e05d82c6c55_13 e i = .prohibited ↔
    e.applies check_1e05d82c6c55_13 i (words check_1e05d82c6c55_13 i) = .yes ∧
    e.fact check_1e05d82c6c55_13 i (words check_1e05d82c6c55_13 i) = .yes :=
  positive_iff check_1e05d82c6c55_13 e i
example : tests check_1e05d82c6c55_13 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第二十二条（节选）　燃气用户应当在具备安全用气条件的场所正确使用燃气和燃气设施设备，并遵守下列规定：（一）按照规定安装、使用符合有关标准和规范的燃气燃烧器具及其连接管、燃气泄漏安全保护装置，并按照使用年限或者国家明令淘汰要求进行更换；（二）使用符合国家标准的液化石油气调压装置；
按引导语核对前两项的归属
-/
def check_13a148e8e314_22 : Rule :=
  ⟨"燃气用户应当在具备安全用气条件的场所正确使用燃气和燃气设施设备，并遵守下列规定", .member, "按照规定安装、使用符合有关标准和规范的燃气燃烧器具及其连接管、燃气泄漏安全保护装置，并按照使用年限或者国家明令淘汰要求进行更换", "使用符合国家标准的液化石油气调压装置"⟩
theorem rule_13a148e8e314_22 (e : Evidence) (i : Position) :
    review check_13a148e8e314_22 e i = .listed ↔
    e.applies check_13a148e8e314_22 i (words check_13a148e8e314_22 i) = .yes ∧
    e.fact check_13a148e8e314_22 i (words check_13a148e8e314_22 i) = .yes :=
  positive_iff check_13a148e8e314_22 e i
example : tests check_13a148e8e314_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第三条（节选）　本市生活垃圾按照下列标准分类：（一）可回收物，是指适宜回收和可循环再利用的生活废弃物，主要包括废纸类、塑料类、玻璃类、金属类、织物类等。（二）有害垃圾，是指对人体健康、自然环境造成直接或者潜在危害的生活废弃物，主要包括充电电池、扣式电池、灯管、弃置药品、杀虫剂（容器）、水银产品等。
按引导语核对前两项的归属
-/
def check_ed9d801dc2e4_3 : Rule :=
  ⟨"本市生活垃圾按照下列标准分类", .member, "可回收物，是指适宜回收和可循环再利用的生活废弃物，主要包括废纸类、塑料类、玻璃类、金属类、织物类等", "有害垃圾，是指对人体健康、自然环境造成直接或者潜在危害的生活废弃物，主要包括充电电池、扣式电池、灯管、弃置药品、杀虫剂（容器）、水银产品等"⟩
theorem rule_ed9d801dc2e4_3 (e : Evidence) (i : Position) :
    review check_ed9d801dc2e4_3 e i = .listed ↔
    e.applies check_ed9d801dc2e4_3 i (words check_ed9d801dc2e4_3 i) = .yes ∧
    e.fact check_ed9d801dc2e4_3 i (words check_ed9d801dc2e4_3 i) = .yes :=
  positive_iff check_ed9d801dc2e4_3 e i
example : tests check_ed9d801dc2e4_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第三十八条（节选）　生活垃圾处置单位应当按照有关规定和技术规范进行处置，并遵守下列规定：（一）配备处置设施以及合格的管理人员和作业人员；（二）设置在线监测系统，并保持正常运行；
按引导语核对前两项的归属
-/
def check_ed9d801dc2e4_38 : Rule :=
  ⟨"生活垃圾处置单位应当按照有关规定和技术规范进行处置，并遵守下列规定", .member, "配备处置设施以及合格的管理人员和作业人员", "设置在线监测系统，并保持正常运行"⟩
theorem rule_ed9d801dc2e4_38 (e : Evidence) (i : Position) :
    review check_ed9d801dc2e4_38 e i = .listed ↔
    e.applies check_ed9d801dc2e4_38 i (words check_ed9d801dc2e4_38 i) = .yes ∧
    e.fact check_ed9d801dc2e4_38 i (words check_ed9d801dc2e4_38 i) = .yes :=
  positive_iff check_ed9d801dc2e4_38 e i
example : tests check_ed9d801dc2e4_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第五十条（节选）　公民、法人和其他组织有重复侵犯知识产权、拒不执行行政处理决定等知识产权违法行为，情节严重的，除依法承担法律责任外，负有知识产权管理职责的部门及有关部门可以采取下列措施：（一）不适用告知承诺等便利化行政管理措施；（二）列为重点监管对象，提高抽查比例，增加检查频次，加强现场检查；
按引导语核对前两项的归属
-/
def check_719bc0378481_50 : Rule :=
  ⟨"公民、法人和其他组织有重复侵犯知识产权、拒不执行行政处理决定等知识产权违法行为，情节严重的，除依法承担法律责任外，负有知识产权管理职责的部门及有关部门可以采取下列措施", .member, "不适用告知承诺等便利化行政管理措施", "列为重点监管对象，提高抽查比例，增加检查频次，加强现场检查"⟩
theorem rule_719bc0378481_50 (e : Evidence) (i : Position) :
    review check_719bc0378481_50 e i = .listed ↔
    e.applies check_719bc0378481_50 i (words check_719bc0378481_50 i) = .yes ∧
    e.fact check_719bc0378481_50 i (words check_719bc0378481_50 i) = .yes :=
  positive_iff check_719bc0378481_50 e i
example : tests check_719bc0378481_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第三十九条（节选）　行政机关、法律法规授权具有管理公共事务职能的组织等在法定权限范围内，对一般失信主体就相关联的事项采取下列惩戒措施：（一）列为重点监管对象，提高抽查比例，增加检查频次，加强现场检查；（二）行政管理中不适用告知承诺等便利化措施；
按引导语核对前两项的归属
-/
def check_515e0fb155dc_39 : Rule :=
  ⟨"行政机关、法律法规授权具有管理公共事务职能的组织等在法定权限范围内，对一般失信主体就相关联的事项采取下列惩戒措施", .member, "列为重点监管对象，提高抽查比例，增加检查频次，加强现场检查", "行政管理中不适用告知承诺等便利化措施"⟩
theorem rule_515e0fb155dc_39 (e : Evidence) (i : Position) :
    review check_515e0fb155dc_39 e i = .listed ↔
    e.applies check_515e0fb155dc_39 i (words check_515e0fb155dc_39 i) = .yes ∧
    e.fact check_515e0fb155dc_39 i (words check_515e0fb155dc_39 i) = .yes :=
  positive_iff check_515e0fb155dc_39 e i
example : tests check_515e0fb155dc_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第七十二条（节选）　社会信用行政主管部门、市公共信用信息管理机构、公共信用信息提供单位及其工作人员违反本条例规定，有下列行为之一的，由上级主管部门或者所在单位责令改正；造成严重后果的，追究单位责任，对相关工作人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定归集公共信用信息、提供查询服务的；（二）未按照规定查询公共信用信息、使用信用产品的；
按引导语核对前两项的归属
-/
def check_515e0fb155dc_72 : Rule :=
  ⟨"社会信用行政主管部门、市公共信用信息管理机构、公共信用信息提供单位及其工作人员违反本条例规定，有下列行为之一的，由上级主管部门或者所在单位责令改正；造成严重后果的，追究单位责任，对相关工作人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "未按照规定归集公共信用信息、提供查询服务的", "未按照规定查询公共信用信息、使用信用产品的"⟩
theorem rule_515e0fb155dc_72 (e : Evidence) (i : Position) :
    review check_515e0fb155dc_72 e i = .listed ↔
    e.applies check_515e0fb155dc_72 i (words check_515e0fb155dc_72 i) = .yes ∧
    e.fact check_515e0fb155dc_72 i (words check_515e0fb155dc_72 i) = .yes :=
  positive_iff check_515e0fb155dc_72 e i
example : tests check_515e0fb155dc_72 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第五十五条（节选）　有关行政主管部门按照下列规定共同做好道路交通安全管理工作：（一）应急管理行政主管部门负责对有关单位开展道路交通安全专项检查工作进行监督和指导，督促道路交通安全责任的落实；（二）交通运输行政主管部门负责对运输企业和客运场（站）的道路运输安全进行监督检查；督促所辖单位做好交通设施建设和移交前的维护、管理工作；加强机动车驾驶培训的行业管理，强化对驾驶人遵守道路交通安全法律、法规的教育；
按引导语核对前两项的归属
-/
def check_e3b6f3942ad4_55 : Rule :=
  ⟨"有关行政主管部门按照下列规定共同做好道路交通安全管理工作", .member, "应急管理行政主管部门负责对有关单位开展道路交通安全专项检查工作进行监督和指导，督促道路交通安全责任的落实", "交通运输行政主管部门负责对运输企业和客运场（站）的道路运输安全进行监督检查；督促所辖单位做好交通设施建设和移交前的维护、管理工作；加强机动车驾驶培训的行业管理，强化对驾驶人遵守道路交通安全法律、法规的教育"⟩
theorem rule_e3b6f3942ad4_55 (e : Evidence) (i : Position) :
    review check_e3b6f3942ad4_55 e i = .listed ↔
    e.applies check_e3b6f3942ad4_55 i (words check_e3b6f3942ad4_55 i) = .yes ∧
    e.fact check_e3b6f3942ad4_55 i (words check_e3b6f3942ad4_55 i) = .yes :=
  positive_iff check_e3b6f3942ad4_55 e i
example : tests check_e3b6f3942ad4_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第六十八条（节选）　违反本条例第十六条规定，在道路上行驶的机动车有下列情形的，按照以下规定处罚：（一）前后窗台放置、悬挂遮挡驾驶视线的物品的，处以五十元罚款；（二）前后车窗粘贴遮挡驾驶视线的文字、图案的，处以一百元罚款；
按引导语核对前两项的归属
-/
def check_e3b6f3942ad4_68 : Rule :=
  ⟨"违反本条例第十六条规定，在道路上行驶的机动车有下列情形的，按照以下规定处罚", .member, "前后窗台放置、悬挂遮挡驾驶视线的物品的，处以五十元罚款", "前后车窗粘贴遮挡驾驶视线的文字、图案的，处以一百元罚款"⟩
theorem rule_e3b6f3942ad4_68 (e : Evidence) (i : Position) :
    review check_e3b6f3942ad4_68 e i = .listed ↔
    e.applies check_e3b6f3942ad4_68 i (words check_e3b6f3942ad4_68 i) = .yes ∧
    e.fact check_e3b6f3942ad4_68 i (words check_e3b6f3942ad4_68 i) = .yes :=
  positive_iff check_e3b6f3942ad4_68 e i
example : tests check_e3b6f3942ad4_68 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第三十九条（节选）　邮政企业、快递企业应当履行下列安全管理职责，防范各类安全生产事故：（一）建立和落实企业安全生产制度，并将安全生产信息依法报送市邮政管理部门；（二）建立治安案件、涉嫌刑事犯罪案件报告制度；
按引导语核对前两项义务
-/
def check_263f170233a2_39 : Rule :=
  ⟨"邮政企业、快递企业应当履行下列安全管理职责，防范各类安全生产事故", .must, "建立和落实企业安全生产制度，并将安全生产信息依法报送市邮政管理部门", "建立治安案件、涉嫌刑事犯罪案件报告制度"⟩
theorem rule_263f170233a2_39 (e : Evidence) (i : Position) :
    review check_263f170233a2_39 e i = .fulfilled ↔
    e.applies check_263f170233a2_39 i (words check_263f170233a2_39 i) = .yes ∧
    e.fact check_263f170233a2_39 i (words check_263f170233a2_39 i) = .yes :=
  positive_iff check_263f170233a2_39 e i
example : tests check_263f170233a2_39 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第四十八条（节选）　有关行政主管部门按照下列规定共同做好长江岸线保护工作：（一）水行政主管部门负责长江防洪安全、河势控制、水资源保护、水土保持、河道整治等监督管理，依法查处非法采砂等行为；（二）发展和改革行政主管部门负责协调长江经济带跨地区、跨部门重大事项，督促检查重要工作落实情况；
按引导语核对前两项的归属
-/
def check_44474dc3f795_48 : Rule :=
  ⟨"有关行政主管部门按照下列规定共同做好长江岸线保护工作", .member, "水行政主管部门负责长江防洪安全、河势控制、水资源保护、水土保持、河道整治等监督管理，依法查处非法采砂等行为", "发展和改革行政主管部门负责协调长江经济带跨地区、跨部门重大事项，督促检查重要工作落实情况"⟩
theorem rule_44474dc3f795_48 (e : Evidence) (i : Position) :
    review check_44474dc3f795_48 e i = .listed ↔
    e.applies check_44474dc3f795_48 i (words check_44474dc3f795_48 i) = .yes ∧
    e.fact check_44474dc3f795_48 i (words check_44474dc3f795_48 i) = .yes :=
  positive_iff check_44474dc3f795_48 e i
example : tests check_44474dc3f795_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第十四条（节选）　长江桥梁隧道下列设施系统，应当与工程同步设计、同步施工、同步验收，所需经费纳入工程概算：（一）运营管理系统；（二）消防、通风排烟、防灾救援等安全系统；
按引导语核对前两项的归属
-/
def check_0bd80b8b2bd0_14 : Rule :=
  ⟨"长江桥梁隧道下列设施系统，应当与工程同步设计、同步施工、同步验收，所需经费纳入工程概算", .member, "运营管理系统", "消防、通风排烟、防灾救援等安全系统"⟩
theorem rule_0bd80b8b2bd0_14 (e : Evidence) (i : Position) :
    review check_0bd80b8b2bd0_14 e i = .listed ↔
    e.applies check_0bd80b8b2bd0_14 i (words check_0bd80b8b2bd0_14 i) = .yes ∧
    e.fact check_0bd80b8b2bd0_14 i (words check_0bd80b8b2bd0_14 i) = .yes :=
  positive_iff check_0bd80b8b2bd0_14 e i
example : tests check_0bd80b8b2bd0_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第十条（节选）　经国务院规定的部门或者国务院规定的地方人民政府批准，台湾同胞投资者可以投资下列项目:（一）以BOT方式投资基础设施项目；（二）举办连锁店、超级市场和商业零售企业；
按引导语核对前两项的归属
-/
def check_d2c817345546_10 : Rule :=
  ⟨"经国务院规定的部门或者国务院规定的地方人民政府批准，台湾同胞投资者可以投资下列项目", .member, "以BOT方式投资基础设施项目", "举办连锁店、超级市场和商业零售企业"⟩
theorem rule_d2c817345546_10 (e : Evidence) (i : Position) :
    review check_d2c817345546_10 e i = .listed ↔
    e.applies check_d2c817345546_10 i (words check_d2c817345546_10 i) = .yes ∧
    e.fact check_d2c817345546_10 i (words check_d2c817345546_10 i) = .yes :=
  positive_iff check_d2c817345546_10 e i
example : tests check_d2c817345546_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
