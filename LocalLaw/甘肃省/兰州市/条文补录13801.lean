import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文节选
第八条（节选）　保险责任限额标准应当随经济社会发展水平和赔偿实际逐步提高。
适用语境与履行义务
-/
def check_96a78d067c72_8 : Rule :=
  ⟨"保险责任限额标准", "保险责任限额标准", "", "随经济社会发展水平和赔偿实际逐步提高", .duty⟩
theorem rule_96a78d067c72_8 (e : Evidence) :
    review check_96a78d067c72_8 e = outcome check_96a78d067c72_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_96a78d067c72_8.context = .yes ∧ e.party check_96a78d067c72_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96a78d067c72_8.action = .yes ∧ qualification check_96a78d067c72_8 e = .yes :=
  review_iff check_96a78d067c72_8 e
example : tests check_96a78d067c72_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4f5888614b1
原文节选
第三十条（节选）　群众认可的社会人士、学校家长委员会代表也可以作为人民调解员参与调解。
适用语境与选择办理
-/
def check_96a78d067c72_30 : Rule :=
  ⟨"群众认可的社会人士、学校家长委员会代表也", "群众认可的社会人士、学校家长委员会代表也", "", "作为人民调解员参与调解", .choice⟩
theorem rule_96a78d067c72_30 (e : Evidence) :
    review check_96a78d067c72_30 e = outcome check_96a78d067c72_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_96a78d067c72_30.context = .yes ∧ e.party check_96a78d067c72_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_96a78d067c72_30.action = .yes ∧ qualification check_96a78d067c72_30 e = .yes :=
  review_iff check_96a78d067c72_30 e
example : tests check_96a78d067c72_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第七条（节选）　市、县（区）人民政府应当优先发展集中供热，全面推行供热计量收费。
适用语境与履行义务
-/
def check_196f303b1151_7 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "优先发展集中供热，全面推行供热计量收费", .duty⟩
theorem rule_196f303b1151_7 (e : Evidence) :
    review check_196f303b1151_7 e = outcome check_196f303b1151_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_196f303b1151_7.context = .yes ∧ e.party check_196f303b1151_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_196f303b1151_7.action = .yes ∧ qualification check_196f303b1151_7 e = .yes :=
  review_iff check_196f303b1151_7 e
example : tests check_196f303b1151_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第三十四条（节选）　经营公墓区的单位必须履行绿化、防火责任。
适用语境与履行义务
-/
def check_c7b9dc5af577_34 : Rule :=
  ⟨"经营公墓区的单位", "经营公墓区的单位", "", "履行绿化、防火责任", .duty⟩
theorem rule_c7b9dc5af577_34 (e : Evidence) :
    review check_c7b9dc5af577_34 e = outcome check_c7b9dc5af577_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7b9dc5af577_34.context = .yes ∧ e.party check_c7b9dc5af577_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7b9dc5af577_34.action = .yes ∧ qualification check_c7b9dc5af577_34 e = .yes :=
  review_iff check_c7b9dc5af577_34 e
example : tests check_c7b9dc5af577_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第十二条（节选）　市、县（区）人民政府制定产业规划应当充分考虑安全风险管控的需要，推动产业结构调整，优化产业布局。
适用语境与履行义务
-/
def check_8329ec8dcfcf_12 : Rule :=
  ⟨"市、县（区）人民政府制定产业规划", "市、县（区）人民政府制定产业规划", "", "充分考虑安全风险管控的需要，推动产业结构调整，优化产业布局", .duty⟩
theorem rule_8329ec8dcfcf_12 (e : Evidence) :
    review check_8329ec8dcfcf_12 e = outcome check_8329ec8dcfcf_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_8329ec8dcfcf_12.context = .yes ∧ e.party check_8329ec8dcfcf_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8329ec8dcfcf_12.action = .yes ∧ qualification check_8329ec8dcfcf_12 e = .yes :=
  review_iff check_8329ec8dcfcf_12 e
example : tests check_8329ec8dcfcf_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市城市安全发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e487ef954961
原文节选
第五十二条（节选）　市、县（区）人民政府应当推进大数据、云计算、人工智能等信息技术与城市安全发展的深度融合，加快市政公用设施及建筑等物联网应用与智能化改造，部署智能交通、智能电网、智能水务等感知终端，推动新型智慧城市建设，实现城市安全发展的系统化、智能化。
适用语境与履行义务
-/
def check_8329ec8dcfcf_52 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "推进大数据、云计算、人工智能等信息技术与城市安全发展的深度融合，加快市政公用设施及建筑等物联网应用与智能化改造，部署智能交通、智能电网、智能水务等感知终端，推动新型智慧城市建设，实现城市安全发展的系统化、智能化", .duty⟩
theorem rule_8329ec8dcfcf_52 (e : Evidence) :
    review check_8329ec8dcfcf_52 e = outcome check_8329ec8dcfcf_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_8329ec8dcfcf_52.context = .yes ∧ e.party check_8329ec8dcfcf_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8329ec8dcfcf_52.action = .yes ∧ qualification check_8329ec8dcfcf_52 e = .yes :=
  review_iff check_8329ec8dcfcf_52 e
example : tests check_8329ec8dcfcf_52 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03db89bd6499b
原文节选
第十三条（节选）　在市区运行的交通运输工具，应当保持外形完好、整洁，标志齐全、醒目。
适用语境与履行义务
-/
def check_1fa8fa7fea79_13 : Rule :=
  ⟨"在市区运行的交通运输工具", "在市区运行的交通运输工具", "", "保持外形完好、整洁，标志齐全、醒目", .duty⟩
theorem rule_1fa8fa7fea79_13 (e : Evidence) :
    review check_1fa8fa7fea79_13 e = outcome check_1fa8fa7fea79_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_1fa8fa7fea79_13.context = .yes ∧ e.party check_1fa8fa7fea79_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1fa8fa7fea79_13.action = .yes ∧ qualification check_1fa8fa7fea79_13 e = .yes :=
  review_iff check_1fa8fa7fea79_13 e
example : tests check_1fa8fa7fea79_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第五条（节选）　市、县（区）人民政府负有大气环境保护监督管理职责的部门、机构应当严格依法履行职责、协同配合，加强对大气污染物排放的日常监督管理，及时制止并依法处理污染大气环境的违法行为。
适用语境与履行义务
-/
def check_50618bb65177_5 : Rule :=
  ⟨"市、县（区）人民政府负有大气环境保护监督管理职责的部门、机构", "市、县（区）人民政府负有大气环境保护监督管理职责的部门、机构", "", "严格依法履行职责、协同配合，加强对大气污染物排放的日常监督管理，及时制止并依法处理污染大气环境的违法行为", .duty⟩
theorem rule_50618bb65177_5 (e : Evidence) :
    review check_50618bb65177_5 e = outcome check_50618bb65177_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_50618bb65177_5.context = .yes ∧ e.party check_50618bb65177_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50618bb65177_5.action = .yes ∧ qualification check_50618bb65177_5 e = .yes :=
  review_iff check_50618bb65177_5 e
example : tests check_50618bb65177_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第二十三条（节选）　企业事业单位和其他生产经营者违反法律法规规定排放大气污染物，造成或者可能造成严重大气污染，或者有关证据可能灭失或者被隐匿的，市生态环境主管部门、机构和其他负有大气环境保护监督管理职责的部门，可以对有关场所、船舶、设施、设备、工具、物品采取查封、扣押等行政强制措施。
适用语境与选择办理
-/
def check_50618bb65177_23 : Rule :=
  ⟨"企业事业单位和其他生产经营者违反法律法规规定排放大气污染物，造成或者可能造成严重大气污染，或者有关证据可能灭失或者被隐匿的，市生态环境主管部门、机构和其他负有大气环境保护监督管理职责的部门", "企业事业单位和其他生产经营者违反法律法规规定排放大气污染物，造成或者可能造成严重大气污染，或者有关证据可能灭失或者被隐匿的，市生态环境主管部门、机构和其他负有大气环境保护监督管理职责的部门", "", "对有关场所、船舶、设施、设备、工具、物品采取查封、扣押等行政强制措施", .choice⟩
theorem rule_50618bb65177_23 (e : Evidence) :
    review check_50618bb65177_23 e = outcome check_50618bb65177_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_50618bb65177_23.context = .yes ∧ e.party check_50618bb65177_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50618bb65177_23.action = .yes ∧ qualification check_50618bb65177_23 e = .yes :=
  review_iff check_50618bb65177_23 e
example : tests check_50618bb65177_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第二十条（节选）　市政设施行政主管部门、所有权人或者管理人可以引入市场竞争机制，依法采取招投标等竞争性方式确定市政设施养护维修单位。
适用语境与选择办理
-/
def check_2d08586e9de8_20 : Rule :=
  ⟨"市政设施行政主管部门、所有权人或者管理人", "市政设施行政主管部门、所有权人或者管理人", "", "引入市场竞争机制，依法采取招投标等竞争性方式确定市政设施养护维修单位", .choice⟩
theorem rule_2d08586e9de8_20 (e : Evidence) :
    review check_2d08586e9de8_20 e = outcome check_2d08586e9de8_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d08586e9de8_20.context = .yes ∧ e.party check_2d08586e9de8_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d08586e9de8_20.action = .yes ∧ qualification check_2d08586e9de8_20 e = .yes :=
  review_iff check_2d08586e9de8_20 e
example : tests check_2d08586e9de8_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《兰州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018d0ade770f69e8
原文节选
第三十一条（节选）　根据城市建设或者其他特殊需要，市政设施行政主管部门可以对临时占用城市道路的单位或者个人决定缩小占用面积、缩短占用时间或者停止占用，并根据具体情况退还部分城市道路占用费。
适用语境与选择办理
-/
def check_2d08586e9de8_31 : Rule :=
  ⟨"根据城市建设或者其他特殊需要", "市政设施行政主管部门", "", "对临时占用城市道路的单位或者个人决定缩小占用面积、缩短占用时间或者停止占用，并根据具体情况退还部分城市道路占用费", .choice⟩
theorem rule_2d08586e9de8_31 (e : Evidence) :
    review check_2d08586e9de8_31 e = outcome check_2d08586e9de8_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d08586e9de8_31.context = .yes ∧ e.party check_2d08586e9de8_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d08586e9de8_31.action = .yes ∧ qualification check_2d08586e9de8_31 e = .yes :=
  review_iff check_2d08586e9de8_31 e
example : tests check_2d08586e9de8_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《兰州市文明城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199287d786275eb
原文节选
第十二条（节选）　市、县（区）人民政府及其有关部门应当根据交通需求、道路资源承载能力等因素，优先发展公共交通，加强对轨道交通、公共汽车、出租汽车、水上船舶、共享交通工具等的运营单位的监督管理，推进交通行业先进技术和管理方法的应用，推广使用新能源和清洁能源车辆。
适用语境与履行义务
-/
def check_24ab4220355f_12 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门", "市、县（区）人民政府及其有关部门", "", "根据交通需求、道路资源承载能力等因素，优先发展公共交通，加强对轨道交通、公共汽车、出租汽车、水上船舶、共享交通工具等的运营单位的监督管理，推进交通行业先进技术和管理方法的应用，推广使用新能源和清洁能源车辆", .duty⟩
theorem rule_24ab4220355f_12 (e : Evidence) :
    review check_24ab4220355f_12 e = outcome check_24ab4220355f_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_24ab4220355f_12.context = .yes ∧ e.party check_24ab4220355f_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_24ab4220355f_12.action = .yes ∧ qualification check_24ab4220355f_12 e = .yes :=
  review_iff check_24ab4220355f_12 e
example : tests check_24ab4220355f_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市无公害蔬菜管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d5fcbc0b2c99
原文节选
第十八条（节选）　生产手册记载应当真实完整，保存期二年。
适用语境与履行义务
-/
def check_903d833d992e_18 : Rule :=
  ⟨"生产手册记载", "生产手册记载", "", "真实完整，保存期二年", .duty⟩
theorem rule_903d833d992e_18 (e : Evidence) :
    review check_903d833d992e_18 e = outcome check_903d833d992e_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_903d833d992e_18.context = .yes ∧ e.party check_903d833d992e_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_903d833d992e_18.action = .yes ∧ qualification check_903d833d992e_18 e = .yes :=
  review_iff check_903d833d992e_18 e
example : tests check_903d833d992e_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a3e3d19a1
原文节选
第十条（节选）　火葬区域内遗体的冷藏、运送、防腐、整容及火化、应当由殡仪馆或殡葬服务站承办。
适用语境与履行义务
-/
def check_1bbf353f357e_10 : Rule :=
  ⟨"火葬区域内遗体的冷藏、运送、防腐、整容及火化、", "火葬区域内遗体的冷藏、运送、防腐、整容及火化、", "", "由殡仪馆或殡葬服务站承办", .duty⟩
theorem rule_1bbf353f357e_10 (e : Evidence) :
    review check_1bbf353f357e_10 e = outcome check_1bbf353f357e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bbf353f357e_10.context = .yes ∧ e.party check_1bbf353f357e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bbf353f357e_10.action = .yes ∧ qualification check_1bbf353f357e_10 e = .yes :=
  review_iff check_1bbf353f357e_10 e
example : tests check_1bbf353f357e_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市清真食品管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f86dc93908
原文节选
第九条（节选）　未经鉴定、监制者，不得生产或经营清真食品。
适用语境与禁止行为
-/
def check_b7995debe37b_9 : Rule :=
  ⟨"未经鉴定、监制者", "未经鉴定、监制者", "", "生产或经营清真食品", .ban⟩
theorem rule_b7995debe37b_9 (e : Evidence) :
    review check_b7995debe37b_9 e = outcome check_b7995debe37b_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7995debe37b_9.context = .yes ∧ e.party check_b7995debe37b_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7995debe37b_9.action = .yes ∧ qualification check_b7995debe37b_9 e = .yes :=
  review_iff check_b7995debe37b_9 e
example : tests check_b7995debe37b_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《兰州市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4f368613616
原文节选
第二十六条（节选）　居民、村民和业主应当遵守公约。
适用语境与履行义务
-/
def check_ce5c991bd739_26 : Rule :=
  ⟨"居民、村民和业主", "居民、村民和业主", "", "遵守公约", .duty⟩
theorem rule_ce5c991bd739_26 (e : Evidence) :
    review check_ce5c991bd739_26 e = outcome check_ce5c991bd739_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_ce5c991bd739_26.context = .yes ∧ e.party check_ce5c991bd739_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ce5c991bd739_26.action = .yes ∧ qualification check_ce5c991bd739_26 e = .yes :=
  review_iff check_ce5c991bd739_26 e
example : tests check_ce5c991bd739_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第四十四条（节选）　从事物业服务活动的企业应当依法设立，具有独立的法人资格，遵守法律、法规，遵守社会公德、商业道德，诚实守信，接受政府和社会公众的监督，承担社会责任。
适用语境与履行义务
-/
def check_1688784fbd3c_44 : Rule :=
  ⟨"从事物业服务活动的企业", "从事物业服务活动的企业", "", "依法设立，具有独立的法人资格，遵守法律、法规，遵守社会公德、商业道德，诚实守信，接受政府和社会公众的监督，承担社会责任", .duty⟩
theorem rule_1688784fbd3c_44 (e : Evidence) :
    review check_1688784fbd3c_44 e = outcome check_1688784fbd3c_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_1688784fbd3c_44.context = .yes ∧ e.party check_1688784fbd3c_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1688784fbd3c_44.action = .yes ∧ qualification check_1688784fbd3c_44 e = .yes :=
  review_iff check_1688784fbd3c_44 e
example : tests check_1688784fbd3c_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第十三条（节选）　乡镇人民政府（街道办事处）、村（社区）应当主动适应信息化要求，实现事件的快速上报，自动分拨流转，实时跟踪和反馈评价，形成管理服务闭环。
适用语境与履行义务
-/
def check_a6cc13ee45bf_13 : Rule :=
  ⟨"乡镇人民政府（街道办事处）、村（社区）", "乡镇人民政府（街道办事处）、村（社区）", "", "主动适应信息化要求，实现事件的快速上报，自动分拨流转，实时跟踪和反馈评价，形成管理服务闭环", .duty⟩
theorem rule_a6cc13ee45bf_13 (e : Evidence) :
    review check_a6cc13ee45bf_13 e = outcome check_a6cc13ee45bf_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6cc13ee45bf_13.context = .yes ∧ e.party check_a6cc13ee45bf_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6cc13ee45bf_13.action = .yes ∧ qualification check_a6cc13ee45bf_13 e = .yes :=
  review_iff check_a6cc13ee45bf_13 e
example : tests check_a6cc13ee45bf_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市药品和医疗器械流通监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b78d44c58
原文节选
第三十八条（节选）　不具备合法资质及有违法行为被查处尚未结案的企业，不得参与竞标。
适用语境与禁止行为
-/
def check_42fd2c4c8f83_38 : Rule :=
  ⟨"不具备合法资质及有违法行为被查处尚未结案的企业", "不具备合法资质及有违法行为被查处尚未结案的企业", "", "参与竞标", .ban⟩
theorem rule_42fd2c4c8f83_38 (e : Evidence) :
    review check_42fd2c4c8f83_38 e = outcome check_42fd2c4c8f83_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_42fd2c4c8f83_38.context = .yes ∧ e.party check_42fd2c4c8f83_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_42fd2c4c8f83_38.action = .yes ∧ qualification check_42fd2c4c8f83_38 e = .yes :=
  review_iff check_42fd2c4c8f83_38 e
example : tests check_42fd2c4c8f83_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第十一条（节选）　轨道交通规划应当合理安排轨道交通之间的不同线路，轨道交通与铁路、航空、公路和城乡其他公共交通之间的换乘衔接。
适用语境与履行义务
-/
def check_2472ad7ec116_11 : Rule :=
  ⟨"轨道交通规划", "轨道交通规划", "", "合理安排轨道交通之间的不同线路，轨道交通与铁路、航空、公路和城乡其他公共交通之间的换乘衔接", .duty⟩
theorem rule_2472ad7ec116_11 (e : Evidence) :
    review check_2472ad7ec116_11 e = outcome check_2472ad7ec116_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_2472ad7ec116_11.context = .yes ∧ e.party check_2472ad7ec116_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2472ad7ec116_11.action = .yes ∧ qualification check_2472ad7ec116_11 e = .yes :=
  review_iff check_2472ad7ec116_11 e
example : tests check_2472ad7ec116_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第八条（节选）　公交专用道上应当设置专用标志、标线，明示通行时间。
适用语境与履行义务
-/
def check_8e6dd975685d_8 : Rule :=
  ⟨"公交专用道上", "公交专用道上", "", "设置专用标志、标线，明示通行时间", .duty⟩
theorem rule_8e6dd975685d_8 (e : Evidence) :
    review check_8e6dd975685d_8 e = outcome check_8e6dd975685d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_8e6dd975685d_8.context = .yes ∧ e.party check_8e6dd975685d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8e6dd975685d_8.action = .yes ∧ qualification check_8e6dd975685d_8 e = .yes :=
  review_iff check_8e6dd975685d_8 e
example : tests check_8e6dd975685d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《兰州牛肉拉面产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a
原文节选
第二十四条（节选）　兰州牛肉拉面餐饮门店经营者应当使用符合食品安全国家标准的餐具饮具。
适用语境与履行义务
-/
def check_738d7c8bed5c_24 : Rule :=
  ⟨"兰州牛肉拉面餐饮门店经营者", "兰州牛肉拉面餐饮门店经营者", "", "使用符合食品安全国家标准的餐具饮具", .duty⟩
theorem rule_738d7c8bed5c_24 (e : Evidence) :
    review check_738d7c8bed5c_24 e = outcome check_738d7c8bed5c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_738d7c8bed5c_24.context = .yes ∧ e.party check_738d7c8bed5c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_738d7c8bed5c_24.action = .yes ∧ qualification check_738d7c8bed5c_24 e = .yes :=
  review_iff check_738d7c8bed5c_24 e
example : tests check_738d7c8bed5c_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
