import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第二十四条（节选）　市、县（市）区人民政府有关部门及其工作人员应当按照有利于经营主体的原则办理政务服务事项，并遵守下列规定：（一）按照办事指南的规定办理政务服务事项，不得对经营主体提出办事指南规定以外的要求；（二）能够通过政府部门之间信息共享获取的材料，不得要求经营主体提供；（三）需要进行现场踏勘、现场核查、技术审查、听证论证的，应当在规定时限内及时安排，不得推诿、拖延；（四）同一政务服务事项在同等情况下，应当同标准受理、同标准办理，不得差别对待；（五）不得与经营主体有任何影响依法履职的交往。
逐项履行和适用性核对
-/
def check_45549668c7df_24 : Rule :=
  ⟨"市、县（市）区人民政府有关部门及其工作人员应当按照有利于经营主体的原则办理政务服务事项，并遵守下列规定：", .joint, "按照办事指南的规定办理政务服务事项，不得对经营主体提出办事指南规定以外的要求", "能够通过政府部门之间信息共享获取的材料，不得要求经营主体提供", ["需要进行现场踏勘、现场核查、技术审查、听证论证的，应当在规定时限内及时安排，不得推诿、拖延",
   "同一政务服务事项在同等情况下，应当同标准受理、同标准办理，不得差别对待",
   "不得与经营主体有任何影响依法履职的交往"]⟩
theorem rule_45549668c7df_24 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_45549668c7df_24 s xs = hit check_45549668c7df_24.mode ↔
      s = .yes ∧ xs.length = count check_45549668c7df_24 ∧ witness check_45549668c7df_24.mode ∈ xs :=
  hit_iff check_45549668c7df_24 s xs
example : tests check_45549668c7df_24 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《长春市制定地方性法规的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287473b5325c
原文节选
第四十二条（节选）　法规有以下情况之一的，由常务委员会解释：（一）法规的规定需要进一步明确具体含义的；（二）法规制定后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_3808b0159140_42 : Rule :=
  ⟨"法规有以下情况之一的，由常务委员会解释：", .trigger, "法规的规定需要进一步明确具体含义的", "法规制定后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_3808b0159140_42 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_3808b0159140_42 s xs = hit check_3808b0159140_42.mode ↔
      s = .yes ∧ xs.length = count check_3808b0159140_42 ∧ witness check_3808b0159140_42.mode ∈ xs :=
  hit_iff check_3808b0159140_42 s xs
example : tests check_3808b0159140_42 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第十七条（节选）　城市照明管理，应当达到下列要求：（一）设施设置符合有关规划和技术规范；（二）新建道路路灯设施与主体工程同步设计、同步施工、同步投入使用；（三）道路、广场等区域的公共照明设施及功能保持完好，出现破损及时维护;（四）同一条道路的路灯设施应当统一、整齐、协调；（五）景观照明设施的设置与城市景观协调，开闭时间、开启率、完好率符合有关规定。
逐项履行和适用性核对
-/
def check_0b4d06f02c98_17 : Rule :=
  ⟨"城市照明管理，应当达到下列要求：", .joint, "设施设置符合有关规划和技术规范", "新建道路路灯设施与主体工程同步设计、同步施工、同步投入使用", ["道路、广场等区域的公共照明设施及功能保持完好，出现破损及时维护",
   "同一条道路的路灯设施应当统一、整齐、协调",
   "景观照明设施的设置与城市景观协调，开闭时间、开启率、完好率符合有关规定"]⟩
theorem rule_0b4d06f02c98_17 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0b4d06f02c98_17 s xs = hit check_0b4d06f02c98_17.mode ↔
      s = .yes ∧ xs.length = count check_0b4d06f02c98_17 ∧ witness check_0b4d06f02c98_17.mode ∈ xs :=
  hit_iff check_0b4d06f02c98_17 s xs
example : tests check_0b4d06f02c98_17 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第三十一条（节选）　道路交通秩序管理，应当达到下列要求：（一）车辆、行人遵守道路交通通行规定;（二）有效疏导道路交通拥堵，及时处理交通事故；（三）重点路段车辆出行诱导和行驶指引服务设施、措施完善。
逐项履行和适用性核对
-/
def check_0b4d06f02c98_31 : Rule :=
  ⟨"道路交通秩序管理，应当达到下列要求：", .joint, "车辆、行人遵守道路交通通行规定", "有效疏导道路交通拥堵，及时处理交通事故", ["重点路段车辆出行诱导和行驶指引服务设施、措施完善"]⟩
theorem rule_0b4d06f02c98_31 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_0b4d06f02c98_31 s xs = hit check_0b4d06f02c98_31.mode ↔
      s = .yes ∧ xs.length = count check_0b4d06f02c98_31 ∧ witness check_0b4d06f02c98_31.mode ∈ xs :=
  hit_iff check_0b4d06f02c98_31 s xs
example : tests check_0b4d06f02c98_31 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第十条（节选）　企业申请巡游出租汽车经营许可，应当向所在地交通运输主管部门提出申请，并符合下列条件：（一）依法注册的企业法人；（二）有符合规定的运营资金；（三）有符合要求的经营方案和固定停车场地、经营场所；（四）有与业务、安全服务等方面相适应的管理机构、管理人员；（五）有健全的经营管理制度、安全生产管理制度和服务质量保障制度、投诉处理制度；（六）法律、法规规定的其他条件。
逐项履行和适用性核对
-/
def check_b03e8c085231_10 : Rule :=
  ⟨"企业申请巡游出租汽车经营许可，应当向所在地交通运输主管部门提出申请，并符合下列条件：", .joint, "依法注册的企业法人", "有符合规定的运营资金", ["有符合要求的经营方案和固定停车场地、经营场所",
   "有与业务、安全服务等方面相适应的管理机构、管理人员",
   "有健全的经营管理制度、安全生产管理制度和服务质量保障制度、投诉处理制度",
   "法律、法规规定的其他条件"]⟩
theorem rule_b03e8c085231_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b03e8c085231_10 s xs = hit check_b03e8c085231_10.mode ↔
      s = .yes ∧ xs.length = count check_b03e8c085231_10 ∧ witness check_b03e8c085231_10.mode ∈ xs :=
  hit_iff check_b03e8c085231_10 s xs
example : tests check_b03e8c085231_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第三十一条（节选）　巡游出租汽车经营企业应当依法完善法人治理结构，建立产权明晰、权责明确的运营管理机制，承担安全运营、规范服务等主体责任，并遵守下列规定：（一）全额出资购买运营车辆，不得以预收承包费、高额保证金等方式变相转嫁投资风险；（二）制定交接班管理制度，合理安排驾驶员交接班时间；（三）保持计程计价设备完好，按照规定申请检定，不得擅自拆卸、改动计程计价设备；（四）督促驾驶员在批准的区域内运营，并执行价格主管部门制定的运价标准；（五）保证运营车辆安全技术性能良好、整洁卫生，不得在车辆上安装语音开放式通讯设备，不得违反规定投放或者张贴广告；（六）不得将运营车辆交给未进行从业资格注册或者无服务监督卡的人员运营；（七）建立并落实投诉举报、服务质量保障和安全生产管理制度；（八）法律、法规规定的其他要求。
逐项履行和适用性核对
-/
def check_b03e8c085231_31 : Rule :=
  ⟨"巡游出租汽车经营企业应当依法完善法人治理结构，建立产权明晰、权责明确的运营管理机制，承担安全运营、规范服务等主体责任，并遵守下列规定：", .joint, "全额出资购买运营车辆，不得以预收承包费、高额保证金等方式变相转嫁投资风险", "制定交接班管理制度，合理安排驾驶员交接班时间", ["保持计程计价设备完好，按照规定申请检定，不得擅自拆卸、改动计程计价设备",
   "督促驾驶员在批准的区域内运营，并执行价格主管部门制定的运价标准",
   "保证运营车辆安全技术性能良好、整洁卫生，不得在车辆上安装语音开放式通讯设备，不得违反规定投放或者张贴广告",
   "不得将运营车辆交给未进行从业资格注册或者无服务监督卡的人员运营",
   "建立并落实投诉举报、服务质量保障和安全生产管理制度",
   "法律、法规规定的其他要求"]⟩
theorem rule_b03e8c085231_31 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b03e8c085231_31 s xs = hit check_b03e8c085231_31.mode ↔
      s = .yes ∧ xs.length = count check_b03e8c085231_31 ∧ witness check_b03e8c085231_31.mode ∈ xs :=
  hit_iff check_b03e8c085231_31 s xs
example : tests check_b03e8c085231_31 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第三十条（节选）　城市地下管线设施产权单位或者管理单位应当加强对城市地下管线井具设施的管理和维修养护，并遵守下列规定：（一）井具设施应当符合城市道路技术规范，检查井、阀门井等井具的箱盖和内壁应当标有表明其使用性质的明显标识和产权人名称；（二）对井具设施应当建立日常巡查和维修养护责任制度，发现井具设施缺失、损毁的，立即组织补装、更换；（三）设立二十四小时值班电话，接到维修投诉电话后，立即组织补装、更换；（四）对立即补装、更换井具设施有困难的，应当设置警示标志，并在六小时内修复；（五）对于废弃的检查井、阀门井，应当填埋；（六）建立井具设施管理档案，并将井具设施设置地点、数量、规格、性能以及新建、改建、废弃井具设施等资料，报市政设施主管部门备案；（七）井盖与其基座的连接应当紧密、稳固，具有防盗功能，已建成的井盖设施未具备防盗功能的，应当更换；（八）井盖应当与路面平齐，不得凸起或沉陷，无松动、无破损；（九）井深超过一点五米，应当同步建设防坠落保护装置和防盗保护装置。
逐项履行和适用性核对
-/
def check_232aed0c9b24_30 : Rule :=
  ⟨"城市地下管线设施产权单位或者管理单位应当加强对城市地下管线井具设施的管理和维修养护，并遵守下列规定：", .joint, "井具设施应当符合城市道路技术规范，检查井、阀门井等井具的箱盖和内壁应当标有表明其使用性质的明显标识和产权人名称", "对井具设施应当建立日常巡查和维修养护责任制度，发现井具设施缺失、损毁的，立即组织补装、更换", ["设立二十四小时值班电话，接到维修投诉电话后，立即组织补装、更换",
   "对立即补装、更换井具设施有困难的，应当设置警示标志，并在六小时内修复",
   "对于废弃的检查井、阀门井，应当填埋",
   "建立井具设施管理档案，并将井具设施设置地点、数量、规格、性能以及新建、改建、废弃井具设施等资料，报市政设施主管部门备案",
   "井盖与其基座的连接应当紧密、稳固，具有防盗功能，已建成的井盖设施未具备防盗功能的，应当更换",
   "井盖应当与路面平齐，不得凸起或沉陷，无松动、无破损",
   "井深超过一点五米，应当同步建设防坠落保护装置和防盗保护装置"]⟩
theorem rule_232aed0c9b24_30 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_232aed0c9b24_30 s xs = hit check_232aed0c9b24_30.mode ↔
      s = .yes ∧ xs.length = count check_232aed0c9b24_30 ∧ witness check_232aed0c9b24_30.mode ∈ xs :=
  hit_iff check_232aed0c9b24_30 s xs
example : tests check_232aed0c9b24_30 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第二十三条（节选）　有下列情形之一的房屋，由登记机构直接登记：（一）房地产行政主管部门直管的；（二）依法没收归国家所有的；（三）人民法院裁判归国家所有的；（四）房屋权利人申请放弃房屋所有权的；（五）法律、法规规定的其他情形。
择一事由和适用性核对
-/
def check_d00e61dcbfa1_23 : Rule :=
  ⟨"有下列情形之一的房屋，由登记机构直接登记：", .trigger, "房地产行政主管部门直管的", "依法没收归国家所有的", ["人民法院裁判归国家所有的",
   "房屋权利人申请放弃房屋所有权的",
   "法律、法规规定的其他情形"]⟩
theorem rule_d00e61dcbfa1_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d00e61dcbfa1_23 s xs = hit check_d00e61dcbfa1_23.mode ↔
      s = .yes ∧ xs.length = count check_d00e61dcbfa1_23 ∧ witness check_d00e61dcbfa1_23.mode ∈ xs :=
  hit_iff check_d00e61dcbfa1_23 s xs
example : tests check_d00e61dcbfa1_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《长春市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26
原文节选
第十五条（节选）　属于下列情形之一的，可以在施工现场搅拌混凝土或者砂浆：（一）混凝土或者砂浆累计使用总量一百五十立方米以下的；（二）因建设工程特殊需要，本市预拌混凝土、预拌砂浆生产企业无法生产的；（三）因道路交通条件制约，预拌混凝土、预拌砂浆专用运输车辆无法到达施工现场的；（四）施工现场三十公里以内没有预拌混凝土、预拌砂浆供应的；（五）因抢险、抢修等其他特殊原因确需在施工现场搅拌的。
择一事由和适用性核对
-/
def check_5123af847c24_15 : Rule :=
  ⟨"属于下列情形之一的，可以在施工现场搅拌混凝土或者砂浆：", .trigger, "混凝土或者砂浆累计使用总量一百五十立方米以下的", "因建设工程特殊需要，本市预拌混凝土、预拌砂浆生产企业无法生产的", ["因道路交通条件制约，预拌混凝土、预拌砂浆专用运输车辆无法到达施工现场的",
   "施工现场三十公里以内没有预拌混凝土、预拌砂浆供应的",
   "因抢险、抢修等其他特殊原因确需在施工现场搅拌的"]⟩
theorem rule_5123af847c24_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_5123af847c24_15 s xs = hit check_5123af847c24_15.mode ↔
      s = .yes ∧ xs.length = count check_5123af847c24_15 ∧ witness check_5123af847c24_15.mode ∈ xs :=
  hit_iff check_5123af847c24_15 s xs
example : tests check_5123af847c24_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文节选
第四十八条（节选）　旅游经营者从事旅游经营活动，应当遵守下列规定:（一）按照核定的经营范围开展活动；（二）公开告知服务项目和收费标准，合理收费；（三）提供真实的旅游服务信息，不得进行虚假宣传，欺骗和误导消费者；（四）严格按照约定的服务项目和服务标准提供旅游服务，不得擅自改变服务项目，降低服务标准；（五）尊重旅游者自主选择商品和服务的权利，不得强制、纠缠、诱骗或者胁迫旅游者购买旅游商品和接受旅游服务；（六）不得擅自在景区内经营，妨碍旅游者观光、游览；（七）尊重旅游者的民族风俗习惯和宗教信仰；（八）自觉维护国家安全和民族利益，不得有损害国家利益和民族尊严的言行。
逐项履行和适用性核对
-/
def check_a355a167776d_48 : Rule :=
  ⟨"旅游经营者从事旅游经营活动，应当遵守下列规定:", .joint, "按照核定的经营范围开展活动", "公开告知服务项目和收费标准，合理收费", ["提供真实的旅游服务信息，不得进行虚假宣传，欺骗和误导消费者",
   "严格按照约定的服务项目和服务标准提供旅游服务，不得擅自改变服务项目，降低服务标准",
   "尊重旅游者自主选择商品和服务的权利，不得强制、纠缠、诱骗或者胁迫旅游者购买旅游商品和接受旅游服务",
   "不得擅自在景区内经营，妨碍旅游者观光、游览",
   "尊重旅游者的民族风俗习惯和宗教信仰",
   "自觉维护国家安全和民族利益，不得有损害国家利益和民族尊严的言行"]⟩
theorem rule_a355a167776d_48 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a355a167776d_48 s xs = hit check_a355a167776d_48.mode ↔
      s = .yes ∧ xs.length = count check_a355a167776d_48 ∧ witness check_a355a167776d_48.mode ∈ xs :=
  hit_iff check_a355a167776d_48 s xs
example : tests check_a355a167776d_48 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《长春市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816ec2c578b
原文节选
第七条（节选）　市财政部门应当在市人民代表大会举行会议的30日前，将市本级预算初步方案提交市人大财经委员会进行初步审查，同时提供下列材料：（一）预算编制的依据及说明；（二）上一预算年度市总预算和市本级预算执行情况；（三）一般收支预算总表及说明。
逐项履行和适用性核对
-/
def check_977e3322a93b_7 : Rule :=
  ⟨"市财政部门应当在市人民代表大会举行会议的30日前，将市本级预算初步方案提交市人大财经委员会进行初步审查，同时提供下列材料：", .joint, "预算编制的依据及说明", "上一预算年度市总预算和市本级预算执行情况", ["一般收支预算总表及说明"]⟩
theorem rule_977e3322a93b_7 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_977e3322a93b_7 s xs = hit check_977e3322a93b_7.mode ↔
      s = .yes ∧ xs.length = count check_977e3322a93b_7 ∧ witness check_977e3322a93b_7.mode ∈ xs :=
  hit_iff check_977e3322a93b_7 s xs
example : tests check_977e3322a93b_7 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement
