import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《天津市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c73d560972242
原文节选
第二十四条（节选）　市中医药主管部门应当按照国家部署，会同有关部门对本市中药资源进行监测和普查，建立中药数据库和特有中药材种质资源库、基因库。
同一主体整组行为的履行义务
-/
def check_fe8bfe3d2452_24 : Rule :=
  ⟨"本条适用范围与共同条件", "市中医药主管部门", "", "按照国家部署，会同有关部门对本市中药资源进行监测和普查，建立中药数据库和特有中药材种质资源库、基因库", .duty⟩
theorem rule_fe8bfe3d2452_24 (e : Evidence) :
    review check_fe8bfe3d2452_24 e = outcome check_fe8bfe3d2452_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe8bfe3d2452_24.context = .yes ∧ e.party check_fe8bfe3d2452_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe8bfe3d2452_24.action = .yes ∧ qualification check_fe8bfe3d2452_24 e = .yes :=
  review_iff check_fe8bfe3d2452_24 e
example : tests check_fe8bfe3d2452_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市促进智能制造发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c049ed0298
原文节选
第二十条（节选）　市和区人民政府及有关部门应当拓展智能制造行业应用，引导信息技术应用创新、集成电路、车联网、生物医药、新能源、新材料、高端装备、汽车和新能源汽车、绿色石化、航空航天等产业和国防科技工业领域推广应用智能制造新技术、新装备和新模式，推进智能化升级。
同一主体整组行为的履行义务
-/
def check_e318fffd971c_20 : Rule :=
  ⟨"本条适用范围与共同条件", "市和区人民政府及有关部门", "", "拓展智能制造行业应用，引导信息技术应用创新、集成电路、车联网、生物医药、新能源、新材料、高端装备、汽车和新能源汽车、绿色石化、航空航天等产业和国防科技工业领域推广应用智能制造新技术、新装备和新模式，推进智能化升级", .duty⟩
theorem rule_e318fffd971c_20 (e : Evidence) :
    review check_e318fffd971c_20 e = outcome check_e318fffd971c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_e318fffd971c_20.context = .yes ∧ e.party check_e318fffd971c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e318fffd971c_20.action = .yes ∧ qualification check_e318fffd971c_20 e = .yes :=
  review_iff check_e318fffd971c_20 e
example : tests check_e318fffd971c_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市促进智能网联汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019ae84088b23c6f
原文节选
第三十八条（节选）　智能网联汽车生产、软件提供、通信运营等相关企业应当依法落实网络安全等级保护制度，建立网络安全管理制度和网络安全风险管控机制，按照有关规定及时优化升级智能网联汽车系统软件，依法落实网络安全相关管理要求。
同一主体整组行为的履行义务
-/
def check_2deb94a4c7e5_38 : Rule :=
  ⟨"本条适用范围与共同条件", "智能网联汽车生产、软件提供、通信运营等相关企业", "", "依法落实网络安全等级保护制度，建立网络安全管理制度和网络安全风险管控机制，按照有关规定及时优化升级智能网联汽车系统软件，依法落实网络安全相关管理要求", .duty⟩
theorem rule_2deb94a4c7e5_38 (e : Evidence) :
    review check_2deb94a4c7e5_38 e = outcome check_2deb94a4c7e5_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_2deb94a4c7e5_38.context = .yes ∧ e.party check_2deb94a4c7e5_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2deb94a4c7e5_38.action = .yes ∧ qualification check_2deb94a4c7e5_38 e = .yes :=
  review_iff check_2deb94a4c7e5_38 e
example : tests check_2deb94a4c7e5_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第十七条（节选）　生产、使用、贮存、运输、回收、处置、排放有毒有害物质的单位和个人，应当采取有效措施，防止有毒有害物质渗漏、流失、扬散，避免土壤受到污染。
同一主体整组行为的履行义务
-/
def check_3edf90c2581f_17 : Rule :=
  ⟨"本条适用范围与共同条件", "生产、使用、贮存、运输、回收、处置、排放有毒有害物质的单位和个人", "", "采取有效措施，防止有毒有害物质渗漏、流失、扬散，避免土壤受到污染", .duty⟩
theorem rule_3edf90c2581f_17 (e : Evidence) :
    review check_3edf90c2581f_17 e = outcome check_3edf90c2581f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_3edf90c2581f_17.context = .yes ∧ e.party check_3edf90c2581f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3edf90c2581f_17.action = .yes ∧ qualification check_3edf90c2581f_17 e = .yes :=
  review_iff check_3edf90c2581f_17 e
example : tests check_3edf90c2581f_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第二十二条（节选）　从事加油站经营、油品运输、油品贮存等活动的单位，从事车船修理、保养、清洗等活动的单位，以及其他从事化学品贮存经营活动的单位，应当采取相应措施，防止油品、溶剂等化学品挥发、遗撒、泄漏对土壤造成污染。
同一主体整组行为的履行义务
-/
def check_3edf90c2581f_22 : Rule :=
  ⟨"从事加油站经营、油品运输、油品贮存等活动的单位，从事车船修理、保养、清洗等活动的单位", "以及其他从事化学品贮存经营活动的单位", "", "采取相应措施，防止油品、溶剂等化学品挥发、遗撒、泄漏对土壤造成污染", .duty⟩
theorem rule_3edf90c2581f_22 (e : Evidence) :
    review check_3edf90c2581f_22 e = outcome check_3edf90c2581f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_3edf90c2581f_22.context = .yes ∧ e.party check_3edf90c2581f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3edf90c2581f_22.action = .yes ∧ qualification check_3edf90c2581f_22 e = .yes :=
  review_iff check_3edf90c2581f_22 e
example : tests check_3edf90c2581f_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第五十八条（节选）　危险物品的生产、经营、储存单位以及矿山、金属冶炼、城市轨道交通运营、建筑施工单位，以及宾馆、商场、娱乐场所、旅游景区等人员密集场所经营单位，应当建立应急救援组织，落实应急值班制度，安排应急值守人员，配备必要的应急救援器材、设备和物资，并进行经常性维护、保养，保证正常运转。
同一主体整组行为的履行义务
-/
def check_7628bfb9f148_58 : Rule :=
  ⟨"危险物品的生产、经营、储存单位以及矿山、金属冶炼、城市轨道交通运营、建筑施工单位", "以及宾馆、商场、娱乐场所、旅游景区等人员密集场所经营单位", "", "建立应急救援组织，落实应急值班制度，安排应急值守人员，配备必要的应急救援器材、设备和物资，并进行经常性维护、保养，保证正常运转", .duty⟩
theorem rule_7628bfb9f148_58 (e : Evidence) :
    review check_7628bfb9f148_58 e = outcome check_7628bfb9f148_58.mode true ↔ e.sameEvent = true ∧
    e.applies check_7628bfb9f148_58.context = .yes ∧ e.party check_7628bfb9f148_58.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7628bfb9f148_58.action = .yes ∧ qualification check_7628bfb9f148_58 e = .yes :=
  review_iff check_7628bfb9f148_58 e
example : tests check_7628bfb9f148_58 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第八条（节选）　单位和个人应当遵守法律、法规，遵守公共秩序和文明行为规范，尊重社会公德，依法理性反映诉求、解决纠纷、维护权益，提高安全防范意识和能力。
同一主体整组行为的履行义务
-/
def check_28bde0b0a6f8_8 : Rule :=
  ⟨"本条适用范围与共同条件", "单位和个人", "", "遵守法律、法规，遵守公共秩序和文明行为规范，尊重社会公德，依法理性反映诉求、解决纠纷、维护权益，提高安全防范意识和能力", .duty⟩
theorem rule_28bde0b0a6f8_8 (e : Evidence) :
    review check_28bde0b0a6f8_8 e = outcome check_28bde0b0a6f8_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_28bde0b0a6f8_8.context = .yes ∧ e.party check_28bde0b0a6f8_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28bde0b0a6f8_8.action = .yes ∧ qualification check_28bde0b0a6f8_8 e = .yes :=
  review_iff check_28bde0b0a6f8_8 e
example : tests check_28bde0b0a6f8_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第三十四条（节选）　公安机关、司法行政部门应当依法开展强制隔离戒毒工作，完善并严格执行各项安全监管制度，加强涉毒人员教育矫治，指导、支持社区戒毒和社区康复等工作。
同一主体整组行为的履行义务
-/
def check_28bde0b0a6f8_34 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关、司法行政部门", "", "依法开展强制隔离戒毒工作，完善并严格执行各项安全监管制度，加强涉毒人员教育矫治，指导、支持社区戒毒和社区康复等工作", .duty⟩
theorem rule_28bde0b0a6f8_34 (e : Evidence) :
    review check_28bde0b0a6f8_34 e = outcome check_28bde0b0a6f8_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_28bde0b0a6f8_34.context = .yes ∧ e.party check_28bde0b0a6f8_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_28bde0b0a6f8_34.action = .yes ∧ qualification check_28bde0b0a6f8_34 e = .yes :=
  review_iff check_28bde0b0a6f8_34 e
example : tests check_28bde0b0a6f8_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文节选
第十九条（节选）　逾期仍不安装的，气象主管机构可以代为安装，所需费用由责任者承担；
同一主体整组行为的选择办理
-/
def check_791c271d9640_19 : Rule :=
  ⟨"逾期仍不安装的", "气象主管机构", "", "代为安装，所需费用由责任者承担", .choice⟩
theorem rule_791c271d9640_19 (e : Evidence) :
    review check_791c271d9640_19 e = outcome check_791c271d9640_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_791c271d9640_19.context = .yes ∧ e.party check_791c271d9640_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_791c271d9640_19.action = .yes ∧ qualification check_791c271d9640_19 e = .yes :=
  review_iff check_791c271d9640_19 e
example : tests check_791c271d9640_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第三十六条（节选）　饮用水水源保护区所在区人民政府应当加强饮用水水源地隔离防护设施建设。
同一主体整组行为的履行义务
-/
def check_6796228f520e_36 : Rule :=
  ⟨"本条适用范围与共同条件", "饮用水水源保护区所在区人民政府", "", "加强饮用水水源地隔离防护设施建设", .duty⟩
theorem rule_6796228f520e_36 (e : Evidence) :
    review check_6796228f520e_36 e = outcome check_6796228f520e_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_6796228f520e_36.context = .yes ∧ e.party check_6796228f520e_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6796228f520e_36.action = .yes ∧ qualification check_6796228f520e_36 e = .yes :=
  review_iff check_6796228f520e_36 e
example : tests check_6796228f520e_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第二十三条（节选）　市爱卫会办公室应当依据评估结果和检测报告，规范用药行为。
同一主体整组行为的履行义务
-/
def check_cdf1fbc5e57d_23 : Rule :=
  ⟨"本条适用范围与共同条件", "市爱卫会办公室", "", "依据评估结果和检测报告，规范用药行为", .duty⟩
theorem rule_cdf1fbc5e57d_23 (e : Evidence) :
    review check_cdf1fbc5e57d_23 e = outcome check_cdf1fbc5e57d_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_cdf1fbc5e57d_23.context = .yes ∧ e.party check_cdf1fbc5e57d_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cdf1fbc5e57d_23.action = .yes ∧ qualification check_cdf1fbc5e57d_23 e = .yes :=
  review_iff check_cdf1fbc5e57d_23 e
example : tests check_cdf1fbc5e57d_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第二十六条（节选）　管道企业应当对管道沿线的地理地质环境、重要基础设施、人口密集场所、易燃易爆物品生产存储场所等涉及管道外部环境的信息进行收集、存档并定期更新；
同一主体整组行为的履行义务
-/
def check_90dd59f693af_26 : Rule :=
  ⟨"本条适用范围与共同条件", "管道企业", "", "对管道沿线的地理地质环境、重要基础设施、人口密集场所、易燃易爆物品生产存储场所等涉及管道外部环境的信息进行收集、存档并定期更新", .duty⟩
theorem rule_90dd59f693af_26 (e : Evidence) :
    review check_90dd59f693af_26 e = outcome check_90dd59f693af_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_90dd59f693af_26.context = .yes ∧ e.party check_90dd59f693af_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_90dd59f693af_26.action = .yes ∧ qualification check_90dd59f693af_26 e = .yes :=
  review_iff check_90dd59f693af_26 e
example : tests check_90dd59f693af_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第十五条（节选）　在国际禁毒日等重要时间节点，禁毒委员会及其成员单位应当集中组织开展多种形式的禁毒宣传教育活动。
同一主体整组行为的履行义务
-/
def check_059695ed251c_15 : Rule :=
  ⟨"在国际禁毒日等重要时间节点", "禁毒委员会及其成员单位", "", "集中组织开展多种形式的禁毒宣传教育活动", .duty⟩
theorem rule_059695ed251c_15 (e : Evidence) :
    review check_059695ed251c_15 e = outcome check_059695ed251c_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_059695ed251c_15.context = .yes ∧ e.party check_059695ed251c_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_059695ed251c_15.action = .yes ∧ qualification check_059695ed251c_15 e = .yes :=
  review_iff check_059695ed251c_15 e
example : tests check_059695ed251c_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第二十四条（节选）　邮政、快递、物流企业应当建立健全禁毒管理制度，配备必要的技术装备和设施，提高查验技术水平，对寄递物品进行验视；
同一主体整组行为的履行义务
-/
def check_059695ed251c_24 : Rule :=
  ⟨"本条适用范围与共同条件", "邮政、快递、物流企业", "", "建立健全禁毒管理制度，配备必要的技术装备和设施，提高查验技术水平，对寄递物品进行验视", .duty⟩
theorem rule_059695ed251c_24 (e : Evidence) :
    review check_059695ed251c_24 e = outcome check_059695ed251c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_059695ed251c_24.context = .yes ∧ e.party check_059695ed251c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_059695ed251c_24.action = .yes ∧ qualification check_059695ed251c_24 e = .yes :=
  review_iff check_059695ed251c_24 e
example : tests check_059695ed251c_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第三十三条（节选）　民政部门应当将社区戒毒、社区康复工作纳入社区建设，将符合条件的社区戒毒、社区康复人员及时纳入城乡最低生活保障或者临时救助。
同一主体整组行为的履行义务
-/
def check_059695ed251c_33 : Rule :=
  ⟨"本条适用范围与共同条件", "民政部门", "", "将社区戒毒、社区康复工作纳入社区建设，将符合条件的社区戒毒、社区康复人员及时纳入城乡最低生活保障或者临时救助", .duty⟩
theorem rule_059695ed251c_33 (e : Evidence) :
    review check_059695ed251c_33 e = outcome check_059695ed251c_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_059695ed251c_33.context = .yes ∧ e.party check_059695ed251c_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_059695ed251c_33.action = .yes ∧ qualification check_059695ed251c_33 e = .yes :=
  review_iff check_059695ed251c_33 e
example : tests check_059695ed251c_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第二十四条（节选）　市和区人民政府有关部门可以根据应对突发事件需要，组织或者依托有关单位，组建相关专业应急救援队伍，承担本行业、本领域突发事件以及跨灾种突发事件应急救援任务。
同一主体整组行为的选择办理
-/
def check_17aebc376d83_24 : Rule :=
  ⟨"本条适用范围与共同条件", "市和区人民政府有关部门", "", "根据应对突发事件需要，组织或者依托有关单位，组建相关专业应急救援队伍，承担本行业、本领域突发事件以及跨灾种突发事件应急救援任务", .choice⟩
theorem rule_17aebc376d83_24 (e : Evidence) :
    review check_17aebc376d83_24 e = outcome check_17aebc376d83_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_17aebc376d83_24.context = .yes ∧ e.party check_17aebc376d83_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17aebc376d83_24.action = .yes ∧ qualification check_17aebc376d83_24 e = .yes :=
  review_iff check_17aebc376d83_24 e
example : tests check_17aebc376d83_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第五十五条（节选）　突发事件发生地的个人应当依法服从人民政府、居民委员会、村民委员会或者所属单位的指挥和安排，配合人民政府采取的应急处置措施，积极参加应急救援工作，协助维护社会秩序。
同一主体整组行为的履行义务
-/
def check_17aebc376d83_55 : Rule :=
  ⟨"本条适用范围与共同条件", "突发事件发生地的个人", "", "依法服从人民政府、居民委员会、村民委员会或者所属单位的指挥和安排，配合人民政府采取的应急处置措施，积极参加应急救援工作，协助维护社会秩序", .duty⟩
theorem rule_17aebc376d83_55 (e : Evidence) :
    review check_17aebc376d83_55 e = outcome check_17aebc376d83_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_17aebc376d83_55.context = .yes ∧ e.party check_17aebc376d83_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_17aebc376d83_55.action = .yes ∧ qualification check_17aebc376d83_55 e = .yes :=
  review_iff check_17aebc376d83_55 e
example : tests check_17aebc376d83_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第十三条（节选）　突发公共卫生事件发生后，市和区人民政府应当在同级党委领导下，根据突发公共卫生事件的响应级别成立应急指挥部，负责指挥本行政区域内突发公共卫生事件应急处置工作。
同一主体整组行为的履行义务
-/
def check_65f63c8970f6_13 : Rule :=
  ⟨"突发公共卫生事件发生后", "市和区人民政府", "", "在同级党委领导下，根据突发公共卫生事件的响应级别成立应急指挥部，负责指挥本行政区域内突发公共卫生事件应急处置工作", .duty⟩
theorem rule_65f63c8970f6_13 (e : Evidence) :
    review check_65f63c8970f6_13 e = outcome check_65f63c8970f6_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_65f63c8970f6_13.context = .yes ∧ e.party check_65f63c8970f6_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65f63c8970f6_13.action = .yes ∧ qualification check_65f63c8970f6_13 e = .yes :=
  review_iff check_65f63c8970f6_13 e
example : tests check_65f63c8970f6_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第十九条（节选）　公共服务场所管理者和公共交通工具经营者，应当落实突发公共卫生事件应急处置工作要求，控制人员流量和间隔，对出入公共服务场所、乘坐公共交通工具的人员实施体温检测、信息登记等措施，做好相关防控工作。
同一主体整组行为的履行义务
-/
def check_65f63c8970f6_19 : Rule :=
  ⟨"本条适用范围与共同条件", "公共服务场所管理者和公共交通工具经营者", "", "落实突发公共卫生事件应急处置工作要求，控制人员流量和间隔，对出入公共服务场所、乘坐公共交通工具的人员实施体温检测、信息登记等措施，做好相关防控工作", .duty⟩
theorem rule_65f63c8970f6_19 (e : Evidence) :
    review check_65f63c8970f6_19 e = outcome check_65f63c8970f6_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_65f63c8970f6_19.context = .yes ∧ e.party check_65f63c8970f6_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_65f63c8970f6_19.action = .yes ∧ qualification check_65f63c8970f6_19 e = .yes :=
  review_iff check_65f63c8970f6_19 e
example : tests check_65f63c8970f6_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2
原文节选
第二十三条（节选）　市和蓟州区人民政府及有关部门应当落实国家和本市长城国家文化公园建设保护要求，推动长城国家文化公园（天津段）建设，加强长城文化遗产及其生态环境保护、活态传承展示、文旅融合发展，把长城国家文化公园（天津段）打造成为中华文化永续传承的重要载体、彰显国家文化自信的重要标志、驱动京津冀文化旅游协同发展的纽带和弘扬红色文化及国防教育的基地。
同一主体整组行为的履行义务
-/
def check_64f87b800f49_23 : Rule :=
  ⟨"本条适用范围与共同条件", "市和蓟州区人民政府及有关部门", "", "落实国家和本市长城国家文化公园建设保护要求，推动长城国家文化公园（天津段）建设，加强长城文化遗产及其生态环境保护、活态传承展示、文旅融合发展，把长城国家文化公园（天津段）打造成为中华文化永续传承的重要载体、彰显国家文化自信的重要标志、驱动京津冀文化旅游协同发展的纽带和弘扬红色文化及国防教育的基地", .duty⟩
theorem rule_64f87b800f49_23 (e : Evidence) :
    review check_64f87b800f49_23 e = outcome check_64f87b800f49_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_64f87b800f49_23.context = .yes ∧ e.party check_64f87b800f49_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_64f87b800f49_23.action = .yes ∧ qualification check_64f87b800f49_23 e = .yes :=
  review_iff check_64f87b800f49_23 e
example : tests check_64f87b800f49_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第二十八条（节选）　急救站点内确实不具备停车条件的，在不影响车辆、行人通行的情况下，公安机关交通管理部门可以在急救站点旁城市道路上施划专用停车泊位。
同一主体整组行为的选择办理
-/
def check_846e66bfed8a_28 : Rule :=
  ⟨"急救站点内确实不具备停车条件的，在不影响车辆、行人通行的情况下", "公安机关交通管理部门", "", "在急救站点旁城市道路上施划专用停车泊位", .choice⟩
theorem rule_846e66bfed8a_28 (e : Evidence) :
    review check_846e66bfed8a_28 e = outcome check_846e66bfed8a_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_846e66bfed8a_28.context = .yes ∧ e.party check_846e66bfed8a_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_846e66bfed8a_28.action = .yes ∧ qualification check_846e66bfed8a_28 e = .yes :=
  review_iff check_846e66bfed8a_28 e
example : tests check_846e66bfed8a_28 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
