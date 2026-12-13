import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《宁波东钱湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280900154ae6
原文节选
第十三条（节选）　度假区实行以第三产业为主的产业发展导向，重点发展旅游服务业，鼓励投资经营下列项目：（一）观光游览项目；（二）文化、娱乐、体育及健身设施项目；（三）与旅游相关的住宿、餐饮及购物设施项目；（四）其他配套的第三产业项目。
按项核对政策支持
-/
def check_12f93dcd5b03_13 : Rule :=
  ⟨"度假区实行以第三产业为主的产业发展导向，重点发展旅游服务业，鼓励投资经营下列项目：", .support, ["观光游览项目", "文化、娱乐、体育及健身设施项目", "与旅游相关的住宿、餐饮及购物设施项目", "其他配套的第三产业项目"]⟩
theorem rule_12f93dcd5b03_13 (i : Nat) (e : Evidence) :
    review check_12f93dcd5b03_13 i e = positive check_12f93dcd5b03_13.mode ↔
    e.scope check_12f93dcd5b03_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_12f93dcd5b03_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_12f93dcd5b03_13 i e
example : tests check_12f93dcd5b03_13 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁波大榭开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e
原文节选
第十条（节选）　开发区鼓励国内外企业、其他经济组织或个人在开发区内投资建设或兴办以下项目或企业：（一）港口、码头、仓储、桥梁、道路、供水、排水、供电、供气、通讯等基础设施；（二）产品出口企业、技术先进企业、科研机构和符合国家产业政策的海洋经济、能源开发等其他工业交通企业；（三）金融、商贸、物流、信息咨询、房地产、旅游、宾馆、娱乐服务等产业。
按项核对政策支持
-/
def check_aaf19dfc6b17_10 : Rule :=
  ⟨"开发区鼓励国内外企业、其他经济组织或个人在开发区内投资建设或兴办以下项目或企业：", .support, ["港口、码头、仓储、桥梁、道路、供水、排水、供电、供气、通讯等基础设施", "产品出口企业、技术先进企业、科研机构和符合国家产业政策的海洋经济、能源开发等其他工业交通企业", "金融、商贸、物流、信息咨询、房地产、旅游、宾馆、娱乐服务等产业"]⟩
theorem rule_aaf19dfc6b17_10 (i : Nat) (e : Evidence) :
    review check_aaf19dfc6b17_10 i e = positive check_aaf19dfc6b17_10.mode ↔
    e.scope check_aaf19dfc6b17_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aaf19dfc6b17_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_aaf19dfc6b17_10 i e
example : tests check_aaf19dfc6b17_10 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第二十五条（节选）　双方协商确定工资有关事项应当综合考虑下列因素：（一）当地人民政府发布的工资指导线；（二）本地区城镇居民消费价格指数；（三）企业劳动生产率和经济效益；（四）同地区、同行业职工平均工资水平；（五）一线职工工资增长幅度和企业职工工资增长幅度的关系。
按项核对办理要求
-/
def check_724d51797d69_25 : Rule :=
  ⟨"双方协商确定工资有关事项应当综合考虑下列因素：", .duty, ["当地人民政府发布的工资指导线", "本地区城镇居民消费价格指数", "企业劳动生产率和经济效益", "同地区、同行业职工平均工资水平", "一线职工工资增长幅度和企业职工工资增长幅度的关系"]⟩
theorem rule_724d51797d69_25 (i : Nat) (e : Evidence) :
    review check_724d51797d69_25 i e = positive check_724d51797d69_25.mode ↔
    e.scope check_724d51797d69_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_724d51797d69_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_724d51797d69_25 i e
example : tests check_724d51797d69_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第三十七条（节选）　新一届业主委员会选举产生后，除本条例第三十六条第三款规定移交的情形外，原业主委员会应当与新一届业主委员会进行换届交接，制作交接清单，当面核实交接下列资料、设备：（一）业主名册以及联系方式；（二）业主大会、业主委员会印章；（三）业主大会、业主委员会会议记录和决定；（四）保管的会计凭证和账簿、财务报表等；（五）物业服务合同和物业共用部位、共用设施设备经营合同；（六）历年物业共用部位、共用设施设备经营收益收支公告档案资料；（七）利用业主委员会工作经费购买的办公设备、办公用品；（八）使用和保管的其他档案材料。
按项核对办理要求
-/
def check_b4d71d310d83_37 : Rule :=
  ⟨"新一届业主委员会选举产生后，除本条例第三十六条第三款规定移交的情形外，原业主委员会应当与新一届业主委员会进行换届交接，制作交接清单，当面核实交接下列资料、设备：", .duty, ["业主名册以及联系方式", "业主大会、业主委员会印章", "业主大会、业主委员会会议记录和决定", "保管的会计凭证和账簿、财务报表等", "物业服务合同和物业共用部位、共用设施设备经营合同", "历年物业共用部位、共用设施设备经营收益收支公告档案资料", "利用业主委员会工作经费购买的办公设备、办公用品", "使用和保管的其他档案材料"]⟩
theorem rule_b4d71d310d83_37 (i : Nat) (e : Evidence) :
    review check_b4d71d310d83_37 i e = positive check_b4d71d310d83_37.mode ↔
    e.scope check_b4d71d310d83_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b4d71d310d83_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b4d71d310d83_37 i e
example : tests check_b4d71d310d83_37 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第十七条（节选）　全民健身设施管理维护责任单位按照下列规定确定：（一）政府投资建设的公共体育设施，由体育主管部门、其他有关部门或者由其确定的单位负责；（二）社会力量举办的经营性体育设施和公共体育设施，由产权人或者由其确定的单位负责；（三）利用体育彩票公益金等资助建设的全民健身设施，由受资助单位负责；（四）住宅区配套建设的体育健身设施，按照土地使用权出让合同等约定或者物业管理法律、法规确定；（五）学校内的体育设施，由学校或者由其确定的单位负责；（六）国家机关、社会团体、企事业单位内部的体育设施，由产权人或者由受其委托的管理人负责。
按项核对办理规定
-/
def check_9278970dc434_17 : Rule :=
  ⟨"全民健身设施管理维护责任单位按照下列规定确定：", .standard, ["政府投资建设的公共体育设施，由体育主管部门、其他有关部门或者由其确定的单位负责", "社会力量举办的经营性体育设施和公共体育设施，由产权人或者由其确定的单位负责", "利用体育彩票公益金等资助建设的全民健身设施，由受资助单位负责", "住宅区配套建设的体育健身设施，按照土地使用权出让合同等约定或者物业管理法律、法规确定", "学校内的体育设施，由学校或者由其确定的单位负责", "国家机关、社会团体、企事业单位内部的体育设施，由产权人或者由受其委托的管理人负责"]⟩
theorem rule_9278970dc434_17 (i : Nat) (e : Evidence) :
    review check_9278970dc434_17 i e = positive check_9278970dc434_17.mode ↔
    e.scope check_9278970dc434_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9278970dc434_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9278970dc434_17 i e
example : tests check_9278970dc434_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第三十七条（节选）　市和区县（市）有关主管部门应当建立有公众参与的全民健身工作监督评估制度，按照下列规定开展监督评估：（一）市和区县（市）体育主管部门应当会同有关部门对上一年度本行政区域内全民健身工作计划落实情况和公共体育设施资金使用绩效进行评估，评估结果应当向本级人民政府报告，并向社会公布；（二）市和区县（市）体育主管部门应当每年对公共体育设施免费开放、开放时间、举办体育活动的数量、服务的人次、开放服务对象满意度等情况进行评估，根据评估结果确定预算资金安排和经费补助；（三）市和区县（市）教育主管部门应当会同同级体育主管部门每年组织对公办学校体育设施面向社会开放的时间、服务人次、开放对象满意度等情况进行评估，根据评估结果确定经费补助；（四）市和区县（市）体育主管部门应当对经营性体育设施的经营者履行政府购买服务协议的情况进行评估，根据评估结果确定是否继续向其购买服务。
按项核对办理要求
-/
def check_9278970dc434_37 : Rule :=
  ⟨"市和区县（市）有关主管部门应当建立有公众参与的全民健身工作监督评估制度，按照下列规定开展监督评估：", .duty, ["市和区县（市）体育主管部门应当会同有关部门对上一年度本行政区域内全民健身工作计划落实情况和公共体育设施资金使用绩效进行评估，评估结果应当向本级人民政府报告，并向社会公布", "市和区县（市）体育主管部门应当每年对公共体育设施免费开放、开放时间、举办体育活动的数量、服务的人次、开放服务对象满意度等情况进行评估，根据评估结果确定预算资金安排和经费补助", "市和区县（市）教育主管部门应当会同同级体育主管部门每年组织对公办学校体育设施面向社会开放的时间、服务人次、开放对象满意度等情况进行评估，根据评估结果确定经费补助", "市和区县（市）体育主管部门应当对经营性体育设施的经营者履行政府购买服务协议的情况进行评估，根据评估结果确定是否继续向其购买服务"]⟩
theorem rule_9278970dc434_37 (i : Nat) (e : Evidence) :
    review check_9278970dc434_37 i e = positive check_9278970dc434_37.mode ↔
    e.scope check_9278970dc434_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9278970dc434_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9278970dc434_37 i e
example : tests check_9278970dc434_37 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第十八条（节选）　经营者应当遵守下列规定:（一）遵守公共汽车客运管理的法律、法规、规章，执行行业标准、规范、规程；（二）组织从业人员职业素质培训，健全服务质量管理制度；（三）加强公共安全教育和行车安全管理，保证运营安全；（四）按规定对营运设施进行保养和维修，保证其处于良好的运营服务状态；（五）接受乘客监督，受理乘客投诉；（六）执行政府制定的客运价格。
按项核对办理要求
-/
def check_0c395085d9ab_18 : Rule :=
  ⟨"经营者应当遵守下列规定:", .duty, ["遵守公共汽车客运管理的法律、法规、规章，执行行业标准、规范、规程", "组织从业人员职业素质培训，健全服务质量管理制度", "加强公共安全教育和行车安全管理，保证运营安全", "按规定对营运设施进行保养和维修，保证其处于良好的运营服务状态", "接受乘客监督，受理乘客投诉", "执行政府制定的客运价格"]⟩
theorem rule_0c395085d9ab_18 (i : Nat) (e : Evidence) :
    review check_0c395085d9ab_18 i e = positive check_0c395085d9ab_18.mode ↔
    e.scope check_0c395085d9ab_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0c395085d9ab_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0c395085d9ab_18 i e
example : tests check_0c395085d9ab_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁波市农村绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cb15e2b16
原文节选
第二十四条（节选）　从事下列行为，必须经县级以上林业行政主管部门批准：（一）生态公益林树种更替和林木更新；（二）具有特殊价值的野生植物资源的采伐、采集、经营；（三）非苗圃地的大树移植；（四）因勘察设计、架设线路、铺设管道、修渠筑路、建造房屋等工程建设，或者为了排除对已设置的线路、管道、渠道的妨害，需要修剪、移植、砍伐林木的。
按项核对办理要求
-/
def check_c6b6ef9adba5_24 : Rule :=
  ⟨"从事下列行为，必须经县级以上林业行政主管部门批准：", .duty, ["生态公益林树种更替和林木更新", "具有特殊价值的野生植物资源的采伐、采集、经营", "非苗圃地的大树移植", "因勘察设计、架设线路、铺设管道、修渠筑路、建造房屋等工程建设，或者为了排除对已设置的线路、管道、渠道的妨害，需要修剪、移植、砍伐林木的"]⟩
theorem rule_c6b6ef9adba5_24 (i : Nat) (e : Evidence) :
    review check_c6b6ef9adba5_24 i e = positive check_c6b6ef9adba5_24.mode ↔
    e.scope check_c6b6ef9adba5_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c6b6ef9adba5_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c6b6ef9adba5_24 i e
example : tests check_c6b6ef9adba5_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第四十二条（节选）　法制委员会、有关的专门委员会和常务委员会工作机构开展立法调研，应当通过下列方式发挥市人民代表大会代表的作用:（一）就地方性法规草案或者草案修改稿征求代表的意见;（二）按照代表分专业有重点参与立法工作的要求,邀请代表全程参与立法调研,听取代表意见;（三）必要时,组织代表赴代表联络站听取人民群众的意见；（四）其他方式。
按项核对办理要求
-/
def check_ff1c158752a9_42 : Rule :=
  ⟨"法制委员会、有关的专门委员会和常务委员会工作机构开展立法调研，应当通过下列方式发挥市人民代表大会代表的作用:", .duty, ["就地方性法规草案或者草案修改稿征求代表的意见", "按照代表分专业有重点参与立法工作的要求,邀请代表全程参与立法调研,听取代表意见", "必要时,组织代表赴代表联络站听取人民群众的意见", "其他方式"]⟩
theorem rule_ff1c158752a9_42 (i : Nat) (e : Evidence) :
    review check_ff1c158752a9_42 i e = positive check_ff1c158752a9_42.mode ↔
    e.scope check_ff1c158752a9_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ff1c158752a9_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ff1c158752a9_42 i e
example : tests check_ff1c158752a9_42 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第二十九条（节选）　历史文化街区核心保护范围内进行建设活动应当符合保护规划和下列规定：（一）对现有道路、街巷进行改建时，应当保持或者恢复传统格局和空间环境，不得新建客运货运枢纽、公交停车场、维修保养厂、加油站等设施；（二）修缮、改建建（构）筑物，不得影响街区格局和风貌。
按项核对办理要求
-/
def check_584f3ba643b1_29 : Rule :=
  ⟨"历史文化街区核心保护范围内进行建设活动应当符合保护规划和下列规定：", .duty, ["对现有道路、街巷进行改建时，应当保持或者恢复传统格局和空间环境，不得新建客运货运枢纽、公交停车场、维修保养厂、加油站等设施", "修缮、改建建（构）筑物，不得影响街区格局和风貌"]⟩
theorem rule_584f3ba643b1_29 (i : Nat) (e : Evidence) :
    review check_584f3ba643b1_29 i e = positive check_584f3ba643b1_29.mode ↔
    e.scope check_584f3ba643b1_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_584f3ba643b1_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_584f3ba643b1_29 i e
example : tests check_584f3ba643b1_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第四十三条（节选）　在城镇开发边界内进行建筑物、构筑物、道路、管线和其他工程建设的，应当按照下列程序申请办理建设工程规划许可证：（一）建设单位或者个人持建设工程设计方案向自然资源和规划主管部门申请建设工程设计方案审查；（二）自然资源和规划主管部门对建设工程设计方案中涉及国土空间规划的内容依据规划条件以及相关法律、法规、规章的规定进行审查；（三）建设工程设计方案审查通过的，自然资源和规划主管部门依法核发建设工程规划许可证，并将审定的建设工程规划设计方案总平面图予以公布。
按项核对办理要求
-/
def check_b3a1bd18e58b_43 : Rule :=
  ⟨"在城镇开发边界内进行建筑物、构筑物、道路、管线和其他工程建设的，应当按照下列程序申请办理建设工程规划许可证：", .duty, ["建设单位或者个人持建设工程设计方案向自然资源和规划主管部门申请建设工程设计方案审查", "自然资源和规划主管部门对建设工程设计方案中涉及国土空间规划的内容依据规划条件以及相关法律、法规、规章的规定进行审查", "建设工程设计方案审查通过的，自然资源和规划主管部门依法核发建设工程规划许可证，并将审定的建设工程规划设计方案总平面图予以公布"]⟩
theorem rule_b3a1bd18e58b_43 (i : Nat) (e : Evidence) :
    review check_b3a1bd18e58b_43 i e = positive check_b3a1bd18e58b_43.mode ↔
    e.scope check_b3a1bd18e58b_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b3a1bd18e58b_43 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b3a1bd18e58b_43 i e
example : tests check_b3a1bd18e58b_43 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第四十五条（节选）　建筑项目建设工程规划许可包括下列内容：（一）建设位置、建设规模；（二）建筑位置和布局（建筑定位、建筑间距、建筑退让）、适合建设与禁止建设的建筑用途、容积率、绿地率、建筑密度、建筑高度、建筑面积、建设用地出入口、配套基础设施和公共服务设施；（三）绿地、停车场（库）的规模，用地范围内的主要道路和主要管线接口、室外地坪标高；（四）市政基础设施项目的总体布局、规模和道路、管线控制标高等；（五）规划条件规定的其他强制性内容。
按项核对列明范围
-/
def check_b3a1bd18e58b_45 : Rule :=
  ⟨"建筑项目建设工程规划许可包括下列内容：", .includeItem, ["建设位置、建设规模", "建筑位置和布局（建筑定位、建筑间距、建筑退让）、适合建设与禁止建设的建筑用途、容积率、绿地率、建筑密度、建筑高度、建筑面积、建设用地出入口、配套基础设施和公共服务设施", "绿地、停车场（库）的规模，用地范围内的主要道路和主要管线接口、室外地坪标高", "市政基础设施项目的总体布局、规模和道路、管线控制标高等", "规划条件规定的其他强制性内容"]⟩
theorem rule_b3a1bd18e58b_45 (i : Nat) (e : Evidence) :
    review check_b3a1bd18e58b_45 i e = positive check_b3a1bd18e58b_45.mode ↔
    e.scope check_b3a1bd18e58b_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b3a1bd18e58b_45 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b3a1bd18e58b_45 i e
example : tests check_b3a1bd18e58b_45 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文节选
第十九条（节选）　下列范围内涉及的地名应当使用标准地名：（一）地名标志，交通设施标识牌、指示牌、公共交通站点牌等交通标志，广告牌匾；（二）辞书、电话号码簿、交通时刻表、邮政编码簿等工具类以及教材教辅等学习类公开出版物；（三）法律文书、身份证明、商品房预售许可证明、不动产权属证书等各类公文、证件；（四）通过报刊、广播、电视等新闻媒体和政府网站等公共平台发布的信息；（五）向社会公开的地图；（六）法律、行政法规规定应当使用标准地名的其他情形。
按项核对办理要求
-/
def check_f0863ea7d5ca_19 : Rule :=
  ⟨"下列范围内涉及的地名应当使用标准地名：", .duty, ["地名标志，交通设施标识牌、指示牌、公共交通站点牌等交通标志，广告牌匾", "辞书、电话号码簿、交通时刻表、邮政编码簿等工具类以及教材教辅等学习类公开出版物", "法律文书、身份证明、商品房预售许可证明、不动产权属证书等各类公文、证件", "通过报刊、广播、电视等新闻媒体和政府网站等公共平台发布的信息", "向社会公开的地图", "法律、行政法规规定应当使用标准地名的其他情形"]⟩
theorem rule_f0863ea7d5ca_19 (i : Nat) (e : Evidence) :
    review check_f0863ea7d5ca_19 i e = positive check_f0863ea7d5ca_19.mode ↔
    e.scope check_f0863ea7d5ca_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f0863ea7d5ca_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f0863ea7d5ca_19 i e
example : tests check_f0863ea7d5ca_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文节选
第二十条（节选）　下列地理实体应当设置地名标志：（一）重要自然地理实体；（二）行政区域界位；（三）村（居）民委员会所在地；（四）街路巷；（五）具有重要地理方位意义的设施；（六）城市公园、自然保护地等。
按项核对办理要求
-/
def check_f0863ea7d5ca_20 : Rule :=
  ⟨"下列地理实体应当设置地名标志：", .duty, ["重要自然地理实体", "行政区域界位", "村（居）民委员会所在地", "街路巷", "具有重要地理方位意义的设施", "城市公园、自然保护地等"]⟩
theorem rule_f0863ea7d5ca_20 (i : Nat) (e : Evidence) :
    review check_f0863ea7d5ca_20 i e = positive check_f0863ea7d5ca_20.mode ↔
    e.scope check_f0863ea7d5ca_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f0863ea7d5ca_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f0863ea7d5ca_20 i e
example : tests check_f0863ea7d5ca_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文节选
第十三条（节选）　网格服务管理人员按照下列规定履行职责：（一）网格长负责统筹协调所属网格的网格化服务管理工作；（二）专职网格员负责所属网格的具体服务管理工作，开展日常巡查走访，发现、报送、办理或者协助办理纳入清单的事项；（三）兼职网格员协助网格长、专职网格员开展工作，兼任微网格长的，负责统筹协调所属微网格的网格化服务管理工作；（四）网格指导员负责指导、督促、协调、参与所属网格的网格化服务管理工作。
按项核对办理规定
-/
def check_17b46ae77474_13 : Rule :=
  ⟨"网格服务管理人员按照下列规定履行职责：", .standard, ["网格长负责统筹协调所属网格的网格化服务管理工作", "专职网格员负责所属网格的具体服务管理工作，开展日常巡查走访，发现、报送、办理或者协助办理纳入清单的事项", "兼职网格员协助网格长、专职网格员开展工作，兼任微网格长的，负责统筹协调所属微网格的网格化服务管理工作", "网格指导员负责指导、督促、协调、参与所属网格的网格化服务管理工作"]⟩
theorem rule_17b46ae77474_13 (i : Nat) (e : Evidence) :
    review check_17b46ae77474_13 i e = positive check_17b46ae77474_13.mode ↔
    e.scope check_17b46ae77474_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_17b46ae77474_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_17b46ae77474_13 i e
example : tests check_17b46ae77474_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁波市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc42c47b70ec
原文节选
第九条（节选）　村民委员会、居民委员会做好下列工作：（一）登记老年人基本信息，调查老年人服务需求；（二）提供居家养老服务资源信息，收集处理居民、村民对居家养老服务的意见、建议；（三）建立高龄独居老年人巡访制度，做好巡访记录；（四）协助建立基层老年人协会、老年志愿者服务队伍，开展适合老年人的互助养老、文化娱乐、体育健身等活动；（五）教育和推动居民、村民依法履行家庭赡养和扶养义务。
按项核对列明工作
-/
def check_ee6df81f37b6_9 : Rule :=
  ⟨"村民委员会、居民委员会做好下列工作：", .task, ["登记老年人基本信息，调查老年人服务需求", "提供居家养老服务资源信息，收集处理居民、村民对居家养老服务的意见、建议", "建立高龄独居老年人巡访制度，做好巡访记录", "协助建立基层老年人协会、老年志愿者服务队伍，开展适合老年人的互助养老、文化娱乐、体育健身等活动", "教育和推动居民、村民依法履行家庭赡养和扶养义务"]⟩
theorem rule_ee6df81f37b6_9 (i : Nat) (e : Evidence) :
    review check_ee6df81f37b6_9 i e = positive check_ee6df81f37b6_9.mode ↔
    e.scope check_ee6df81f37b6_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ee6df81f37b6_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ee6df81f37b6_9 i e
example : tests check_ee6df81f37b6_9 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文节选
第三十条（节选）　施工单位、资源化利用企业应当依照下列规定，优先安排建筑垃圾分类利用：（一）工程渣土，用于工程自身或者运输至其他工程用于基坑回填、低洼填平、堆山造景、绿地覆土、土地复耕等需要；（二）工程泥浆，用于建筑垃圾资源化利用企业回收生产利用，或者按照规范技术固化处理后用于基坑回填等需要；（三）工程弃料、拆除弃料、装修垃圾，用于建筑垃圾资源化利用企业回收生产利用等需要。
按项核对办理要求
-/
def check_4308aac2db1e_30 : Rule :=
  ⟨"施工单位、资源化利用企业应当依照下列规定，优先安排建筑垃圾分类利用：", .duty, ["工程渣土，用于工程自身或者运输至其他工程用于基坑回填、低洼填平、堆山造景、绿地覆土、土地复耕等需要", "工程泥浆，用于建筑垃圾资源化利用企业回收生产利用，或者按照规范技术固化处理后用于基坑回填等需要", "工程弃料、拆除弃料、装修垃圾，用于建筑垃圾资源化利用企业回收生产利用等需要"]⟩
theorem rule_4308aac2db1e_30 (i : Nat) (e : Evidence) :
    review check_4308aac2db1e_30 i e = positive check_4308aac2db1e_30.mode ↔
    e.scope check_4308aac2db1e_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4308aac2db1e_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4308aac2db1e_30 i e
example : tests check_4308aac2db1e_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁波市文物保护点保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808f6814ade
原文节选
第八条（节选）　在文物保护点保护工作中有下列事迹并作出显著成绩的单位和个人，当地人民政府及其文物行政部门应当给予表彰、奖励：（一）按照保护管理责任书的要求，认真履行保护管理责任的；（二）自筹资金修缮文物保护点的；（三）提供捐赠或者以其他方式提供资金和帮助的；（四）及时劝阻、制止违法行为，使文物保护点免遭破坏和毁损的；（五）其他在文物保护点保护工作中做出显著成绩的。
按项核对办理要求
-/
def check_d78dbc6c625a_8 : Rule :=
  ⟨"在文物保护点保护工作中有下列事迹并作出显著成绩的单位和个人，当地人民政府及其文物行政部门应当给予表彰、奖励：", .duty, ["按照保护管理责任书的要求，认真履行保护管理责任的", "自筹资金修缮文物保护点的", "提供捐赠或者以其他方式提供资金和帮助的", "及时劝阻、制止违法行为，使文物保护点免遭破坏和毁损的", "其他在文物保护点保护工作中做出显著成绩的"]⟩
theorem rule_d78dbc6c625a_8 (i : Nat) (e : Evidence) :
    review check_d78dbc6c625a_8 i e = positive check_d78dbc6c625a_8.mode ↔
    e.scope check_d78dbc6c625a_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d78dbc6c625a_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d78dbc6c625a_8 i e
example : tests check_d78dbc6c625a_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁波市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b7d2529f9
原文节选
第十条（节选）　文物保护单位的保护范围，应当根据文物保护单位的类别、规模、内容以及周围环境的历史和现实情况，按照以下要素合理划定：（一）反映文物保护单位历史、艺术、科学价值的建筑物、构筑物、建筑构件、墓葬、石窟、石刻、壁画、遗址等；（二）附着于文物保护单位的，并确有保护意义的雕塑、装饰、题记、标语、设施等；（三）文物保护单位周围的真实历史风貌和环境。
按项核对办理要求
-/
def check_0620c51a80d2_10 : Rule :=
  ⟨"文物保护单位的保护范围，应当根据文物保护单位的类别、规模、内容以及周围环境的历史和现实情况，按照以下要素合理划定：", .duty, ["反映文物保护单位历史、艺术、科学价值的建筑物、构筑物、建筑构件、墓葬、石窟、石刻、壁画、遗址等", "附着于文物保护单位的，并确有保护意义的雕塑、装饰、题记、标语、设施等", "文物保护单位周围的真实历史风貌和环境"]⟩
theorem rule_0620c51a80d2_10 (i : Nat) (e : Evidence) :
    review check_0620c51a80d2_10 i e = positive check_0620c51a80d2_10.mode ↔
    e.scope check_0620c51a80d2_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0620c51a80d2_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0620c51a80d2_10 i e
example : tests check_0620c51a80d2_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第五十三条（节选）　本条例第三十一条第一款所指的禁渔期按下列规定实施：（一）每年3月15日至翌年1月15日为鳗苗禁渔期；（二）每年3月1日至12月31日为虾子网作业禁渔期；（三）每年6月15日至11月15日为串网作业禁渔期；（四）每年6月1日至翌年3月31日为菲律宾蛤子成体和苗种禁渔期；（五）每年6月1日至8月31日为鲎禁渔期。
按项核对办理规定
-/
def check_28c97f0a803d_53 : Rule :=
  ⟨"本条例第三十一条第一款所指的禁渔期按下列规定实施：", .standard, ["每年3月15日至翌年1月15日为鳗苗禁渔期", "每年3月1日至12月31日为虾子网作业禁渔期", "每年6月15日至11月15日为串网作业禁渔期", "每年6月1日至翌年3月31日为菲律宾蛤子成体和苗种禁渔期", "每年6月1日至8月31日为鲎禁渔期"]⟩
theorem rule_28c97f0a803d_53 (i : Nat) (e : Evidence) :
    review check_28c97f0a803d_53 i e = positive check_28c97f0a803d_53.mode ↔
    e.scope check_28c97f0a803d_53.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_28c97f0a803d_53 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_28c97f0a803d_53 i e
example : tests check_28c97f0a803d_53 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文节选
第十一条（节选）　任何单位和个人不得对上道路行驶的非机动车实施下列行为：（一）对有动力装置的非机动车进行拼装；（二）改装电机或者发动机、限速装置、控制器、避震器，增加电池组或者改变电池容量、电压，拆除或者改动脚踏装置等影响车辆安全性能的部件；（三）安装座椅（除儿童安全座椅外）或者擅自搭建车篷、安装支架等影响安全行驶的装置；（四）其他改变非机动车定型技术参数、结构和性能，影响非机动车通行安全的行为。
按项核对明列禁止
-/
def check_019cb12078a6_11 : Rule :=
  ⟨"任何单位和个人不得对上道路行驶的非机动车实施下列行为：", .ban, ["对有动力装置的非机动车进行拼装", "改装电机或者发动机、限速装置、控制器、避震器，增加电池组或者改变电池容量、电压，拆除或者改动脚踏装置等影响车辆安全性能的部件", "安装座椅（除儿童安全座椅外）或者擅自搭建车篷、安装支架等影响安全行驶的装置", "其他改变非机动车定型技术参数、结构和性能，影响非机动车通行安全的行为"]⟩
theorem rule_019cb12078a6_11 (i : Nat) (e : Evidence) :
    review check_019cb12078a6_11 i e = positive check_019cb12078a6_11.mode ↔
    e.scope check_019cb12078a6_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_019cb12078a6_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_019cb12078a6_11 i e
example : tests check_019cb12078a6_11 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
