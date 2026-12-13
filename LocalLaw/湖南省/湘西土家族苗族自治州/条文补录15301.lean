import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456230c9d7df8
原文节选
第四条（节选）　古茶树资源的日常管护应当明确管护责任人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_146111f2e3c5_4 : Rule :=
  ⟨"古茶树资源的日常管护", "本分句依上下文确定的适用主体", "", "明确管护责任人", .duty⟩
theorem rule_146111f2e3c5_4 (e : Evidence) :
    review check_146111f2e3c5_4 e = outcome check_146111f2e3c5_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_146111f2e3c5_4.context = .yes ∧ e.party check_146111f2e3c5_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_146111f2e3c5_4.action = .yes ∧ qualification check_146111f2e3c5_4 e = .yes :=
  review_iff check_146111f2e3c5_4 e
example : tests check_146111f2e3c5_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州保靖黄金茶古茶树资源保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456230c9d7df8
原文节选
第五条（节选）　开发利用古茶树资源，应当维护古茶树所有权人、经营权人的合法权益。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_146111f2e3c5_5 : Rule :=
  ⟨"开发利用古茶树资源，", "本分句依上下文确定的适用主体", "", "维护古茶树所有权人、经营权人的合法权益", .duty⟩
theorem rule_146111f2e3c5_5 (e : Evidence) :
    review check_146111f2e3c5_5 e = outcome check_146111f2e3c5_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_146111f2e3c5_5.context = .yes ∧ e.party check_146111f2e3c5_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_146111f2e3c5_5.action = .yes ∧ qualification check_146111f2e3c5_5 e = .yes :=
  review_iff check_146111f2e3c5_5 e
example : tests check_146111f2e3c5_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第二十九条（节选）　公安、民政、生态环境、交通运输、水利、商务、文旅、卫生健康、林业、市场监管、教育、城市管理、农业农村等行政管理部门，应当完善日常巡查，在履行职责过程中及时发现、制止、查处相关领域的不文明行为。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_41ac4967feaa_29 : Rule :=
  ⟨"公安、民政、生态环境、交通运输、水利、商务、文旅、卫生健康、林业、市场监管、教育、城市管理、农业农村等行政管理部门，", "本分句依上下文确定的适用主体", "", "完善日常巡查，在履行职责过程中及时发现、制止、查处相关领域的不文明行为", .duty⟩
theorem rule_41ac4967feaa_29 (e : Evidence) :
    review check_41ac4967feaa_29 e = outcome check_41ac4967feaa_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_41ac4967feaa_29.context = .yes ∧ e.party check_41ac4967feaa_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41ac4967feaa_29.action = .yes ∧ qualification check_41ac4967feaa_29 e = .yes :=
  review_iff check_41ac4967feaa_29 e
example : tests check_41ac4967feaa_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第三十三条（节选）　大中型公共场所的公共停车场和大型居住区的停车场，应当设置无障碍停车位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_41ac4967feaa_33 : Rule :=
  ⟨"大中型公共场所的公共停车场和大型居住区的停车场，", "本分句依上下文确定的适用主体", "", "设置无障碍停车位", .duty⟩
theorem rule_41ac4967feaa_33 (e : Evidence) :
    review check_41ac4967feaa_33 e = outcome check_41ac4967feaa_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_41ac4967feaa_33.context = .yes ∧ e.party check_41ac4967feaa_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41ac4967feaa_33.action = .yes ∧ qualification check_41ac4967feaa_33 e = .yes :=
  review_iff check_41ac4967feaa_33 e
example : tests check_41ac4967feaa_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第十一条（节选）　【监测、预警设施建设】州、县（市）人民政府应当根据气象灾害防御的需要，在桥梁、隧道、高速公路、生态功能保护区、旅游景区、人员密集场所等气象灾害易发区域和气象灾害防御重点区域增设气象监测站（点）或者预警信号接收、播发设施，在气象灾害易发地段设立警示标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3245bf218c37_11 : Rule :=
  ⟨"【监测、预警设施建设】州、县（市）人民政府", "【监测、预警设施建设】州、县（市）人民政府", "", "根据气象灾害防御的需要，在桥梁、隧道、高速公路、生态功能保护区、旅游景区、人员密集场所等气象灾害易发区域和气象灾害防御重点区域增设气象监测站（点）或者预警信号接收、播发设施，在气象灾害易发地段设立警示标志", .duty⟩
theorem rule_3245bf218c37_11 (e : Evidence) :
    review check_3245bf218c37_11 e = outcome check_3245bf218c37_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_3245bf218c37_11.context = .yes ∧ e.party check_3245bf218c37_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3245bf218c37_11.action = .yes ∧ qualification check_3245bf218c37_11 e = .yes :=
  review_iff check_3245bf218c37_11 e
example : tests check_3245bf218c37_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第十三条（节选）　【雷电灾害防御监管】各类建（构）筑物、场所和设施安装雷电防护装置应当符合国家有关防雷标准的规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3245bf218c37_13 : Rule :=
  ⟨"【雷电灾害防御监管】各类建（构）筑物、场所和设施安装雷电防护装置", "本分句依上下文确定的适用主体", "", "符合国家有关防雷标准的规定", .duty⟩
theorem rule_3245bf218c37_13 (e : Evidence) :
    review check_3245bf218c37_13 e = outcome check_3245bf218c37_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_3245bf218c37_13.context = .yes ∧ e.party check_3245bf218c37_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3245bf218c37_13.action = .yes ∧ qualification check_3245bf218c37_13 e = .yes :=
  review_iff check_3245bf218c37_13 e
example : tests check_3245bf218c37_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第十八条（节选）　紧急情况下，基础电信运营企业应当无偿向本地全网用户发送应急短信，提醒社会公众做好防御准备。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3245bf218c37_18 : Rule :=
  ⟨"紧急情况下", "基础电信运营企业", "无偿", "向本地全网用户发送应急短信，提醒社会公众做好防御准备", .duty⟩
theorem rule_3245bf218c37_18 (e : Evidence) :
    review check_3245bf218c37_18 e = outcome check_3245bf218c37_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_3245bf218c37_18.context = .yes ∧ e.party check_3245bf218c37_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3245bf218c37_18.action = .yes ∧ qualification check_3245bf218c37_18 e = .yes :=
  review_iff check_3245bf218c37_18 e
example : tests check_3245bf218c37_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第二十条（节选）　【应急启动】州、县（市）人民政府应当根据气象主管机构所属气象台站发布的灾害性天气预警信号和可能造成的危害，适时启动相应级别的应急预案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3245bf218c37_20 : Rule :=
  ⟨"【应急启动】州、县（市）人民政府", "【应急启动】州、县（市）人民政府", "", "根据气象主管机构所属气象台站发布的灾害性天气预警信号和可能造成的危害，适时启动相应级别的应急预案", .duty⟩
theorem rule_3245bf218c37_20 (e : Evidence) :
    review check_3245bf218c37_20 e = outcome check_3245bf218c37_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_3245bf218c37_20.context = .yes ∧ e.party check_3245bf218c37_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3245bf218c37_20.action = .yes ∧ qualification check_3245bf218c37_20 e = .yes :=
  review_iff check_3245bf218c37_20 e
example : tests check_3245bf218c37_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第二十四条（节选）　【应急调整或解除】州、县（市）人民政府及其有关部门应当根据气象主管机构提供的灾害性天气发生、发展趋势信息以及灾情发展情况，适时调整气象灾害级别或者作出解除气象灾害应急措施的决定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3245bf218c37_24 : Rule :=
  ⟨"【应急调整或解除】州、县（市）人民政府及其有关部门", "【应急调整或解除】州、县（市）人民政府及其有关部门", "", "根据气象主管机构提供的灾害性天气发生、发展趋势信息以及灾情发展情况，适时调整气象灾害级别或者作出解除气象灾害应急措施的决定", .duty⟩
theorem rule_3245bf218c37_24 (e : Evidence) :
    review check_3245bf218c37_24 e = outcome check_3245bf218c37_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_3245bf218c37_24.context = .yes ∧ e.party check_3245bf218c37_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3245bf218c37_24.action = .yes ∧ qualification check_3245bf218c37_24 e = .yes :=
  review_iff check_3245bf218c37_24 e
example : tests check_3245bf218c37_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe9201692cfced2a04ef
原文节选
第二十八条（节选）　【学校科普】学校应当在教育部门、气象主管机构或者气象灾害综合防御机构的指导下，将气象灾害防御知识纳入有关课程和课外教育内容，定期开展科普宣传、应急演练等活动，培养和增强学生的气象灾害防范意识，提高其应对能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3245bf218c37_28 : Rule :=
  ⟨"【学校科普】学校", "【学校科普】学校", "", "在教育部门、气象主管机构或者气象灾害综合防御机构的指导下，将气象灾害防御知识纳入有关课程和课外教育内容，定期开展科普宣传、应急演练等活动，培养和增强学生的气象灾害防范意识，提高其应对能力", .duty⟩
theorem rule_3245bf218c37_28 (e : Evidence) :
    review check_3245bf218c37_28 e = outcome check_3245bf218c37_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_3245bf218c37_28.context = .yes ∧ e.party check_3245bf218c37_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3245bf218c37_28.action = .yes ∧ qualification check_3245bf218c37_28 e = .yes :=
  review_iff check_3245bf218c37_28 e
example : tests check_3245bf218c37_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第二十七条（节选）　泸溪县人民政府应当合理布局浦市历史文化名镇道路交通、供气、给排水、电力、通信、停车场、公共厕所、垃圾站点、消防栓等市政公用设施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e88c8f675ce4_27 : Rule :=
  ⟨"泸溪县人民政府", "泸溪县人民政府", "", "合理布局浦市历史文化名镇道路交通、供气、给排水、电力、通信、停车场、公共厕所、垃圾站点、消防栓等市政公用设施", .duty⟩
theorem rule_e88c8f675ce4_27 (e : Evidence) :
    review check_e88c8f675ce4_27 e = outcome check_e88c8f675ce4_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e88c8f675ce4_27.context = .yes ∧ e.party check_e88c8f675ce4_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e88c8f675ce4_27.action = .yes ∧ qualification check_e88c8f675ce4_27 e = .yes :=
  review_iff check_e88c8f675ce4_27 e
example : tests check_e88c8f675ce4_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州爱国卫生工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71eebed2812
原文节选
第三条（节选）　国家机关、社会团体、企业事业单位及其他组织应当采取多种形式开展健康教育和健康促进工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c8554389a40b_3 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位及其他组织", "国家机关、社会团体、企业事业单位及其他组织", "", "采取多种形式开展健康教育和健康促进工作", .duty⟩
theorem rule_c8554389a40b_3 (e : Evidence) :
    review check_c8554389a40b_3 e = outcome check_c8554389a40b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8554389a40b_3.context = .yes ∧ e.party check_c8554389a40b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8554389a40b_3.action = .yes ∧ qualification check_c8554389a40b_3 e = .yes :=
  review_iff check_c8554389a40b_3 e
example : tests check_c8554389a40b_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州爱国卫生工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71eebed2812
原文节选
第七条（节选）　集贸市场应当建立健全环境卫生管理制度，合理规范功能分区，建设符合卫生要求的公共卫生设施，保持市场环境整洁有序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c8554389a40b_7 : Rule :=
  ⟨"集贸市场", "本分句依上下文确定的适用主体", "", "建立健全环境卫生管理制度，合理规范功能分区，建设符合卫生要求的公共卫生设施，保持市场环境整洁有序", .duty⟩
theorem rule_c8554389a40b_7 (e : Evidence) :
    review check_c8554389a40b_7 e = outcome check_c8554389a40b_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8554389a40b_7.context = .yes ∧ e.party check_c8554389a40b_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8554389a40b_7.action = .yes ∧ qualification check_c8554389a40b_7 e = .yes :=
  review_iff check_c8554389a40b_7 e
example : tests check_c8554389a40b_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州爱国卫生工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71eebed2812
原文节选
第十条（节选）　州、县（市）人民政府及其有关部门应当组织全社会开展以环境治理为主的病媒生物预防控制工作，将老鼠、苍蝇、蚊子、蟑螂等病媒生物密度控制在国家标准规定的范围内。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c8554389a40b_10 : Rule :=
  ⟨"州、县（市）人民政府及其有关部门", "州、县（市）人民政府及其有关部门", "", "组织全社会开展以环境治理为主的病媒生物预防控制工作，将老鼠、苍蝇、蚊子、蟑螂等病媒生物密度控制在国家标准规定的范围内", .duty⟩
theorem rule_c8554389a40b_10 (e : Evidence) :
    review check_c8554389a40b_10 e = outcome check_c8554389a40b_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8554389a40b_10.context = .yes ∧ e.party check_c8554389a40b_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8554389a40b_10.action = .yes ∧ qualification check_c8554389a40b_10 e = .yes :=
  review_iff check_c8554389a40b_10 e
example : tests check_c8554389a40b_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a
原文节选
第三条（节选）　生物多样性保护应当遵循保护优先、持续利用、科学管理、惠益分享的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a95818d1caca_3 : Rule :=
  ⟨"生物多样性保护", "生物多样性保护", "", "遵循保护优先、持续利用、科学管理、惠益分享的原则", .duty⟩
theorem rule_a95818d1caca_3 (e : Evidence) :
    review check_a95818d1caca_3 e = outcome check_a95818d1caca_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a95818d1caca_3.context = .yes ∧ e.party check_a95818d1caca_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a95818d1caca_3.action = .yes ∧ qualification check_a95818d1caca_3 e = .yes :=
  review_iff check_a95818d1caca_3 e
example : tests check_a95818d1caca_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a
原文节选
第四条（节选）　企事业单位和其他生产经营者应当釆取绿色生产方式，防止和减少对生物多样性的破坏，对造成的损害依法承担责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a95818d1caca_4 : Rule :=
  ⟨"企事业单位和其他生产经营者", "企事业单位和其他生产经营者", "", "釆取绿色生产方式，防止和减少对生物多样性的破坏，对造成的损害依法承担责任", .duty⟩
theorem rule_a95818d1caca_4 (e : Evidence) :
    review check_a95818d1caca_4 e = outcome check_a95818d1caca_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_a95818d1caca_4.context = .yes ∧ e.party check_a95818d1caca_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a95818d1caca_4.action = .yes ∧ qualification check_a95818d1caca_4 e = .yes :=
  review_iff check_a95818d1caca_4 e
example : tests check_a95818d1caca_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a
原文节选
第十一条（节选）　州人民政府应当建立生物多样性保护成效评估和督查机制，定期开展评估，并发布相关信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a95818d1caca_11 : Rule :=
  ⟨"州人民政府", "州人民政府", "", "建立生物多样性保护成效评估和督查机制，定期开展评估，并发布相关信息", .duty⟩
theorem rule_a95818d1caca_11 (e : Evidence) :
    review check_a95818d1caca_11 e = outcome check_a95818d1caca_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_a95818d1caca_11.context = .yes ∧ e.party check_a95818d1caca_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a95818d1caca_11.action = .yes ∧ qualification check_a95818d1caca_11 e = .yes :=
  review_iff check_a95818d1caca_11 e
example : tests check_a95818d1caca_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a
原文节选
第十二条（节选）　州、县（市）人民政府应当建立完善资金投入机制，支持生物多样性保护基础设施和能力建设，落实生态环境损害赔偿制度和生态保护补偿制度，建立损害者担责、保护者得到补偿的生物多样性保护机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a95818d1caca_12 : Rule :=
  ⟨"州、县（市）人民政府", "州、县（市）人民政府", "", "建立完善资金投入机制，支持生物多样性保护基础设施和能力建设，落实生态环境损害赔偿制度和生态保护补偿制度，建立损害者担责、保护者得到补偿的生物多样性保护机制", .duty⟩
theorem rule_a95818d1caca_12 (e : Evidence) :
    review check_a95818d1caca_12 e = outcome check_a95818d1caca_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_a95818d1caca_12.context = .yes ∧ e.party check_a95818d1caca_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a95818d1caca_12.action = .yes ∧ qualification check_a95818d1caca_12 e = .yes :=
  review_iff check_a95818d1caca_12 e
example : tests check_a95818d1caca_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a
原文节选
第十四条（节选）　任何单位和个人不得擅自向自然保护地引进外来物种。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a95818d1caca_14 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "擅自", "向自然保护地引进外来物种", .ban⟩
theorem rule_a95818d1caca_14 (e : Evidence) :
    review check_a95818d1caca_14 e = outcome check_a95818d1caca_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a95818d1caca_14.context = .yes ∧ e.party check_a95818d1caca_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a95818d1caca_14.action = .yes ∧ qualification check_a95818d1caca_14 e = .yes :=
  review_iff check_a95818d1caca_14 e
example : tests check_a95818d1caca_14 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《湘西土家族苗族自治州生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a
原文节选
第十五条（节选）　技术发展不成熟、应用后果不明确的，应当通过建立评估体系和预警机制进行风险管控。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a95818d1caca_15 : Rule :=
  ⟨"技术发展不成熟、应用后果不明确的，", "本分句依上下文确定的适用主体", "", "通过建立评估体系和预警机制进行风险管控", .duty⟩
theorem rule_a95818d1caca_15 (e : Evidence) :
    review check_a95818d1caca_15 e = outcome check_a95818d1caca_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_a95818d1caca_15.context = .yes ∧ e.party check_a95818d1caca_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a95818d1caca_15.action = .yes ∧ qualification check_a95818d1caca_15 e = .yes :=
  review_iff check_a95818d1caca_15 e
example : tests check_a95818d1caca_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a
原文节选
第二十条（节选）　新建、改建、扩建建设项目以及开发自然资源，可能造成重要生态系统破坏、损害重要物种及其栖息地和生境的，应当制定专项保护、恢复和补偿方案，纳入环境影响评价。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a95818d1caca_20 : Rule :=
  ⟨"新建、改建、扩建建设项目以及开发自然资源，可能造成重要生态系统破坏、损害重要物种及其栖息地和生境的，", "本分句依上下文确定的适用主体", "", "制定专项保护、恢复和补偿方案，纳入环境影响评价", .duty⟩
theorem rule_a95818d1caca_20 (e : Evidence) :
    review check_a95818d1caca_20 e = outcome check_a95818d1caca_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_a95818d1caca_20.context = .yes ∧ e.party check_a95818d1caca_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a95818d1caca_20.action = .yes ∧ qualification check_a95818d1caca_20 e = .yes :=
  review_iff check_a95818d1caca_20 e
example : tests check_a95818d1caca_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a
原文节选
第二十一条（节选）　州、县（市）人民政府对已退化或者遭到破坏的具有代表性和重要经济、社会价值以及特有的生态系统，应当优先制定修复方案，进行治理和恢复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a95818d1caca_21 : Rule :=
  ⟨"州、县（市）人民政府对已退化或者遭到破坏的具有代表性和重要经济、社会价值以及特有的生态系统，", "本分句依上下文确定的适用主体", "优先", "制定修复方案，进行治理和恢复", .duty⟩
theorem rule_a95818d1caca_21 (e : Evidence) :
    review check_a95818d1caca_21 e = outcome check_a95818d1caca_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_a95818d1caca_21.context = .yes ∧ e.party check_a95818d1caca_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a95818d1caca_21.action = .yes ∧ qualification check_a95818d1caca_21 e = .yes :=
  review_iff check_a95818d1caca_21 e
example : tests check_a95818d1caca_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湘西土家族苗族自治州白云山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235
原文节选
第八条（节选）　林业、气象、交通、通信、公安、消防、民政、卫生等相关行政主管部门及所在地乡（镇）人民政府应当依法做好白云山保护区森林火灾的预防、扑救和处置工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2b25ea31b048_8 : Rule :=
  ⟨"林业、气象、交通、通信、公安、消防、民政、卫生等相关行政主管部门及所在地乡（镇）人民政府", "林业、气象、交通、通信、公安、消防、民政、卫生等相关行政主管部门及所在地乡（镇）人民政府", "依法", "做好白云山保护区森林火灾的预防、扑救和处置工作", .duty⟩
theorem rule_2b25ea31b048_8 (e : Evidence) :
    review check_2b25ea31b048_8 e = outcome check_2b25ea31b048_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b25ea31b048_8.context = .yes ∧ e.party check_2b25ea31b048_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b25ea31b048_8.action = .yes ∧ qualification check_2b25ea31b048_8 e = .yes :=
  review_iff check_2b25ea31b048_8 e
example : tests check_2b25ea31b048_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《湘西土家族苗族自治州白云山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235
原文节选
第九条（节选）　白云山保护区管理机构应当建立野生动物临时收容救助点，对病饿、受伤、受困的野生动物实施救护，并适时适地放归。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2b25ea31b048_9 : Rule :=
  ⟨"白云山保护区管理机构", "白云山保护区管理机构", "", "建立野生动物临时收容救助点，对病饿、受伤、受困的野生动物实施救护，并适时适地放归", .duty⟩
theorem rule_2b25ea31b048_9 (e : Evidence) :
    review check_2b25ea31b048_9 e = outcome check_2b25ea31b048_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b25ea31b048_9.context = .yes ∧ e.party check_2b25ea31b048_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b25ea31b048_9.action = .yes ∧ qualification check_2b25ea31b048_9 e = .yes :=
  review_iff check_2b25ea31b048_9 e
example : tests check_2b25ea31b048_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州白云山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235
原文节选
第十三条（节选）　白云山保护区管理机构应当建立健全防护措施，防止外来物种进入白云山保护区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2b25ea31b048_13 : Rule :=
  ⟨"白云山保护区管理机构", "白云山保护区管理机构", "", "建立健全防护措施，防止外来物种进入白云山保护区", .duty⟩
theorem rule_2b25ea31b048_13 (e : Evidence) :
    review check_2b25ea31b048_13 e = outcome check_2b25ea31b048_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b25ea31b048_13.context = .yes ∧ e.party check_2b25ea31b048_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b25ea31b048_13.action = .yes ∧ qualification check_2b25ea31b048_13 e = .yes :=
  review_iff check_2b25ea31b048_13 e
example : tests check_2b25ea31b048_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《湘西土家族苗族自治州白云山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018634297cba1235
原文节选
第十九条（节选）　在白云山保护区内应当严格保护野生动物生息繁衍场所、食源和水源。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2b25ea31b048_19 : Rule :=
  ⟨"在白云山保护区内", "本分句依上下文确定的适用主体", "", "严格保护野生动物生息繁衍场所、食源和水源", .duty⟩
theorem rule_2b25ea31b048_19 (e : Evidence) :
    review check_2b25ea31b048_19 e = outcome check_2b25ea31b048_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_2b25ea31b048_19.context = .yes ∧ e.party check_2b25ea31b048_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2b25ea31b048_19.action = .yes ∧ qualification check_2b25ea31b048_19 e = .yes :=
  review_iff check_2b25ea31b048_19 e
example : tests check_2b25ea31b048_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
