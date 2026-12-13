import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第三十七条（节选）　大众传媒、新兴媒体应当创新载体和方式，充分利用新技术，针对不同对象和受众特点，多渠道、全方位开展民族团结进步宣传报道活动。
适用语境与履行义务
-/
def check_8a20a2d4bd7c_37 : Rule :=
  ⟨"大众传媒、新兴媒体", "大众传媒、新兴媒体", "", "创新载体和方式，充分利用新技术，针对不同对象和受众特点，多渠道、全方位开展民族团结进步宣传报道活动", .duty⟩
theorem rule_8a20a2d4bd7c_37 (e : Evidence) :
    review check_8a20a2d4bd7c_37 e = outcome check_8a20a2d4bd7c_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a20a2d4bd7c_37.context = .yes ∧ e.party check_8a20a2d4bd7c_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a20a2d4bd7c_37.action = .yes ∧ qualification check_8a20a2d4bd7c_37 e = .yes :=
  review_iff check_8a20a2d4bd7c_37 e
example : tests check_8a20a2d4bd7c_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第三十九条（节选）　家庭应当发挥在民族团结进步事业中的积极作用。
适用语境与履行义务
-/
def check_8a20a2d4bd7c_39 : Rule :=
  ⟨"家庭", "家庭", "", "发挥在民族团结进步事业中的积极作用", .duty⟩
theorem rule_8a20a2d4bd7c_39 (e : Evidence) :
    review check_8a20a2d4bd7c_39 e = outcome check_8a20a2d4bd7c_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a20a2d4bd7c_39.context = .yes ∧ e.party check_8a20a2d4bd7c_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a20a2d4bd7c_39.action = .yes ∧ qualification check_8a20a2d4bd7c_39 e = .yes :=
  review_iff check_8a20a2d4bd7c_39 e
example : tests check_8a20a2d4bd7c_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第四十条（节选）　宗教人士应当向信教群众宣传相互包容、和谐共处和团结友善的理念，将爱国、和平、团结、中道、宽容、善行等教义贯穿到讲经解经活动中，积极引导信教群众树立正信正行，自觉抵制非法宗教活动，抵御宗教极端思想渗透。
适用语境与履行义务
-/
def check_8a20a2d4bd7c_40 : Rule :=
  ⟨"宗教人士", "宗教人士", "", "向信教群众宣传相互包容、和谐共处和团结友善的理念，将爱国、和平、团结、中道、宽容、善行等教义贯穿到讲经解经活动中，积极引导信教群众树立正信正行，自觉抵制非法宗教活动，抵御宗教极端思想渗透", .duty⟩
theorem rule_8a20a2d4bd7c_40 (e : Evidence) :
    review check_8a20a2d4bd7c_40 e = outcome check_8a20a2d4bd7c_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a20a2d4bd7c_40.context = .yes ∧ e.party check_8a20a2d4bd7c_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a20a2d4bd7c_40.action = .yes ∧ qualification check_8a20a2d4bd7c_40 e = .yes :=
  review_iff check_8a20a2d4bd7c_40 e
example : tests check_8a20a2d4bd7c_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第五十二条（节选）　开展民族团结教育活动利用爱国主义教育基地、博物馆、革命历史纪念馆（址）、烈士陵园等场所进行，有条件的地方可以建立民族团结进步教育基地。
适用语境与选择办理
-/
def check_8a20a2d4bd7c_52 : Rule :=
  ⟨"开展民族团结教育活动利用爱国主义教育基地、博物馆、革命历史纪念馆（址）、烈士陵园等场所进行", "有条件的地方", "", "建立民族团结进步教育基地", .choice⟩
theorem rule_8a20a2d4bd7c_52 (e : Evidence) :
    review check_8a20a2d4bd7c_52 e = outcome check_8a20a2d4bd7c_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a20a2d4bd7c_52.context = .yes ∧ e.party check_8a20a2d4bd7c_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a20a2d4bd7c_52.action = .yes ∧ qualification check_8a20a2d4bd7c_52 e = .yes :=
  review_iff check_8a20a2d4bd7c_52 e
example : tests check_8a20a2d4bd7c_52 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第五十三条（节选）　报纸、刊物、广播、电视等大众传媒以及互联网、手机等新兴媒体应当发挥舆论监督作用，宣传报道民族团结进步典型事迹和人物，揭露、抨击破坏民族团结的违法违纪行为。
适用语境与履行义务
-/
def check_8a20a2d4bd7c_53 : Rule :=
  ⟨"报纸、刊物、广播、电视等大众传媒以及互联网、手机等新兴媒体", "报纸、刊物、广播、电视等大众传媒以及互联网、手机等新兴媒体", "", "发挥舆论监督作用，宣传报道民族团结进步典型事迹和人物，揭露、抨击破坏民族团结的违法违纪行为", .duty⟩
theorem rule_8a20a2d4bd7c_53 (e : Evidence) :
    review check_8a20a2d4bd7c_53 e = outcome check_8a20a2d4bd7c_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a20a2d4bd7c_53.context = .yes ∧ e.party check_8a20a2d4bd7c_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a20a2d4bd7c_53.action = .yes ∧ qualification check_8a20a2d4bd7c_53 e = .yes :=
  review_iff check_8a20a2d4bd7c_53 e
example : tests check_8a20a2d4bd7c_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区民族团结进步工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128258c9067f3
原文节选
第五十四条（节选）　依法受理举报的有关部门应当及时调查处理，并予以答复。
适用语境与履行义务
-/
def check_8a20a2d4bd7c_54 : Rule :=
  ⟨"依法受理举报的有关部门", "依法受理举报的有关部门", "", "及时调查处理，并予以答复", .duty⟩
theorem rule_8a20a2d4bd7c_54 (e : Evidence) :
    review check_8a20a2d4bd7c_54 e = outcome check_8a20a2d4bd7c_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_8a20a2d4bd7c_54.context = .yes ∧ e.party check_8a20a2d4bd7c_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8a20a2d4bd7c_54.action = .yes ∧ qualification check_8a20a2d4bd7c_54 e = .yes :=
  review_iff check_8a20a2d4bd7c_54 e
example : tests check_8a20a2d4bd7c_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第六条（节选）　涉及跨行政区域或者跨部门的气候资源保护和开发利用工作，上级气象主管机构及有关部门应当加强协调。
适用语境与履行义务
-/
def check_23e9330b4222_6 : Rule :=
  ⟨"涉及跨行政区域或者跨部门的气候资源保护和开发利用工作", "上级气象主管机构及有关部门", "", "加强协调", .duty⟩
theorem rule_23e9330b4222_6 (e : Evidence) :
    review check_23e9330b4222_6 e = outcome check_23e9330b4222_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_23e9330b4222_6.context = .yes ∧ e.party check_23e9330b4222_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_23e9330b4222_6.action = .yes ∧ qualification check_23e9330b4222_6 e = .yes :=
  review_iff check_23e9330b4222_6 e
example : tests check_23e9330b4222_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第九条（节选）　县级以上人民政府应当加强气候资源探测基础设施建设，保护气候资源探测环境，建立和完善气候敏感区、重要生态气候区等重点区域气候资源探测站网，提高气候资源监测能力。
适用语境与履行义务
-/
def check_23e9330b4222_9 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强气候资源探测基础设施建设，保护气候资源探测环境，建立和完善气候敏感区、重要生态气候区等重点区域气候资源探测站网，提高气候资源监测能力", .duty⟩
theorem rule_23e9330b4222_9 (e : Evidence) :
    review check_23e9330b4222_9 e = outcome check_23e9330b4222_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_23e9330b4222_9.context = .yes ∧ e.party check_23e9330b4222_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_23e9330b4222_9.action = .yes ∧ qualification check_23e9330b4222_9 e = .yes :=
  review_iff check_23e9330b4222_9 e
example : tests check_23e9330b4222_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第十一条（节选）　气候资源探测应当执行国家规定的气象探测方法、标准和规范，使用符合国家规定技术要求的气象专用技术装备和气象计量器具。
适用语境与履行义务
-/
def check_23e9330b4222_11 : Rule :=
  ⟨"气候资源探测", "气候资源探测", "", "执行国家规定的气象探测方法、标准和规范，使用符合国家规定技术要求的气象专用技术装备和气象计量器具", .duty⟩
theorem rule_23e9330b4222_11 (e : Evidence) :
    review check_23e9330b4222_11 e = outcome check_23e9330b4222_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_23e9330b4222_11.context = .yes ∧ e.party check_23e9330b4222_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_23e9330b4222_11.action = .yes ∧ qualification check_23e9330b4222_11 e = .yes :=
  review_iff check_23e9330b4222_11 e
example : tests check_23e9330b4222_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第三十三条（节选）　自治区气象主管机构可以会同有关部门，根据气候特点和气候资源区划等，推动开展农产品气候品质认证工作，发展精品农业，打造特色品牌。
适用语境与选择办理
-/
def check_23e9330b4222_33 : Rule :=
  ⟨"自治区气象主管机构", "自治区气象主管机构", "", "会同有关部门，根据气候特点和气候资源区划等，推动开展农产品气候品质认证工作，发展精品农业，打造特色品牌", .choice⟩
theorem rule_23e9330b4222_33 (e : Evidence) :
    review check_23e9330b4222_33 e = outcome check_23e9330b4222_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_23e9330b4222_33.context = .yes ∧ e.party check_23e9330b4222_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_23e9330b4222_33.action = .yes ∧ qualification check_23e9330b4222_33 e = .yes :=
  review_iff check_23e9330b4222_33 e
example : tests check_23e9330b4222_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第三十五条（节选）　开发利用太阳能、风能等气候资源，开发利用单位应当严守生态保护红线，避免或者减少对生态环境的破坏。
适用语境与履行义务
-/
def check_23e9330b4222_35 : Rule :=
  ⟨"开发利用太阳能、风能等气候资源", "开发利用单位", "", "严守生态保护红线，避免或者减少对生态环境的破坏", .duty⟩
theorem rule_23e9330b4222_35 (e : Evidence) :
    review check_23e9330b4222_35 e = outcome check_23e9330b4222_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_23e9330b4222_35.context = .yes ∧ e.party check_23e9330b4222_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_23e9330b4222_35.action = .yes ∧ qualification check_23e9330b4222_35 e = .yes :=
  review_iff check_23e9330b4222_35 e
example : tests check_23e9330b4222_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第五条（节选）　县级以上人民政府有关部门以及民航、空管、铁路、通信、电力、保险等相关单位，应当按照各自职责做好气象灾害防御相关工作。
适用语境与履行义务
-/
def check_be94c747ad50_5 : Rule :=
  ⟨"县级以上人民政府有关部门以及民航、空管、铁路、通信、电力、保险等相关单位", "县级以上人民政府有关部门以及民航、空管、铁路、通信、电力、保险等相关单位", "", "按照各自职责做好气象灾害防御相关工作", .duty⟩
theorem rule_be94c747ad50_5 (e : Evidence) :
    review check_be94c747ad50_5 e = outcome check_be94c747ad50_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_be94c747ad50_5.context = .yes ∧ e.party check_be94c747ad50_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be94c747ad50_5.action = .yes ∧ qualification check_be94c747ad50_5 e = .yes :=
  review_iff check_be94c747ad50_5 e
example : tests check_be94c747ad50_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第六条（节选）　村（居）民委员会应当协助做好气象灾害防御的相关工作。
适用语境与履行义务
-/
def check_be94c747ad50_6 : Rule :=
  ⟨"村（居）民委员会", "村（居）民委员会", "", "协助做好气象灾害防御的相关工作", .duty⟩
theorem rule_be94c747ad50_6 (e : Evidence) :
    review check_be94c747ad50_6 e = outcome check_be94c747ad50_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_be94c747ad50_6.context = .yes ∧ e.party check_be94c747ad50_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be94c747ad50_6.action = .yes ∧ qualification check_be94c747ad50_6 e = .yes :=
  review_iff check_be94c747ad50_6 e
example : tests check_be94c747ad50_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第八条（节选）　自治区气象主管机构应当会同本级市场监督管理等部门建立健全气象灾害防御技术标准体系，指导和规范气象灾害防御工作。
适用语境与履行义务
-/
def check_be94c747ad50_8 : Rule :=
  ⟨"自治区气象主管机构", "自治区气象主管机构", "", "会同本级市场监督管理等部门建立健全气象灾害防御技术标准体系，指导和规范气象灾害防御工作", .duty⟩
theorem rule_be94c747ad50_8 (e : Evidence) :
    review check_be94c747ad50_8 e = outcome check_be94c747ad50_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_be94c747ad50_8.context = .yes ∧ e.party check_be94c747ad50_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be94c747ad50_8.action = .yes ∧ qualification check_be94c747ad50_8 e = .yes :=
  review_iff check_be94c747ad50_8 e
example : tests check_be94c747ad50_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第九条（节选）　公民应当学习气象灾害防御知识，关注气象灾害风险，增强气象灾害防御意识和自救互救能力。
适用语境与履行义务
-/
def check_be94c747ad50_9 : Rule :=
  ⟨"公民", "公民", "", "学习气象灾害防御知识，关注气象灾害风险，增强气象灾害防御意识和自救互救能力", .duty⟩
theorem rule_be94c747ad50_9 (e : Evidence) :
    review check_be94c747ad50_9 e = outcome check_be94c747ad50_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_be94c747ad50_9.context = .yes ∧ e.party check_be94c747ad50_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be94c747ad50_9.action = .yes ∧ qualification check_be94c747ad50_9 e = .yes :=
  review_iff check_be94c747ad50_9 e
example : tests check_be94c747ad50_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第十二条（节选）　县级以上人民政府应当组织气象主管机构和有关部门健全气象灾害有关的监测信息共享机制，加强气象灾害数据资源、信息网络和应用系统的安全保障。
适用语境与履行义务
-/
def check_be94c747ad50_12 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "组织气象主管机构和有关部门健全气象灾害有关的监测信息共享机制，加强气象灾害数据资源、信息网络和应用系统的安全保障", .duty⟩
theorem rule_be94c747ad50_12 (e : Evidence) :
    review check_be94c747ad50_12 e = outcome check_be94c747ad50_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_be94c747ad50_12.context = .yes ∧ e.party check_be94c747ad50_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be94c747ad50_12.action = .yes ∧ qualification check_be94c747ad50_12 e = .yes :=
  review_iff check_be94c747ad50_12 e
example : tests check_be94c747ad50_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第十三条（节选）　县级以上人民政府应当组织气象主管机构和有关部门，根据上一级人民政府的气象灾害防御规划，结合本地气象灾害特点，编制本行政区域的气象灾害防御规划。
适用语境与履行义务
-/
def check_be94c747ad50_13 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "组织气象主管机构和有关部门，根据上一级人民政府的气象灾害防御规划，结合本地气象灾害特点，编制本行政区域的气象灾害防御规划", .duty⟩
theorem rule_be94c747ad50_13 (e : Evidence) :
    review check_be94c747ad50_13 e = outcome check_be94c747ad50_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_be94c747ad50_13.context = .yes ∧ e.party check_be94c747ad50_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be94c747ad50_13.action = .yes ∧ qualification check_be94c747ad50_13 e = .yes :=
  review_iff check_be94c747ad50_13 e
example : tests check_be94c747ad50_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第十五条（节选）　县级以上人民政府应当组织气象主管机构和有关部门确定气象灾害防御重点单位名录，并向社会公布。
适用语境与履行义务
-/
def check_be94c747ad50_15 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "组织气象主管机构和有关部门确定气象灾害防御重点单位名录，并向社会公布", .duty⟩
theorem rule_be94c747ad50_15 (e : Evidence) :
    review check_be94c747ad50_15 e = outcome check_be94c747ad50_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_be94c747ad50_15.context = .yes ∧ e.party check_be94c747ad50_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be94c747ad50_15.action = .yes ∧ qualification check_be94c747ad50_15 e = .yes :=
  review_iff check_be94c747ad50_15 e
example : tests check_be94c747ad50_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第二十条（节选）　暴雪、风吹雪、大风、沙尘暴、寒潮、低温、霜冻等灾害多发地区的农业农村、林业和草原等部门应当引导农业、林果业、畜牧业生产者调整种植、养殖结构，加强防风防寒措施，加固种植、养殖设施设备。
适用语境与履行义务
-/
def check_be94c747ad50_20 : Rule :=
  ⟨"暴雪、风吹雪、大风、沙尘暴、寒潮、低温、霜冻等灾害多发地区的农业农村、林业和草原等部门", "暴雪、风吹雪、大风、沙尘暴、寒潮、低温、霜冻等灾害多发地区的农业农村、林业和草原等部门", "", "引导农业、林果业、畜牧业生产者调整种植、养殖结构，加强防风防寒措施，加固种植、养殖设施设备", .duty⟩
theorem rule_be94c747ad50_20 (e : Evidence) :
    review check_be94c747ad50_20 e = outcome check_be94c747ad50_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_be94c747ad50_20.context = .yes ∧ e.party check_be94c747ad50_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be94c747ad50_20.action = .yes ∧ qualification check_be94c747ad50_20 e = .yes :=
  review_iff check_be94c747ad50_20 e
example : tests check_be94c747ad50_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第二十二条（节选）　县级以上人民政府、有关部门应当根据本地干旱状况，修建蓄水、引水和调水等抗旱工程，储备必要的抗旱物资，启用抗旱机井等措施，适时启动增雨（雪）作业，减轻干旱灾害的影响。
适用语境与履行义务
-/
def check_be94c747ad50_22 : Rule :=
  ⟨"县级以上人民政府、有关部门", "县级以上人民政府、有关部门", "", "根据本地干旱状况，修建蓄水、引水和调水等抗旱工程，储备必要的抗旱物资，启用抗旱机井等措施，适时启动增雨（雪）作业，减轻干旱灾害的影响", .duty⟩
theorem rule_be94c747ad50_22 (e : Evidence) :
    review check_be94c747ad50_22 e = outcome check_be94c747ad50_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_be94c747ad50_22.context = .yes ∧ e.party check_be94c747ad50_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be94c747ad50_22.action = .yes ∧ qualification check_be94c747ad50_22 e = .yes :=
  review_iff check_be94c747ad50_22 e
example : tests check_be94c747ad50_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第二十四条（节选）　县级以上人民政府有关部门在制定电力、通信、供水、排水、供热、供气、道路、桥梁、轨道交通等基础设施和其他建筑物、构筑物的工程建设标准时，应当依据气象灾害风险区域划分，充分考虑气象灾害风险。
适用语境与履行义务
-/
def check_be94c747ad50_24 : Rule :=
  ⟨"县级以上人民政府有关部门在制定电力、通信、供水、排水、供热、供气、道路、桥梁、轨道交通等基础设施和其他建筑物、构筑物的工程建设标准时", "县级以上人民政府有关部门在制定电力、通信、供水、排水、供热、供气、道路、桥梁、轨道交通等基础设施和其他建筑物、构筑物的工程建设标准时", "", "依据气象灾害风险区域划分，充分考虑气象灾害风险", .duty⟩
theorem rule_be94c747ad50_24 (e : Evidence) :
    review check_be94c747ad50_24 e = outcome check_be94c747ad50_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_be94c747ad50_24.context = .yes ∧ e.party check_be94c747ad50_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be94c747ad50_24.action = .yes ∧ qualification check_be94c747ad50_24 e = .yes :=
  review_iff check_be94c747ad50_24 e
example : tests check_be94c747ad50_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第二十五条（节选）　有关部门和单位建设气象站点的，应当符合国家标准或者行业标准，并与现有气象监测站网规划布局相协调。
适用语境与履行义务
-/
def check_be94c747ad50_25 : Rule :=
  ⟨"有关部门和单位建设气象站点的", "有关部门和单位建设气象站点的", "", "符合国家标准或者行业标准，并与现有气象监测站网规划布局相协调", .duty⟩
theorem rule_be94c747ad50_25 (e : Evidence) :
    review check_be94c747ad50_25 e = outcome check_be94c747ad50_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_be94c747ad50_25.context = .yes ∧ e.party check_be94c747ad50_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be94c747ad50_25.action = .yes ∧ qualification check_be94c747ad50_25 e = .yes :=
  review_iff check_be94c747ad50_25 e
example : tests check_be94c747ad50_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第二十六条（节选）　县级以上气象主管机构所属气象台站应当加强对暴雨、暴雪、风吹雪、大风、沙尘暴、雷电、冰雹等灾害性天气的风险研判，并将重要研判信息实时通报相关部门。
适用语境与履行义务
-/
def check_be94c747ad50_26 : Rule :=
  ⟨"县级以上气象主管机构所属气象台站", "县级以上气象主管机构所属气象台站", "", "加强对暴雨、暴雪、风吹雪、大风、沙尘暴、雷电、冰雹等灾害性天气的风险研判，并将重要研判信息实时通报相关部门", .duty⟩
theorem rule_be94c747ad50_26 (e : Evidence) :
    review check_be94c747ad50_26 e = outcome check_be94c747ad50_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_be94c747ad50_26.context = .yes ∧ e.party check_be94c747ad50_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be94c747ad50_26.action = .yes ∧ qualification check_be94c747ad50_26 e = .yes :=
  review_iff check_be94c747ad50_26 e
example : tests check_be94c747ad50_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第三十九条（节选）　违反本条例应当承担法律责任的其他行为，依照《中华人民共和国气象法》、国务院《气象灾害防御条例》等有关法律、法规执行。
适用语境与履行义务
-/
def check_be94c747ad50_39 : Rule :=
  ⟨"违反本条例", "违反本条例", "", "承担法律责任的其他行为，依照《中华人民共和国气象法》、国务院《气象灾害防御条例》等有关法律、法规执行", .duty⟩
theorem rule_be94c747ad50_39 (e : Evidence) :
    review check_be94c747ad50_39 e = outcome check_be94c747ad50_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_be94c747ad50_39.context = .yes ∧ e.party check_be94c747ad50_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be94c747ad50_39.action = .yes ∧ qualification check_be94c747ad50_39 e = .yes :=
  review_iff check_be94c747ad50_39 e
example : tests check_be94c747ad50_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第十三条（节选）　计划部门在审批利用河道岸线的建设项目时，应当事先征求河道主管机关的意见。
限定方式与履行义务
-/
def check_4345d7e6c99b_13 : Rule :=
  ⟨"计划部门在审批利用河道岸线的建设项目时", "计划部门在审批利用河道岸线的建设项目时", "事先", "征求河道主管机关的意见", .duty⟩
theorem rule_4345d7e6c99b_13 (e : Evidence) :
    review check_4345d7e6c99b_13 e = outcome check_4345d7e6c99b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_4345d7e6c99b_13.context = .yes ∧ e.party check_4345d7e6c99b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4345d7e6c99b_13.action = .yes ∧ qualification check_4345d7e6c99b_13 e = .yes :=
  review_iff check_4345d7e6c99b_13 e
example : tests check_4345d7e6c99b_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第三条（节选）　法治宣传教育应当以习近平新时代中国特色社会主义思想为指导，全面贯彻习近平法治思想，完整准确贯彻新时代党的治疆方略，牢牢扭住社会稳定和长治久安总目标，坚持法治宣传与道德教育、法治实践相结合，坚持统一规划、分类实施，全面普及、突出重点，创新形式、注重实效的原则。
适用语境与履行义务
-/
def check_ac328a986f09_3 : Rule :=
  ⟨"法治宣传教育", "法治宣传教育", "", "以习近平新时代中国特色社会主义思想为指导，全面贯彻习近平法治思想，完整准确贯彻新时代党的治疆方略，牢牢扭住社会稳定和长治久安总目标，坚持法治宣传与道德教育、法治实践相结合，坚持统一规划、分类实施，全面普及、突出重点，创新形式、注重实效的原则", .duty⟩
theorem rule_ac328a986f09_3 (e : Evidence) :
    review check_ac328a986f09_3 e = outcome check_ac328a986f09_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac328a986f09_3.context = .yes ∧ e.party check_ac328a986f09_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac328a986f09_3.action = .yes ∧ qualification check_ac328a986f09_3 e = .yes :=
  review_iff check_ac328a986f09_3 e
example : tests check_ac328a986f09_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第六条（节选）　自治区应当将法治宣传教育纳入国民教育、干部教育、社会教育体系，重点开展以青少年为主的学校法治教育，以领导干部为主的国家工作人员法治教育，以农村、社区基层干部为主的村（居）民法治教育。
适用语境与履行义务
-/
def check_ac328a986f09_6 : Rule :=
  ⟨"自治区", "自治区", "", "将法治宣传教育纳入国民教育、干部教育、社会教育体系，重点开展以青少年为主的学校法治教育，以领导干部为主的国家工作人员法治教育，以农村、社区基层干部为主的村（居）民法治教育", .duty⟩
theorem rule_ac328a986f09_6 (e : Evidence) :
    review check_ac328a986f09_6 e = outcome check_ac328a986f09_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac328a986f09_6.context = .yes ∧ e.party check_ac328a986f09_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac328a986f09_6.action = .yes ∧ qualification check_ac328a986f09_6 e = .yes :=
  review_iff check_ac328a986f09_6 e
example : tests check_ac328a986f09_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
原文节选
第十五条（节选）　法官、检察官、行政执法人员、行政复议工作人员和法律服务人员应当在办理案件或者提供法律服务过程中，就所涉及的法律问题向有关单位和个人释法说理，宣传法律知识。
适用语境与履行义务
-/
def check_ac328a986f09_15 : Rule :=
  ⟨"法官、检察官、行政执法人员、行政复议工作人员和法律服务人员", "法官、检察官、行政执法人员、行政复议工作人员和法律服务人员", "", "在办理案件或者提供法律服务过程中，就所涉及的法律问题向有关单位和个人释法说理，宣传法律知识", .duty⟩
theorem rule_ac328a986f09_15 (e : Evidence) :
    review check_ac328a986f09_15 e = outcome check_ac328a986f09_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac328a986f09_15.context = .yes ∧ e.party check_ac328a986f09_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac328a986f09_15.action = .yes ∧ qualification check_ac328a986f09_15 e = .yes :=
  review_iff check_ac328a986f09_15 e
example : tests check_ac328a986f09_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第七条（节选）　工会、共青团、妇联等人民团体和用人单位、学校应当协助做好流动人口服务管理相关工作。
适用语境与履行义务
-/
def check_d4995dd07292_7 : Rule :=
  ⟨"工会、共青团、妇联等人民团体和用人单位、学校", "工会、共青团、妇联等人民团体和用人单位、学校", "", "协助做好流动人口服务管理相关工作", .duty⟩
theorem rule_d4995dd07292_7 (e : Evidence) :
    review check_d4995dd07292_7 e = outcome check_d4995dd07292_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4995dd07292_7.context = .yes ∧ e.party check_d4995dd07292_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4995dd07292_7.action = .yes ∧ qualification check_d4995dd07292_7 e = .yes :=
  review_iff check_d4995dd07292_7 e
example : tests check_d4995dd07292_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第十三条（节选）　流动人口在接受信息采集时，应当提供真实、准确、完整的信息。
适用语境与履行义务
-/
def check_d4995dd07292_13 : Rule :=
  ⟨"流动人口在接受信息采集时", "流动人口在接受信息采集时", "", "提供真实、准确、完整的信息", .duty⟩
theorem rule_d4995dd07292_13 (e : Evidence) :
    review check_d4995dd07292_13 e = outcome check_d4995dd07292_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4995dd07292_13.context = .yes ∧ e.party check_d4995dd07292_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4995dd07292_13.action = .yes ∧ qualification check_d4995dd07292_13 e = .yes :=
  review_iff check_d4995dd07292_13 e
example : tests check_d4995dd07292_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第十四条（节选）　任何单位和个人不得违规查询、公开、使用流动人口信息。
适用语境与禁止行为
-/
def check_d4995dd07292_14 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "违规查询、公开、使用流动人口信息", .ban⟩
theorem rule_d4995dd07292_14 (e : Evidence) :
    review check_d4995dd07292_14 e = outcome check_d4995dd07292_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4995dd07292_14.context = .yes ∧ e.party check_d4995dd07292_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4995dd07292_14.action = .yes ∧ qualification check_d4995dd07292_14 e = .yes :=
  review_iff check_d4995dd07292_14 e
example : tests check_d4995dd07292_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第二十七条（节选）　流动人口可以依法参加居住地人民代表大会选举、基层群众性自治组织选举和企业职工（代表）大会选举等，参与居住地经济社会事务的管理，参加居住地劳动模范、先进工作者等的评选。
适用语境与选择办理
-/
def check_d4995dd07292_27 : Rule :=
  ⟨"流动人口", "流动人口", "", "依法参加居住地人民代表大会选举、基层群众性自治组织选举和企业职工（代表）大会选举等，参与居住地经济社会事务的管理，参加居住地劳动模范、先进工作者等的评选", .choice⟩
theorem rule_d4995dd07292_27 (e : Evidence) :
    review check_d4995dd07292_27 e = outcome check_d4995dd07292_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4995dd07292_27.context = .yes ∧ e.party check_d4995dd07292_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4995dd07292_27.action = .yes ∧ qualification check_d4995dd07292_27 e = .yes :=
  review_iff check_d4995dd07292_27 e
example : tests check_d4995dd07292_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第三十五条（节选）　自治区人民政府应当推动部门之间、地区之间的信息共享，为流动人口及相关社会主体提供全面、优质、便捷、高效、一体化的信息服务。
适用语境与履行义务
-/
def check_d4995dd07292_35 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "推动部门之间、地区之间的信息共享，为流动人口及相关社会主体提供全面、优质、便捷、高效、一体化的信息服务", .duty⟩
theorem rule_d4995dd07292_35 (e : Evidence) :
    review check_d4995dd07292_35 e = outcome check_d4995dd07292_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4995dd07292_35.context = .yes ∧ e.party check_d4995dd07292_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4995dd07292_35.action = .yes ∧ qualification check_d4995dd07292_35 e = .yes :=
  review_iff check_d4995dd07292_35 e
example : tests check_d4995dd07292_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
原文节选
第四条（节选）　涉案财物价格认定应当遵循依法、公正、科学、效率的原则。
适用语境与履行义务
-/
def check_597bb242d9a8_4 : Rule :=
  ⟨"涉案财物价格认定", "涉案财物价格认定", "", "遵循依法、公正、科学、效率的原则", .duty⟩
theorem rule_597bb242d9a8_4 (e : Evidence) :
    review check_597bb242d9a8_4 e = outcome check_597bb242d9a8_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_597bb242d9a8_4.context = .yes ∧ e.party check_597bb242d9a8_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_597bb242d9a8_4.action = .yes ∧ qualification check_597bb242d9a8_4 e = .yes :=
  review_iff check_597bb242d9a8_4 e
example : tests check_597bb242d9a8_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
原文节选
第六条（节选）　价格认定机构和人员按照国家规定的权限，分级受理涉案财物价格认定事项，依法独立开展涉案财物价格认定工作，任何组织或者个人不得干涉。
适用语境与禁止行为
-/
def check_597bb242d9a8_6 : Rule :=
  ⟨"价格认定机构和人员按照国家规定的权限，分级受理涉案财物价格认定事项，依法独立开展涉案财物价格认定工作", "任何组织或者个人", "", "干涉", .ban⟩
theorem rule_597bb242d9a8_6 (e : Evidence) :
    review check_597bb242d9a8_6 e = outcome check_597bb242d9a8_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_597bb242d9a8_6.context = .yes ∧ e.party check_597bb242d9a8_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_597bb242d9a8_6.action = .yes ∧ qualification check_597bb242d9a8_6 e = .yes :=
  review_iff check_597bb242d9a8_6 e
example : tests check_597bb242d9a8_6 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
原文节选
第二十一条（节选）　价格认定结论书可以采用直接送达、邮寄送达等方式送达提出机关。
适用语境与选择办理
-/
def check_597bb242d9a8_21 : Rule :=
  ⟨"价格认定结论书", "价格认定结论书", "", "采用直接送达、邮寄送达等方式送达提出机关", .choice⟩
theorem rule_597bb242d9a8_21 (e : Evidence) :
    review check_597bb242d9a8_21 e = outcome check_597bb242d9a8_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_597bb242d9a8_21.context = .yes ∧ e.party check_597bb242d9a8_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_597bb242d9a8_21.action = .yes ∧ qualification check_597bb242d9a8_21 e = .yes :=
  review_iff check_597bb242d9a8_21 e
example : tests check_597bb242d9a8_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63
原文节选
第三条（节选）　在自治区行政区域内从事清真食品生产经营及其监督管理，必须遵守本条例。
适用语境与履行义务
-/
def check_570a15be391c_3 : Rule :=
  ⟨"在自治区行政区域内从事清真食品生产经营及其监督管理", "在自治区行政区域内从事清真食品生产经营及其监督管理", "", "遵守本条例", .duty⟩
theorem rule_570a15be391c_3 (e : Evidence) :
    review check_570a15be391c_3 e = outcome check_570a15be391c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_570a15be391c_3.context = .yes ∧ e.party check_570a15be391c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_570a15be391c_3.action = .yes ∧ qualification check_570a15be391c_3 e = .yes :=
  review_iff check_570a15be391c_3 e
example : tests check_570a15be391c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63
原文节选
第十二条（节选）　生产经营清真食品的企业和个体经营者，其字号、招牌和食品的名称、包装、广告不得含有食用清真食品饮食习惯的民族所禁忌的语言、文字、符号、图案及其组合。
适用语境与禁止行为
-/
def check_570a15be391c_12 : Rule :=
  ⟨"生产经营清真食品的企业和个体经营者", "其字号、招牌和食品的名称、包装、广告", "", "含有食用清真食品饮食习惯的民族所禁忌的语言、文字、符号、图案及其组合", .ban⟩
theorem rule_570a15be391c_12 (e : Evidence) :
    review check_570a15be391c_12 e = outcome check_570a15be391c_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_570a15be391c_12.context = .yes ∧ e.party check_570a15be391c_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_570a15be391c_12.action = .yes ∧ qualification check_570a15be391c_12 e = .yes :=
  review_iff check_570a15be391c_12 e
example : tests check_570a15be391c_12 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d713380182d63
原文节选
第十四条（节选）　生产经营清真食品的企业和个体经营者停业或者易业前，应当到原核发清真标志牌的部门交回清真标志牌。
适用语境与履行义务
-/
def check_570a15be391c_14 : Rule :=
  ⟨"生产经营清真食品的企业和个体经营者停业或者易业前", "生产经营清真食品的企业和个体经营者停业或者易业前", "", "到原核发清真标志牌的部门交回清真标志牌", .duty⟩
theorem rule_570a15be391c_14 (e : Evidence) :
    review check_570a15be391c_14 e = outcome check_570a15be391c_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_570a15be391c_14.context = .yes ∧ e.party check_570a15be391c_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_570a15be391c_14.action = .yes ∧ qualification check_570a15be391c_14 e = .yes :=
  review_iff check_570a15be391c_14 e
example : tests check_570a15be391c_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d8627a4012411
原文节选
第十一条（节选）　县级以上人民政府林业草原主管部门应当会同有关部门，根据本级国土空间规划和上一级湿地保护规划编制本行政区域湿地保护规划，报本级人民政府批准后实施。
适用语境与履行义务
-/
def check_a8a0ffc29d56_11 : Rule :=
  ⟨"县级以上人民政府林业草原主管部门", "县级以上人民政府林业草原主管部门", "", "会同有关部门，根据本级国土空间规划和上一级湿地保护规划编制本行政区域湿地保护规划，报本级人民政府批准后实施", .duty⟩
theorem rule_a8a0ffc29d56_11 (e : Evidence) :
    review check_a8a0ffc29d56_11 e = outcome check_a8a0ffc29d56_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8a0ffc29d56_11.context = .yes ∧ e.party check_a8a0ffc29d56_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8a0ffc29d56_11.action = .yes ∧ qualification check_a8a0ffc29d56_11 e = .yes :=
  review_iff check_a8a0ffc29d56_11 e
example : tests check_a8a0ffc29d56_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第八条（节选）　公民应当自觉参加本单位或者村民委员会、居民委员会组织的爱国卫生活动，维护公共场所卫生。
适用语境与履行义务
-/
def check_a50b22545b23_8 : Rule :=
  ⟨"公民", "公民", "", "自觉参加本单位或者村民委员会、居民委员会组织的爱国卫生活动，维护公共场所卫生", .duty⟩
theorem rule_a50b22545b23_8 (e : Evidence) :
    review check_a50b22545b23_8 e = outcome check_a50b22545b23_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_a50b22545b23_8.context = .yes ∧ e.party check_a50b22545b23_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a50b22545b23_8.action = .yes ∧ qualification check_a50b22545b23_8 e = .yes :=
  review_iff check_a50b22545b23_8 e
example : tests check_a50b22545b23_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第二十一条（节选）　农（集）贸市场应当建立健全环境卫生管理制度，实施农（集）贸市场标准化建设，做好功能分区和市场布局，设置符合卫生要求的公共厕所、垃圾收集容器和供排水等公共卫生设施，保持市场环境整洁有序。
适用语境与履行义务
-/
def check_a50b22545b23_21 : Rule :=
  ⟨"农（集）贸市场", "农（集）贸市场", "", "建立健全环境卫生管理制度，实施农（集）贸市场标准化建设，做好功能分区和市场布局，设置符合卫生要求的公共厕所、垃圾收集容器和供排水等公共卫生设施，保持市场环境整洁有序", .duty⟩
theorem rule_a50b22545b23_21 (e : Evidence) :
    review check_a50b22545b23_21 e = outcome check_a50b22545b23_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_a50b22545b23_21.context = .yes ∧ e.party check_a50b22545b23_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a50b22545b23_21.action = .yes ∧ qualification check_a50b22545b23_21 e = .yes :=
  review_iff check_a50b22545b23_21 e
example : tests check_a50b22545b23_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第三条（节选）　物业管理工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，弘扬社会主义核心价值观，促进各民族交往交流交融，构筑中华民族共有精神家园。
适用语境与履行义务
-/
def check_4ff48313a194_3 : Rule :=
  ⟨"物业管理工作", "物业管理工作", "", "坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，弘扬社会主义核心价值观，促进各民族交往交流交融，构筑中华民族共有精神家园", .duty⟩
theorem rule_4ff48313a194_3 (e : Evidence) :
    review check_4ff48313a194_3 e = outcome check_4ff48313a194_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ff48313a194_3.context = .yes ∧ e.party check_4ff48313a194_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ff48313a194_3.action = .yes ∧ qualification check_4ff48313a194_3 e = .yes :=
  review_iff check_4ff48313a194_3 e
example : tests check_4ff48313a194_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第十七条（节选）　物业服务用房的水、电、燃气、热力应当独立调控与计量。
适用语境与履行义务
-/
def check_4ff48313a194_17 : Rule :=
  ⟨"物业服务用房的水、电、燃气、热力", "物业服务用房的水、电、燃气、热力", "", "独立调控与计量", .duty⟩
theorem rule_4ff48313a194_17 (e : Evidence) :
    review check_4ff48313a194_17 e = outcome check_4ff48313a194_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ff48313a194_17.context = .yes ∧ e.party check_4ff48313a194_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ff48313a194_17.action = .yes ∧ qualification check_4ff48313a194_17 e = .yes :=
  review_iff check_4ff48313a194_17 e
example : tests check_4ff48313a194_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第二十一条（节选）　建设单位或者其委托的物业服务人应当将业主入住情况及时报送街道办事处、乡镇人民政府，相关信息应与物业所在地的县（市、区）人民政府住房城乡建设主管部门共享。
适用语境与履行义务
-/
def check_4ff48313a194_21 : Rule :=
  ⟨"建设单位或者其委托的物业服务人", "建设单位或者其委托的物业服务人", "", "将业主入住情况及时报送街道办事处、乡镇人民政府，相关信息应与物业所在地的县（市、区）人民政府住房城乡建设主管部门共享", .duty⟩
theorem rule_4ff48313a194_21 (e : Evidence) :
    review check_4ff48313a194_21 e = outcome check_4ff48313a194_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ff48313a194_21.context = .yes ∧ e.party check_4ff48313a194_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ff48313a194_21.action = .yes ∧ qualification check_4ff48313a194_21 e = .yes :=
  review_iff check_4ff48313a194_21 e
example : tests check_4ff48313a194_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第四十一条（节选）　新建物业出售前，建设单位应当与选聘的物业服务人订立书面的前期物业服务合同。
适用语境与履行义务
-/
def check_4ff48313a194_41 : Rule :=
  ⟨"新建物业出售前", "建设单位", "", "与选聘的物业服务人订立书面的前期物业服务合同", .duty⟩
theorem rule_4ff48313a194_41 (e : Evidence) :
    review check_4ff48313a194_41 e = outcome check_4ff48313a194_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ff48313a194_41.context = .yes ∧ e.party check_4ff48313a194_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ff48313a194_41.action = .yes ∧ qualification check_4ff48313a194_41 e = .yes :=
  review_iff check_4ff48313a194_41 e
example : tests check_4ff48313a194_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第四十二条（节选）　建设单位制定的临时管理规约，不得侵害房屋买受人的合法权益。
适用语境与禁止行为
-/
def check_4ff48313a194_42 : Rule :=
  ⟨"建设单位制定的临时管理规约", "建设单位制定的临时管理规约", "", "侵害房屋买受人的合法权益", .ban⟩
theorem rule_4ff48313a194_42 (e : Evidence) :
    review check_4ff48313a194_42 e = outcome check_4ff48313a194_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ff48313a194_42.context = .yes ∧ e.party check_4ff48313a194_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ff48313a194_42.action = .yes ∧ qualification check_4ff48313a194_42 e = .yes :=
  review_iff check_4ff48313a194_42 e
example : tests check_4ff48313a194_42 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第四十三条（节选）　建设单位与房屋买受人签订房屋买卖合同时，应当向房屋买受人明示物业管理区域、前期物业服务合同、临时管理规约等内容。
适用语境与履行义务
-/
def check_4ff48313a194_43 : Rule :=
  ⟨"建设单位与房屋买受人签订房屋买卖合同时", "建设单位与房屋买受人签订房屋买卖合同时", "", "向房屋买受人明示物业管理区域、前期物业服务合同、临时管理规约等内容", .duty⟩
theorem rule_4ff48313a194_43 (e : Evidence) :
    review check_4ff48313a194_43 e = outcome check_4ff48313a194_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ff48313a194_43.context = .yes ∧ e.party check_4ff48313a194_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ff48313a194_43.action = .yes ∧ qualification check_4ff48313a194_43 e = .yes :=
  review_iff check_4ff48313a194_43 e
example : tests check_4ff48313a194_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第四十八条（节选）　备案信息应当与物业所在地的街道办事处、乡镇人民政府共享。
适用语境与履行义务
-/
def check_4ff48313a194_48 : Rule :=
  ⟨"备案信息", "备案信息", "", "与物业所在地的街道办事处、乡镇人民政府共享", .duty⟩
theorem rule_4ff48313a194_48 (e : Evidence) :
    review check_4ff48313a194_48 e = outcome check_4ff48313a194_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ff48313a194_48.context = .yes ∧ e.party check_4ff48313a194_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ff48313a194_48.action = .yes ∧ qualification check_4ff48313a194_48 e = .yes :=
  review_iff check_4ff48313a194_48 e
example : tests check_4ff48313a194_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第七十条（节选）　利用业主共有部分进行经营以及公共收益的分配与使用情况，应当定期在物业管理区域内显著位置或者通过网络进行每年不少于二次公示。
适用语境与履行义务
-/
def check_4ff48313a194_70 : Rule :=
  ⟨"利用业主共有部分进行经营以及公共收益的分配与使用情况", "利用业主共有部分进行经营以及公共收益的分配与使用情况", "", "定期在物业管理区域内显著位置或者通过网络进行每年不少于二次公示", .duty⟩
theorem rule_4ff48313a194_70 (e : Evidence) :
    review check_4ff48313a194_70 e = outcome check_4ff48313a194_70.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ff48313a194_70.context = .yes ∧ e.party check_4ff48313a194_70.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ff48313a194_70.action = .yes ∧ qualification check_4ff48313a194_70 e = .yes :=
  review_iff check_4ff48313a194_70 e
example : tests check_4ff48313a194_70 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第七十五条（节选）　物业服务人及相关单位开展各项维护作业应当统筹施工时段，控制作业范围，提前公示作业安排，采取有效便民措施，最大限度减少对业主日常生活的影响。
适用语境与履行义务
-/
def check_4ff48313a194_75 : Rule :=
  ⟨"物业服务人及相关单位开展各项维护作业", "物业服务人及相关单位开展各项维护作业", "", "统筹施工时段，控制作业范围，提前公示作业安排，采取有效便民措施，最大限度减少对业主日常生活的影响", .duty⟩
theorem rule_4ff48313a194_75 (e : Evidence) :
    review check_4ff48313a194_75 e = outcome check_4ff48313a194_75.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ff48313a194_75.context = .yes ∧ e.party check_4ff48313a194_75.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ff48313a194_75.action = .yes ∧ qualification check_4ff48313a194_75 e = .yes :=
  review_iff check_4ff48313a194_75 e
example : tests check_4ff48313a194_75 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第七十八条（节选）　维修工程竣工验收后，申请使用人应当将住宅专项维修资金使用情况在物业管理区域内显著位置或者通过网络进行不少于七日的公告。
适用语境与履行义务
-/
def check_4ff48313a194_78 : Rule :=
  ⟨"维修工程竣工验收后", "申请使用人", "", "将住宅专项维修资金使用情况在物业管理区域内显著位置或者通过网络进行不少于七日的公告", .duty⟩
theorem rule_4ff48313a194_78 (e : Evidence) :
    review check_4ff48313a194_78 e = outcome check_4ff48313a194_78.mode true ↔ e.sameEvent = true ∧
    e.applies check_4ff48313a194_78.context = .yes ∧ e.party check_4ff48313a194_78.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4ff48313a194_78.action = .yes ∧ qualification check_4ff48313a194_78 e = .yes :=
  review_iff check_4ff48313a194_78 e
example : tests check_4ff48313a194_78 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
原文节选
第二十条（节选）　网络平台、报刊、广播、电视等公共媒体应当通过多种方式宣传玛纳斯非物质文化遗产。
适用语境与履行义务
-/
def check_f1681b35eb3d_20 : Rule :=
  ⟨"网络平台、报刊、广播、电视等公共媒体", "网络平台、报刊、广播、电视等公共媒体", "", "通过多种方式宣传玛纳斯非物质文化遗产", .duty⟩
theorem rule_f1681b35eb3d_20 (e : Evidence) :
    review check_f1681b35eb3d_20 e = outcome check_f1681b35eb3d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f1681b35eb3d_20.context = .yes ∧ e.party check_f1681b35eb3d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f1681b35eb3d_20.action = .yes ∧ qualification check_f1681b35eb3d_20 e = .yes :=
  review_iff check_f1681b35eb3d_20 e
example : tests check_f1681b35eb3d_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第四条（节选）　环境保护应当坚持保护优先、预防为主、综合治理、公众参与、损害担责的原则，推进绿色、循环、低碳发展，使经济社会发展与环境保护相协调。
适用语境与履行义务
-/
def check_b58c4cce1097_4 : Rule :=
  ⟨"环境保护", "环境保护", "", "坚持保护优先、预防为主、综合治理、公众参与、损害担责的原则，推进绿色、循环、低碳发展，使经济社会发展与环境保护相协调", .duty⟩
theorem rule_b58c4cce1097_4 (e : Evidence) :
    review check_b58c4cce1097_4 e = outcome check_b58c4cce1097_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_b58c4cce1097_4.context = .yes ∧ e.party check_b58c4cce1097_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b58c4cce1097_4.action = .yes ∧ qualification check_b58c4cce1097_4 e = .yes :=
  review_iff check_b58c4cce1097_4 e
example : tests check_b58c4cce1097_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第十条（节选）　自治区人民政府环境保护主管部门每年应当发布环境状况公报。
适用语境与履行义务
-/
def check_b58c4cce1097_10 : Rule :=
  ⟨"自治区人民政府环境保护主管部门每年", "自治区人民政府环境保护主管部门每年", "", "发布环境状况公报", .duty⟩
theorem rule_b58c4cce1097_10 (e : Evidence) :
    review check_b58c4cce1097_10 e = outcome check_b58c4cce1097_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_b58c4cce1097_10.context = .yes ∧ e.party check_b58c4cce1097_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b58c4cce1097_10.action = .yes ∧ qualification check_b58c4cce1097_10 e = .yes :=
  review_iff check_b58c4cce1097_10 e
example : tests check_b58c4cce1097_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第十九条（节选）　自治区人民政府应当组织环境保护主管部门和其他负有环境保护监督管理职责部门，健全生态环境监测网络体系，建立监测数据共享机制。
适用语境与履行义务
-/
def check_b58c4cce1097_19 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "组织环境保护主管部门和其他负有环境保护监督管理职责部门，健全生态环境监测网络体系，建立监测数据共享机制", .duty⟩
theorem rule_b58c4cce1097_19 (e : Evidence) :
    review check_b58c4cce1097_19 e = outcome check_b58c4cce1097_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b58c4cce1097_19.context = .yes ∧ e.party check_b58c4cce1097_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b58c4cce1097_19.action = .yes ∧ qualification check_b58c4cce1097_19 e = .yes :=
  review_iff check_b58c4cce1097_19 e
example : tests check_b58c4cce1097_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第二十二条（节选）　建设单位对水利、交通、电力、化工、冶金、轻工、核与辐射和矿产资源开发等施工周期长、生态环境影响大的建设项目，以及环境影响评价批复文件要求开展环境监理的建设项目，应当自行或者委托具备相应技术条件的机构依法实施环境监理。
适用语境与履行义务
-/
def check_b58c4cce1097_22 : Rule :=
  ⟨"建设单位对水利、交通、电力、化工、冶金、轻工、核与辐射和矿产资源开发等施工周期长、生态环境影响大的建设项目，以及环境影响评价批复文件要求开展环境监理的建设项目", "建设单位对水利、交通、电力、化工、冶金、轻工、核与辐射和矿产资源开发等施工周期长、生态环境影响大的建设项目，以及环境影响评价批复文件要求开展环境监理的建设项目", "", "自行或者委托具备相应技术条件的机构依法实施环境监理", .duty⟩
theorem rule_b58c4cce1097_22 (e : Evidence) :
    review check_b58c4cce1097_22 e = outcome check_b58c4cce1097_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b58c4cce1097_22.context = .yes ∧ e.party check_b58c4cce1097_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b58c4cce1097_22.action = .yes ∧ qualification check_b58c4cce1097_22 e = .yes :=
  review_iff check_b58c4cce1097_22 e
example : tests check_b58c4cce1097_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第三十九条（节选）　开发建设各类工业园区应当编制园区总体规划，科学合理确定园区定位、空间布局，优化资源配置，集聚发展工业企业，实行清洁生产，实现资源高效利用和循环使用。
适用语境与履行义务
-/
def check_b58c4cce1097_39 : Rule :=
  ⟨"开发建设各类工业园区", "开发建设各类工业园区", "", "编制园区总体规划，科学合理确定园区定位、空间布局，优化资源配置，集聚发展工业企业，实行清洁生产，实现资源高效利用和循环使用", .duty⟩
theorem rule_b58c4cce1097_39 (e : Evidence) :
    review check_b58c4cce1097_39 e = outcome check_b58c4cce1097_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_b58c4cce1097_39.context = .yes ∧ e.party check_b58c4cce1097_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b58c4cce1097_39.action = .yes ∧ qualification check_b58c4cce1097_39 e = .yes :=
  review_iff check_b58c4cce1097_39 e
example : tests check_b58c4cce1097_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第四十九条（节选）　中考、高考期间，在居民区和考点周围不得从事产生或者可能产生噪声污染的活动。
适用语境与禁止行为
-/
def check_b58c4cce1097_49 : Rule :=
  ⟨"中考、高考期间", "在居民区和考点周围", "", "从事产生或者可能产生噪声污染的活动", .ban⟩
theorem rule_b58c4cce1097_49 (e : Evidence) :
    review check_b58c4cce1097_49 e = outcome check_b58c4cce1097_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_b58c4cce1097_49.context = .yes ∧ e.party check_b58c4cce1097_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b58c4cce1097_49.action = .yes ∧ qualification check_b58c4cce1097_49 e = .yes :=
  review_iff check_b58c4cce1097_49 e
example : tests check_b58c4cce1097_49 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第五十条（节选）　建设项目的环境保护设施，应当与主体工程同时设计、同时施工、同时投入使用。
适用语境与履行义务
-/
def check_b58c4cce1097_50 : Rule :=
  ⟨"建设项目的环境保护设施", "建设项目的环境保护设施", "", "与主体工程同时设计、同时施工、同时投入使用", .duty⟩
theorem rule_b58c4cce1097_50 (e : Evidence) :
    review check_b58c4cce1097_50 e = outcome check_b58c4cce1097_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_b58c4cce1097_50.context = .yes ∧ e.party check_b58c4cce1097_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b58c4cce1097_50.action = .yes ∧ qualification check_b58c4cce1097_50 e = .yes :=
  review_iff check_b58c4cce1097_50 e
example : tests check_b58c4cce1097_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第二十一条（节选）　记录保存期限不得少于二年。
适用语境与禁止行为
-/
def check_fa1568400a61_21 : Rule :=
  ⟨"记录保存期限", "记录保存期限", "", "少于二年", .ban⟩
theorem rule_fa1568400a61_21 (e : Evidence) :
    review check_fa1568400a61_21 e = outcome check_fa1568400a61_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa1568400a61_21.context = .yes ∧ e.party check_fa1568400a61_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa1568400a61_21.action = .yes ∧ qualification check_fa1568400a61_21 e = .yes :=
  review_iff check_fa1568400a61_21 e
example : tests check_fa1568400a61_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第二十二条（节选）　处理情况记录保存期限不得少于二年。
适用语境与禁止行为
-/
def check_fa1568400a61_22 : Rule :=
  ⟨"处理情况记录保存期限", "处理情况记录保存期限", "", "少于二年", .ban⟩
theorem rule_fa1568400a61_22 (e : Evidence) :
    review check_fa1568400a61_22 e = outcome check_fa1568400a61_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_fa1568400a61_22.context = .yes ∧ e.party check_fa1568400a61_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fa1568400a61_22.action = .yes ∧ qualification check_fa1568400a61_22 e = .yes :=
  review_iff check_fa1568400a61_22 e
example : tests check_fa1568400a61_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第二条（节选）　凡在自治区境内进行矿产资源勘查、开采等矿业经济活动，应当遵守本条例。
适用语境与履行义务
-/
def check_262cd64c1084_2 : Rule :=
  ⟨"凡在自治区境内进行矿产资源勘查、开采等矿业经济活动", "凡在自治区境内进行矿产资源勘查、开采等矿业经济活动", "", "遵守本条例", .duty⟩
theorem rule_262cd64c1084_2 (e : Evidence) :
    review check_262cd64c1084_2 e = outcome check_262cd64c1084_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_262cd64c1084_2.context = .yes ∧ e.party check_262cd64c1084_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_262cd64c1084_2.action = .yes ∧ qualification check_262cd64c1084_2 e = .yes :=
  review_iff check_262cd64c1084_2 e
example : tests check_262cd64c1084_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第八条（节选）　自治区实行资源有偿开采制度，开采矿产资源应当按国家和自治区有关规定缴纳资源税和资源补偿费。
适用语境与履行义务
-/
def check_262cd64c1084_8 : Rule :=
  ⟨"自治区实行资源有偿开采制度", "开采矿产资源", "", "按国家和自治区有关规定缴纳资源税和资源补偿费", .duty⟩
theorem rule_262cd64c1084_8 (e : Evidence) :
    review check_262cd64c1084_8 e = outcome check_262cd64c1084_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_262cd64c1084_8.context = .yes ∧ e.party check_262cd64c1084_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_262cd64c1084_8.action = .yes ∧ qualification check_262cd64c1084_8 e = .yes :=
  review_iff check_262cd64c1084_8 e
example : tests check_262cd64c1084_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第十九条（节选）　探矿权人和采矿权人应当按照国家和自治区有关规定，填报矿产储量表，进行储量登记。
适用语境与履行义务
-/
def check_262cd64c1084_19 : Rule :=
  ⟨"探矿权人和采矿权人", "探矿权人和采矿权人", "", "按照国家和自治区有关规定，填报矿产储量表，进行储量登记", .duty⟩
theorem rule_262cd64c1084_19 (e : Evidence) :
    review check_262cd64c1084_19 e = outcome check_262cd64c1084_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_262cd64c1084_19.context = .yes ∧ e.party check_262cd64c1084_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_262cd64c1084_19.action = .yes ∧ qualification check_262cd64c1084_19 e = .yes :=
  review_iff check_262cd64c1084_19 e
example : tests check_262cd64c1084_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第二十三条（节选）　审批采矿权应当遵守国家和自治区矿产资源开发规划。
适用语境与履行义务
-/
def check_262cd64c1084_23 : Rule :=
  ⟨"审批采矿权", "审批采矿权", "", "遵守国家和自治区矿产资源开发规划", .duty⟩
theorem rule_262cd64c1084_23 (e : Evidence) :
    review check_262cd64c1084_23 e = outcome check_262cd64c1084_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_262cd64c1084_23.context = .yes ∧ e.party check_262cd64c1084_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_262cd64c1084_23.action = .yes ∧ qualification check_262cd64c1084_23 e = .yes :=
  review_iff check_262cd64c1084_23 e
example : tests check_262cd64c1084_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第三十三条（节选）　有关主管部门组织矿山建设施工验收时，应当有同级地质矿产主管部门参加并对资源综合利用和矿山地质环境保护情况签署意见。
适用语境与履行义务
-/
def check_262cd64c1084_33 : Rule :=
  ⟨"有关主管部门组织矿山建设施工验收时", "有关主管部门组织矿山建设施工验收时", "", "有同级地质矿产主管部门参加并对资源综合利用和矿山地质环境保护情况签署意见", .duty⟩
theorem rule_262cd64c1084_33 (e : Evidence) :
    review check_262cd64c1084_33 e = outcome check_262cd64c1084_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_262cd64c1084_33.context = .yes ∧ e.party check_262cd64c1084_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_262cd64c1084_33.action = .yes ∧ qualification check_262cd64c1084_33 e = .yes :=
  review_iff check_262cd64c1084_33 e
example : tests check_262cd64c1084_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第四十八条（节选）　违反本条例规定颁发的勘查许可证、采矿许可证，上级人民政府地质矿产主管部门有权予以撤销。
适用语境与行使权利
-/
def check_262cd64c1084_48 : Rule :=
  ⟨"违反本条例规定颁发的勘查许可证、采矿许可证", "上级人民政府地质矿产主管部门", "", "予以撤销", .right⟩
theorem rule_262cd64c1084_48 (e : Evidence) :
    review check_262cd64c1084_48 e = outcome check_262cd64c1084_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_262cd64c1084_48.context = .yes ∧ e.party check_262cd64c1084_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_262cd64c1084_48.action = .yes ∧ qualification check_262cd64c1084_48 e = .yes :=
  review_iff check_262cd64c1084_48 e
example : tests check_262cd64c1084_48 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第四条（节选）　社会信用体系建设应当遵循统筹规划、政府推动、社会共建、信息共享、权益保护、奖惩结合的原则。
适用语境与履行义务
-/
def check_e1a22fb29741_4 : Rule :=
  ⟨"社会信用体系建设", "社会信用体系建设", "", "遵循统筹规划、政府推动、社会共建、信息共享、权益保护、奖惩结合的原则", .duty⟩
theorem rule_e1a22fb29741_4 (e : Evidence) :
    review check_e1a22fb29741_4 e = outcome check_e1a22fb29741_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1a22fb29741_4.context = .yes ∧ e.party check_e1a22fb29741_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1a22fb29741_4.action = .yes ∧ qualification check_e1a22fb29741_4 e = .yes :=
  review_iff check_e1a22fb29741_4 e
example : tests check_e1a22fb29741_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第七条（节选）　自治区人民政府发展和改革部门应当加强自治区信用信息共享平台建设和应用，整合社会信用信息资源，建立跨部门、跨领域、跨地区的社会信用信息共享应用机制，推动信用信息共享平台与金融信用信息基础数据库合作开放，与政务服务平台、企业信用信息公示系统以及其他重要业务应用系统实现互联互通、信息共享。
适用语境与履行义务
-/
def check_e1a22fb29741_7 : Rule :=
  ⟨"自治区人民政府发展和改革部门", "自治区人民政府发展和改革部门", "", "加强自治区信用信息共享平台建设和应用，整合社会信用信息资源，建立跨部门、跨领域、跨地区的社会信用信息共享应用机制，推动信用信息共享平台与金融信用信息基础数据库合作开放，与政务服务平台、企业信用信息公示系统以及其他重要业务应用系统实现互联互通、信息共享", .duty⟩
theorem rule_e1a22fb29741_7 (e : Evidence) :
    review check_e1a22fb29741_7 e = outcome check_e1a22fb29741_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1a22fb29741_7.context = .yes ∧ e.party check_e1a22fb29741_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1a22fb29741_7.action = .yes ∧ qualification check_e1a22fb29741_7 e = .yes :=
  review_iff check_e1a22fb29741_7 e
example : tests check_e1a22fb29741_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第十一条（节选）　各级人民政府及有关部门应当建立健全经营主体信用管理制度，加强安全生产、产品质量、商贸流通、金融、税务、工程建设、交通运输、电子商务、中介服务等领域的商务诚信建设。
适用语境与履行义务
-/
def check_e1a22fb29741_11 : Rule :=
  ⟨"各级人民政府及有关部门", "各级人民政府及有关部门", "", "建立健全经营主体信用管理制度，加强安全生产、产品质量、商贸流通、金融、税务、工程建设、交通运输、电子商务、中介服务等领域的商务诚信建设", .duty⟩
theorem rule_e1a22fb29741_11 (e : Evidence) :
    review check_e1a22fb29741_11 e = outcome check_e1a22fb29741_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1a22fb29741_11.context = .yes ∧ e.party check_e1a22fb29741_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1a22fb29741_11.action = .yes ∧ qualification check_e1a22fb29741_11 e = .yes :=
  review_iff check_e1a22fb29741_11 e
example : tests check_e1a22fb29741_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第二十三条（节选）　提供非公共信用信息应当对其合法性、真实性、准确性负责。
适用语境与履行义务
-/
def check_e1a22fb29741_23 : Rule :=
  ⟨"提供非公共信用信息", "提供非公共信用信息", "", "对其合法性、真实性、准确性负责", .duty⟩
theorem rule_e1a22fb29741_23 (e : Evidence) :
    review check_e1a22fb29741_23 e = outcome check_e1a22fb29741_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1a22fb29741_23.context = .yes ∧ e.party check_e1a22fb29741_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1a22fb29741_23.action = .yes ∧ qualification check_e1a22fb29741_23 e = .yes :=
  review_iff check_e1a22fb29741_23 e
example : tests check_e1a22fb29741_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第二十五条（节选）　非公共信用信息的公示、共享、查询可以通过信用主体主动公开、授权查询或者约定的其他方式进行。
适用语境与选择办理
-/
def check_e1a22fb29741_25 : Rule :=
  ⟨"非公共信用信息的公示、共享、查询", "非公共信用信息的公示、共享、查询", "", "通过信用主体主动公开、授权查询或者约定的其他方式进行", .choice⟩
theorem rule_e1a22fb29741_25 (e : Evidence) :
    review check_e1a22fb29741_25 e = outcome check_e1a22fb29741_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1a22fb29741_25.context = .yes ∧ e.party check_e1a22fb29741_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1a22fb29741_25.action = .yes ∧ qualification check_e1a22fb29741_25 e = .yes :=
  review_iff check_e1a22fb29741_25 e
example : tests check_e1a22fb29741_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第三十四条（节选）　实施守信激励措施，应当与信用主体的守信行为、社会贡献程度相当。
适用语境与履行义务
-/
def check_e1a22fb29741_34 : Rule :=
  ⟨"实施守信激励措施", "实施守信激励措施", "", "与信用主体的守信行为、社会贡献程度相当", .duty⟩
theorem rule_e1a22fb29741_34 (e : Evidence) :
    review check_e1a22fb29741_34 e = outcome check_e1a22fb29741_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1a22fb29741_34.context = .yes ∧ e.party check_e1a22fb29741_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1a22fb29741_34.action = .yes ∧ qualification check_e1a22fb29741_34 e = .yes :=
  review_iff check_e1a22fb29741_34 e
example : tests check_e1a22fb29741_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第四十三条（节选）　任何向信用主体提供服务的组织和个人，不得将该服务与信用信息采集相捆绑，强迫或者变相强迫信用主体提供与该服务无关的信用信息。
适用语境与禁止行为
-/
def check_e1a22fb29741_43 : Rule :=
  ⟨"任何向信用主体提供服务的组织和个人", "任何向信用主体提供服务的组织和个人", "", "将该服务与信用信息采集相捆绑，强迫或者变相强迫信用主体提供与该服务无关的信用信息", .ban⟩
theorem rule_e1a22fb29741_43 (e : Evidence) :
    review check_e1a22fb29741_43 e = outcome check_e1a22fb29741_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1a22fb29741_43.context = .yes ∧ e.party check_e1a22fb29741_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1a22fb29741_43.action = .yes ∧ qualification check_e1a22fb29741_43 e = .yes :=
  review_iff check_e1a22fb29741_43 e
example : tests check_e1a22fb29741_43 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第三条（节选）　社会科学普及应当以习近平新时代中国特色社会主义思想为指导，巩固马克思主义在意识形态领域的指导地位，巩固各族人民团结奋斗的思想基础，完整准确贯彻新时代党的治疆方略，牢牢扭住社会稳定和长治久安总目标，推进文化润疆工程。
适用语境与履行义务
-/
def check_2908167ed3f8_3 : Rule :=
  ⟨"社会科学普及", "社会科学普及", "", "以习近平新时代中国特色社会主义思想为指导，巩固马克思主义在意识形态领域的指导地位，巩固各族人民团结奋斗的思想基础，完整准确贯彻新时代党的治疆方略，牢牢扭住社会稳定和长治久安总目标，推进文化润疆工程", .duty⟩
theorem rule_2908167ed3f8_3 (e : Evidence) :
    review check_2908167ed3f8_3 e = outcome check_2908167ed3f8_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_2908167ed3f8_3.context = .yes ∧ e.party check_2908167ed3f8_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2908167ed3f8_3.action = .yes ∧ qualification check_2908167ed3f8_3 e = .yes :=
  review_iff check_2908167ed3f8_3 e
example : tests check_2908167ed3f8_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第十条（节选）　社会科学普及工作应当坚持正确政治方向、秉持严谨科学态度，反对和抵制伪科学、封建迷信、宗教极端主义和邪教，维护意识形态领域安全。
适用语境与履行义务
-/
def check_2908167ed3f8_10 : Rule :=
  ⟨"社会科学普及工作", "社会科学普及工作", "", "坚持正确政治方向、秉持严谨科学态度，反对和抵制伪科学、封建迷信、宗教极端主义和邪教，维护意识形态领域安全", .duty⟩
theorem rule_2908167ed3f8_10 (e : Evidence) :
    review check_2908167ed3f8_10 e = outcome check_2908167ed3f8_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_2908167ed3f8_10.context = .yes ∧ e.party check_2908167ed3f8_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2908167ed3f8_10.action = .yes ∧ qualification check_2908167ed3f8_10 e = .yes :=
  review_iff check_2908167ed3f8_10 e
example : tests check_2908167ed3f8_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第十七条（节选）　村民委员会、居民委员会（社区）应当结合实际，利用当地的教育、科技、文化和旅游等资源，开展民族团结进步、遵纪守法、去极端化、环境保护、勤俭节约、文明健康、公民道德、家庭美德、移风易俗、破除封建迷信、反邪教等内容的社会科学普及活动。
适用语境与履行义务
-/
def check_2908167ed3f8_17 : Rule :=
  ⟨"村民委员会、居民委员会（社区）", "村民委员会、居民委员会（社区）", "", "结合实际，利用当地的教育、科技、文化和旅游等资源，开展民族团结进步、遵纪守法、去极端化、环境保护、勤俭节约、文明健康、公民道德、家庭美德、移风易俗、破除封建迷信、反邪教等内容的社会科学普及活动", .duty⟩
theorem rule_2908167ed3f8_17 (e : Evidence) :
    review check_2908167ed3f8_17 e = outcome check_2908167ed3f8_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_2908167ed3f8_17.context = .yes ∧ e.party check_2908167ed3f8_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2908167ed3f8_17.action = .yes ∧ qualification check_2908167ed3f8_17 e = .yes :=
  review_iff check_2908167ed3f8_17 e
example : tests check_2908167ed3f8_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第十九条（节选）　企业应当结合各自文化建设的实际，将社会科学知识作为职工教育培训内容，开展以职业道德、安全生产、绿色低碳和心理健康为重点的社会科学普及活动。
适用语境与履行义务
-/
def check_2908167ed3f8_19 : Rule :=
  ⟨"企业", "企业", "", "结合各自文化建设的实际，将社会科学知识作为职工教育培训内容，开展以职业道德、安全生产、绿色低碳和心理健康为重点的社会科学普及活动", .duty⟩
theorem rule_2908167ed3f8_19 (e : Evidence) :
    review check_2908167ed3f8_19 e = outcome check_2908167ed3f8_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2908167ed3f8_19.context = .yes ∧ e.party check_2908167ed3f8_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2908167ed3f8_19.action = .yes ∧ qualification check_2908167ed3f8_19 e = .yes :=
  review_iff check_2908167ed3f8_19 e
example : tests check_2908167ed3f8_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第二十五条（节选）　社会科学普及基地应当充分发挥示范和辐射作用，结合自身特点，通过举办讲座、培训、竞赛、咨询等多种形式普及社会科学知识。
适用语境与履行义务
-/
def check_2908167ed3f8_25 : Rule :=
  ⟨"社会科学普及基地", "社会科学普及基地", "", "充分发挥示范和辐射作用，结合自身特点，通过举办讲座、培训、竞赛、咨询等多种形式普及社会科学知识", .duty⟩
theorem rule_2908167ed3f8_25 (e : Evidence) :
    review check_2908167ed3f8_25 e = outcome check_2908167ed3f8_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_2908167ed3f8_25.context = .yes ∧ e.party check_2908167ed3f8_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2908167ed3f8_25.action = .yes ∧ qualification check_2908167ed3f8_25 e = .yes :=
  review_iff check_2908167ed3f8_25 e
example : tests check_2908167ed3f8_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第二十六条（节选）　社会科学工作者应当结合本职工作和自身专长，参与社会科学普及活动，积极参与有关志愿服务活动。
适用语境与履行义务
-/
def check_2908167ed3f8_26 : Rule :=
  ⟨"社会科学工作者", "社会科学工作者", "", "结合本职工作和自身专长，参与社会科学普及活动，积极参与有关志愿服务活动", .duty⟩
theorem rule_2908167ed3f8_26 (e : Evidence) :
    review check_2908167ed3f8_26 e = outcome check_2908167ed3f8_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_2908167ed3f8_26.context = .yes ∧ e.party check_2908167ed3f8_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2908167ed3f8_26.action = .yes ∧ qualification check_2908167ed3f8_26 e = .yes :=
  review_iff check_2908167ed3f8_26 e
example : tests check_2908167ed3f8_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第二十七条（节选）　公民应当积极参加社会科学普及活动，构建共建共享、人人参与、人人受益的社会科学普及新格局。
适用语境与履行义务
-/
def check_2908167ed3f8_27 : Rule :=
  ⟨"公民", "公民", "", "积极参加社会科学普及活动，构建共建共享、人人参与、人人受益的社会科学普及新格局", .duty⟩
theorem rule_2908167ed3f8_27 (e : Evidence) :
    review check_2908167ed3f8_27 e = outcome check_2908167ed3f8_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_2908167ed3f8_27.context = .yes ∧ e.party check_2908167ed3f8_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2908167ed3f8_27.action = .yes ∧ qualification check_2908167ed3f8_27 e = .yes :=
  review_iff check_2908167ed3f8_27 e
example : tests check_2908167ed3f8_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第五条（节选）　科协应当加强对科学技术工作者的思想政治引领，服务科学技术工作者、服务创新驱动发展、服务提高全民科学素质、服务党和政府科学决策，自觉履行高水平科技自立自强的使命担当，促进科学技术的繁荣与发展、促进科学技术的普及与推广，推动形成新质生产力，助力中国式现代化的新疆实践。
适用语境与履行义务
-/
def check_ea2f880d44ee_5 : Rule :=
  ⟨"科协", "科协", "", "加强对科学技术工作者的思想政治引领，服务科学技术工作者、服务创新驱动发展、服务提高全民科学素质、服务党和政府科学决策，自觉履行高水平科技自立自强的使命担当，促进科学技术的繁荣与发展、促进科学技术的普及与推广，推动形成新质生产力，助力中国式现代化的新疆实践", .duty⟩
theorem rule_ea2f880d44ee_5 (e : Evidence) :
    review check_ea2f880d44ee_5 e = outcome check_ea2f880d44ee_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea2f880d44ee_5.context = .yes ∧ e.party check_ea2f880d44ee_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea2f880d44ee_5.action = .yes ∧ qualification check_ea2f880d44ee_5 e = .yes :=
  review_iff check_ea2f880d44ee_5 e
example : tests check_ea2f880d44ee_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第十一条（节选）　科协应当弘扬科学精神和科学家精神，遵守学术和科技伦理规范，促进学术道德建设和学风建设，营造良好科技创新环境。
适用语境与履行义务
-/
def check_ea2f880d44ee_11 : Rule :=
  ⟨"科协", "科协", "", "弘扬科学精神和科学家精神，遵守学术和科技伦理规范，促进学术道德建设和学风建设，营造良好科技创新环境", .duty⟩
theorem rule_ea2f880d44ee_11 (e : Evidence) :
    review check_ea2f880d44ee_11 e = outcome check_ea2f880d44ee_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea2f880d44ee_11.context = .yes ∧ e.party check_ea2f880d44ee_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea2f880d44ee_11.action = .yes ∧ qualification check_ea2f880d44ee_11 e = .yes :=
  review_iff check_ea2f880d44ee_11 e
example : tests check_ea2f880d44ee_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第十四条（节选）　科协应当发挥所属学会、协会、研究会和科学技术工作者的作用，搭建科学技术工作者对外交流平台，加强同国内、国际科学技术组织、学术团体和科学技术工作者建立合作关系，推动国内、国际民间学术交流和科学技术合作。
适用语境与履行义务
-/
def check_ea2f880d44ee_14 : Rule :=
  ⟨"科协", "科协", "", "发挥所属学会、协会、研究会和科学技术工作者的作用，搭建科学技术工作者对外交流平台，加强同国内、国际科学技术组织、学术团体和科学技术工作者建立合作关系，推动国内、国际民间学术交流和科学技术合作", .duty⟩
theorem rule_ea2f880d44ee_14 (e : Evidence) :
    review check_ea2f880d44ee_14 e = outcome check_ea2f880d44ee_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea2f880d44ee_14.context = .yes ∧ e.party check_ea2f880d44ee_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea2f880d44ee_14.action = .yes ∧ qualification check_ea2f880d44ee_14 e = .yes :=
  review_iff check_ea2f880d44ee_14 e
example : tests check_ea2f880d44ee_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第十八条（节选）　科协应当推动现代科技场馆体系建设，培育科普教育基地，加强科学技术普及供给体系建设。
适用语境与履行义务
-/
def check_ea2f880d44ee_18 : Rule :=
  ⟨"科协", "科协", "", "推动现代科技场馆体系建设，培育科普教育基地，加强科学技术普及供给体系建设", .duty⟩
theorem rule_ea2f880d44ee_18 (e : Evidence) :
    review check_ea2f880d44ee_18 e = outcome check_ea2f880d44ee_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea2f880d44ee_18.context = .yes ∧ e.party check_ea2f880d44ee_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea2f880d44ee_18.action = .yes ∧ qualification check_ea2f880d44ee_18 e = .yes :=
  review_iff check_ea2f880d44ee_18 e
example : tests check_ea2f880d44ee_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第二十五条（节选）　科协应当对民营企业、民间机构科学技术人才优先提供政策支持和服务保障。
适用语境与履行义务
-/
def check_ea2f880d44ee_25 : Rule :=
  ⟨"科协", "科协", "", "对民营企业、民间机构科学技术人才优先提供政策支持和服务保障", .duty⟩
theorem rule_ea2f880d44ee_25 (e : Evidence) :
    review check_ea2f880d44ee_25 e = outcome check_ea2f880d44ee_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea2f880d44ee_25.context = .yes ∧ e.party check_ea2f880d44ee_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea2f880d44ee_25.action = .yes ∧ qualification check_ea2f880d44ee_25 e = .yes :=
  review_iff check_ea2f880d44ee_25 e
example : tests check_ea2f880d44ee_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第二十八条（节选）　科协经费、资产和政府拨给的不动产等受法律保护，任何单位和个人不得侵占、挪用和任意调拨。
适用语境与禁止行为
-/
def check_ea2f880d44ee_28 : Rule :=
  ⟨"科协经费、资产和政府拨给的不动产等受法律保护", "任何单位和个人", "", "侵占、挪用和任意调拨", .ban⟩
theorem rule_ea2f880d44ee_28 (e : Evidence) :
    review check_ea2f880d44ee_28 e = outcome check_ea2f880d44ee_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea2f880d44ee_28.context = .yes ∧ e.party check_ea2f880d44ee_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea2f880d44ee_28.action = .yes ∧ qualification check_ea2f880d44ee_28 e = .yes :=
  review_iff check_ea2f880d44ee_28 e
example : tests check_ea2f880d44ee_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第四条（节选）　开展科普工作应当根据国家转变经济发展方式和提高自主创新能力的要求，适应自治区经济社会发展的需要，坚持政府主导、全民参与的原则，以基层为重点、因地制宜，根据不同对象的接受能力和需求，采取灵活多样的方式。
适用语境与履行义务
-/
def check_48693efb5448_4 : Rule :=
  ⟨"开展科普工作", "开展科普工作", "", "根据国家转变经济发展方式和提高自主创新能力的要求，适应自治区经济社会发展的需要，坚持政府主导、全民参与的原则，以基层为重点、因地制宜，根据不同对象的接受能力和需求，采取灵活多样的方式", .duty⟩
theorem rule_48693efb5448_4 (e : Evidence) :
    review check_48693efb5448_4 e = outcome check_48693efb5448_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_48693efb5448_4.context = .yes ∧ e.party check_48693efb5448_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48693efb5448_4.action = .yes ∧ qualification check_48693efb5448_4 e = .yes :=
  review_iff check_48693efb5448_4 e
example : tests check_48693efb5448_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第十二条（节选）　普及科学技术是全社会的共同责任，社会各界都应当积极组织参与和支持各类科普活动。
适用语境与履行义务
-/
def check_48693efb5448_12 : Rule :=
  ⟨"普及科学技术是全社会的共同责任", "社会各界都", "", "积极组织参与和支持各类科普活动", .duty⟩
theorem rule_48693efb5448_12 (e : Evidence) :
    review check_48693efb5448_12 e = outcome check_48693efb5448_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_48693efb5448_12.context = .yes ∧ e.party check_48693efb5448_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48693efb5448_12.action = .yes ∧ qualification check_48693efb5448_12 e = .yes :=
  review_iff check_48693efb5448_12 e
example : tests check_48693efb5448_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第四条（节选）　县级以上人民政府应当按照粮食安全党政同责的要求，承担保障本行政区域粮食安全的具体责任，将粮食安全保障工作纳入国民经济和社会发展规划，建立健全粮食安全生产、储备、市场供应、经费等保障机制，建设粮食产业集群，推动粮食生产、收购、储存、加工、销售一体化协调发展。
适用语境与履行义务
-/
def check_66cf3fe83bc4_4 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "按照粮食安全党政同责的要求，承担保障本行政区域粮食安全的具体责任，将粮食安全保障工作纳入国民经济和社会发展规划，建立健全粮食安全生产、储备、市场供应、经费等保障机制，建设粮食产业集群，推动粮食生产、收购、储存、加工、销售一体化协调发展", .duty⟩
theorem rule_66cf3fe83bc4_4 (e : Evidence) :
    review check_66cf3fe83bc4_4 e = outcome check_66cf3fe83bc4_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_66cf3fe83bc4_4.context = .yes ∧ e.party check_66cf3fe83bc4_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66cf3fe83bc4_4.action = .yes ∧ qualification check_66cf3fe83bc4_4 e = .yes :=
  review_iff check_66cf3fe83bc4_4 e
example : tests check_66cf3fe83bc4_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第九条（节选）　永久基本农田重点用于粮食生产，耕地应当优先用于粮食生产，防止耕地非粮化。
适用语境与履行义务
-/
def check_66cf3fe83bc4_9 : Rule :=
  ⟨"永久基本农田重点用于粮食生产", "耕地", "", "优先用于粮食生产，防止耕地非粮化", .duty⟩
theorem rule_66cf3fe83bc4_9 (e : Evidence) :
    review check_66cf3fe83bc4_9 e = outcome check_66cf3fe83bc4_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_66cf3fe83bc4_9.context = .yes ∧ e.party check_66cf3fe83bc4_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66cf3fe83bc4_9.action = .yes ∧ qualification check_66cf3fe83bc4_9 e = .yes :=
  review_iff check_66cf3fe83bc4_9 e
example : tests check_66cf3fe83bc4_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第十七条（节选）　县级以上人民政府应当健全耕地数量和质量监测监管机制，加强耕地保护督察和执法监督，对本行政区域耕地种粮情况和粮食生产功能区内目标作物种植情况进行动态监测评价。
适用语境与履行义务
-/
def check_66cf3fe83bc4_17 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "健全耕地数量和质量监测监管机制，加强耕地保护督察和执法监督，对本行政区域耕地种粮情况和粮食生产功能区内目标作物种植情况进行动态监测评价", .duty⟩
theorem rule_66cf3fe83bc4_17 (e : Evidence) :
    review check_66cf3fe83bc4_17 e = outcome check_66cf3fe83bc4_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_66cf3fe83bc4_17.context = .yes ∧ e.party check_66cf3fe83bc4_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_66cf3fe83bc4_17.action = .yes ∧ qualification check_66cf3fe83bc4_17 e = .yes :=
  review_iff check_66cf3fe83bc4_17 e
example : tests check_66cf3fe83bc4_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56dce2223d4c
原文节选
第三条（节选）　县级以上人民政府有关部门应当在各自的职责范围内为红十字会开展工作创造条件。
适用语境与履行义务
-/
def check_e1d3c94569c8_3 : Rule :=
  ⟨"县级以上人民政府有关部门", "县级以上人民政府有关部门", "", "在各自的职责范围内为红十字会开展工作创造条件", .duty⟩
theorem rule_e1d3c94569c8_3 (e : Evidence) :
    review check_e1d3c94569c8_3 e = outcome check_e1d3c94569c8_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e1d3c94569c8_3.context = .yes ∧ e.party check_e1d3c94569c8_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e1d3c94569c8_3.action = .yes ∧ qualification check_e1d3c94569c8_3 e = .yes :=
  review_iff check_e1d3c94569c8_3 e
example : tests check_e1d3c94569c8_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第八条（节选）　县级以上人民政府统计机构及其统计执法人员依照统计法律、法规和本条例规定，行使统计监督检查职权，任何单位和个人不得非法干涉。
适用语境与禁止行为
-/
def check_411e0661be46_8 : Rule :=
  ⟨"县级以上人民政府统计机构及其统计执法人员依照统计法律、法规和本条例规定，行使统计监督检查职权", "任何单位和个人", "", "非法干涉", .ban⟩
theorem rule_411e0661be46_8 (e : Evidence) :
    review check_411e0661be46_8 e = outcome check_411e0661be46_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_411e0661be46_8.context = .yes ∧ e.party check_411e0661be46_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_411e0661be46_8.action = .yes ∧ qualification check_411e0661be46_8 e = .yes :=
  review_iff check_411e0661be46_8 e
example : tests check_411e0661be46_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第十二条（节选）　未按国家规定审批或者备案的统计报表，统计人员有权拒绝填报。
适用语境与行使权利
-/
def check_411e0661be46_12 : Rule :=
  ⟨"未按国家规定审批或者备案的统计报表", "统计人员", "", "拒绝填报", .right⟩
theorem rule_411e0661be46_12 (e : Evidence) :
    review check_411e0661be46_12 e = outcome check_411e0661be46_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_411e0661be46_12.context = .yes ∧ e.party check_411e0661be46_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_411e0661be46_12.action = .yes ∧ qualification check_411e0661be46_12 e = .yes :=
  review_iff check_411e0661be46_12 e
example : tests check_411e0661be46_12 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第四条（节选）　网络文明建设应当以社会主义核心价值观为引领，以铸牢中华民族共同体意识为主线，引导公民树立正确的国家观、历史观、民族观、文化观、宗教观，增进对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同，增强国家意识、公民意识、法治意识，培育积极健康的网络文化，营造风清气正、和谐有序的网络环境。
适用语境与履行义务
-/
def check_d5b18d4c8fee_4 : Rule :=
  ⟨"网络文明建设", "网络文明建设", "", "以社会主义核心价值观为引领，以铸牢中华民族共同体意识为主线，引导公民树立正确的国家观、历史观、民族观、文化观、宗教观，增进对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同，增强国家意识、公民意识、法治意识，培育积极健康的网络文化，营造风清气正、和谐有序的网络环境", .duty⟩
theorem rule_d5b18d4c8fee_4 (e : Evidence) :
    review check_d5b18d4c8fee_4 e = outcome check_d5b18d4c8fee_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5b18d4c8fee_4.context = .yes ∧ e.party check_d5b18d4c8fee_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5b18d4c8fee_4.action = .yes ∧ qualification check_d5b18d4c8fee_4 e = .yes :=
  review_iff check_d5b18d4c8fee_4 e
example : tests check_d5b18d4c8fee_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第十三条（节选）　赡养人应当在生活上关心和照料被赡养的老年人。
适用语境与履行义务
-/
def check_5483536fd485_13 : Rule :=
  ⟨"赡养人", "赡养人", "", "在生活上关心和照料被赡养的老年人", .duty⟩
theorem rule_5483536fd485_13 (e : Evidence) :
    review check_5483536fd485_13 e = outcome check_5483536fd485_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5483536fd485_13.context = .yes ∧ e.party check_5483536fd485_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5483536fd485_13.action = .yes ∧ qualification check_5483536fd485_13 e = .yes :=
  review_iff check_5483536fd485_13 e
example : tests check_5483536fd485_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第十五条（节选）　子女或者其他亲属不得因老年人离婚、再婚而强行索取、隐匿、扣压老年人的合法财产或者有关证件。
适用语境与禁止行为
-/
def check_5483536fd485_15 : Rule :=
  ⟨"子女或者其他亲属", "子女或者其他亲属", "", "因老年人离婚、再婚而强行索取、隐匿、扣压老年人的合法财产或者有关证件", .ban⟩
theorem rule_5483536fd485_15 (e : Evidence) :
    review check_5483536fd485_15 e = outcome check_5483536fd485_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5483536fd485_15.context = .yes ∧ e.party check_5483536fd485_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5483536fd485_15.action = .yes ∧ qualification check_5483536fd485_15 e = .yes :=
  review_iff check_5483536fd485_15 e
example : tests check_5483536fd485_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《新疆维吾尔自治区老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353df5ec2122b
原文节选
第二十三条（节选）　八十周岁以上的老年人可以带一名陪护人员免费进入实行政府指导价的旅游景区。
适用语境与选择办理
-/
def check_5483536fd485_23 : Rule :=
  ⟨"八十周岁以上的老年人", "八十周岁以上的老年人", "", "带一名陪护人员免费进入实行政府指导价的旅游景区", .choice⟩
theorem rule_5483536fd485_23 (e : Evidence) :
    review check_5483536fd485_23 e = outcome check_5483536fd485_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_5483536fd485_23.context = .yes ∧ e.party check_5483536fd485_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5483536fd485_23.action = .yes ∧ qualification check_5483536fd485_23 e = .yes :=
  review_iff check_5483536fd485_23 e
example : tests check_5483536fd485_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
