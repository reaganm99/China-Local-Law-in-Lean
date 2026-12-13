import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第十一条（节选）　妇幼保健计划生育服务机构在向育龄人群提供妇幼保健计划生育技术服务和生殖健康服务时，应当同时开展艾滋病防治宣传教育。
适用语境与履行义务
-/
def check_6bd0c9510954_11 : Rule :=
  ⟨"妇幼保健计划生育服务机构在向育龄人群提供妇幼保健计划生育技术服务和生殖健康服务时", "妇幼保健计划生育服务机构在向育龄人群提供妇幼保健计划生育技术服务和生殖健康服务时", "", "同时开展艾滋病防治宣传教育", .duty⟩
theorem rule_6bd0c9510954_11 (e : Evidence) :
    review check_6bd0c9510954_11 e = outcome check_6bd0c9510954_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bd0c9510954_11.context = .yes ∧ e.party check_6bd0c9510954_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bd0c9510954_11.action = .yes ∧ qualification check_6bd0c9510954_11 e = .yes :=
  review_iff check_6bd0c9510954_11 e
example : tests check_6bd0c9510954_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第十条（节选）　印刷单位和音像、电子出版物、计算机软件等制作单位不得制作侵权复制品。
适用语境与禁止行为
-/
def check_efda952372af_10 : Rule :=
  ⟨"印刷单位和音像、电子出版物、计算机软件等制作单位", "印刷单位和音像、电子出版物、计算机软件等制作单位", "", "制作侵权复制品", .ban⟩
theorem rule_efda952372af_10 (e : Evidence) :
    review check_efda952372af_10 e = outcome check_efda952372af_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_efda952372af_10.context = .yes ∧ e.party check_efda952372af_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_efda952372af_10.action = .yes ∧ qualification check_efda952372af_10 e = .yes :=
  review_iff check_efda952372af_10 e
example : tests check_efda952372af_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第十六条（节选）　出版单位应当在作品出版后一个月内向自治区人民政府著作权行政管理部门缴纳样品一份。
适用语境与履行义务
-/
def check_efda952372af_16 : Rule :=
  ⟨"出版单位", "出版单位", "", "在作品出版后一个月内向自治区人民政府著作权行政管理部门缴纳样品一份", .duty⟩
theorem rule_efda952372af_16 (e : Evidence) :
    review check_efda952372af_16 e = outcome check_efda952372af_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_efda952372af_16.context = .yes ∧ e.party check_efda952372af_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_efda952372af_16.action = .yes ∧ qualification check_efda952372af_16 e = .yes :=
  review_iff check_efda952372af_16 e
example : tests check_efda952372af_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第十九条（节选）　县级以上人民政府农业农村主管部门应当加强对商品小蚕生产、经营的监督管理和技术指导。
适用语境与履行义务
-/
def check_8917d8171631_19 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "县级以上人民政府农业农村主管部门", "", "加强对商品小蚕生产、经营的监督管理和技术指导", .duty⟩
theorem rule_8917d8171631_19 (e : Evidence) :
    review check_8917d8171631_19 e = outcome check_8917d8171631_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_8917d8171631_19.context = .yes ∧ e.party check_8917d8171631_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8917d8171631_19.action = .yes ∧ qualification check_8917d8171631_19 e = .yes :=
  review_iff check_8917d8171631_19 e
example : tests check_8917d8171631_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区蚕种管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265a62a9e
原文节选
第二十一条（节选）　县级以上人民政府应当加强蚕种生产区域生态环境保护，根据实际需要划定蚕种生产区域保护范围。
适用语境与履行义务
-/
def check_8917d8171631_21 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强蚕种生产区域生态环境保护，根据实际需要划定蚕种生产区域保护范围", .duty⟩
theorem rule_8917d8171631_21 (e : Evidence) :
    review check_8917d8171631_21 e = outcome check_8917d8171631_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_8917d8171631_21.context = .yes ∧ e.party check_8917d8171631_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8917d8171631_21.action = .yes ∧ qualification check_8917d8171631_21 e = .yes :=
  review_iff check_8917d8171631_21 e
example : tests check_8917d8171631_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第二条（节选）　凡在本自治区行政区域内从事计量活动的单位和个人，必须遵守本条例。
适用语境与履行义务
-/
def check_0e9ac936dafa_2 : Rule :=
  ⟨"凡在本自治区行政区域内从事计量活动的单位和个人", "凡在本自治区行政区域内从事计量活动的单位和个人", "", "遵守本条例", .duty⟩
theorem rule_0e9ac936dafa_2 (e : Evidence) :
    review check_0e9ac936dafa_2 e = outcome check_0e9ac936dafa_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e9ac936dafa_2.context = .yes ∧ e.party check_0e9ac936dafa_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e9ac936dafa_2.action = .yes ∧ qualification check_0e9ac936dafa_2 e = .yes :=
  review_iff check_0e9ac936dafa_2 e
example : tests check_0e9ac936dafa_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区计量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e09e171f7f
原文节选
第九条（节选）　销售计量器具的单位和个人必须报当地市、县质量技术监督行政部门备案。
适用语境与履行义务
-/
def check_0e9ac936dafa_9 : Rule :=
  ⟨"销售计量器具的单位和个人", "销售计量器具的单位和个人", "", "报当地市、县质量技术监督行政部门备案", .duty⟩
theorem rule_0e9ac936dafa_9 (e : Evidence) :
    review check_0e9ac936dafa_9 e = outcome check_0e9ac936dafa_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_0e9ac936dafa_9.context = .yes ∧ e.party check_0e9ac936dafa_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0e9ac936dafa_9.action = .yes ∧ qualification check_0e9ac936dafa_9 e = .yes :=
  review_iff check_0e9ac936dafa_9 e
example : tests check_0e9ac936dafa_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第十一条（节选）　财政部门实施财政监督应当组成检查组。
适用语境与履行义务
-/
def check_39c6fad0c7ba_11 : Rule :=
  ⟨"财政部门实施财政监督", "财政部门实施财政监督", "", "组成检查组", .duty⟩
theorem rule_39c6fad0c7ba_11 (e : Evidence) :
    review check_39c6fad0c7ba_11 e = outcome check_39c6fad0c7ba_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_39c6fad0c7ba_11.context = .yes ∧ e.party check_39c6fad0c7ba_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39c6fad0c7ba_11.action = .yes ∧ qualification check_39c6fad0c7ba_11 e = .yes :=
  review_iff check_39c6fad0c7ba_11 e
example : tests check_39c6fad0c7ba_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第十六条（节选）　检查人员履行检查职责时，应当恪守职业道德，客观公正。
适用语境与履行义务
-/
def check_39c6fad0c7ba_16 : Rule :=
  ⟨"检查人员履行检查职责时", "检查人员履行检查职责时", "", "恪守职业道德，客观公正", .duty⟩
theorem rule_39c6fad0c7ba_16 (e : Evidence) :
    review check_39c6fad0c7ba_16 e = outcome check_39c6fad0c7ba_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_39c6fad0c7ba_16.context = .yes ∧ e.party check_39c6fad0c7ba_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39c6fad0c7ba_16.action = .yes ∧ qualification check_39c6fad0c7ba_16 e = .yes :=
  review_iff check_39c6fad0c7ba_16 e
example : tests check_39c6fad0c7ba_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eddc142da2
原文节选
第二十三条（节选）　任何单位和个人有权举报财政违法行为。
适用语境与行使权利
-/
def check_39c6fad0c7ba_23 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "举报财政违法行为", .right⟩
theorem rule_39c6fad0c7ba_23 (e : Evidence) :
    review check_39c6fad0c7ba_23 e = outcome check_39c6fad0c7ba_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_39c6fad0c7ba_23.context = .yes ∧ e.party check_39c6fad0c7ba_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39c6fad0c7ba_23.action = .yes ∧ qualification check_39c6fad0c7ba_23 e = .yes :=
  review_iff check_39c6fad0c7ba_23 e
example : tests check_39c6fad0c7ba_23 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广西壮族自治区赃物估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eedfe52eaf
原文节选
第六条（节选）　行政执法机关、司法机关委托物价主管部门对赃物进行估价时，应当出具估价委托书。
适用语境与履行义务
-/
def check_fb53560c8771_6 : Rule :=
  ⟨"行政执法机关、司法机关委托物价主管部门对赃物进行估价时", "行政执法机关、司法机关委托物价主管部门对赃物进行估价时", "", "出具估价委托书", .duty⟩
theorem rule_fb53560c8771_6 (e : Evidence) :
    review check_fb53560c8771_6 e = outcome check_fb53560c8771_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_fb53560c8771_6.context = .yes ∧ e.party check_fb53560c8771_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fb53560c8771_6.action = .yes ∧ qualification check_fb53560c8771_6 e = .yes :=
  review_iff check_fb53560c8771_6 e
example : tests check_fb53560c8771_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第十七条（节选）　机动车不得安装、使用妨碍交通安全的光电设备、高音喇叭、大功率音响以及影响交通管理设施功能、影响其他车辆安全通行的装置。
适用语境与禁止行为
-/
def check_2ae4e0e4396f_17 : Rule :=
  ⟨"机动车", "机动车", "", "安装、使用妨碍交通安全的光电设备、高音喇叭、大功率音响以及影响交通管理设施功能、影响其他车辆安全通行的装置", .ban⟩
theorem rule_2ae4e0e4396f_17 (e : Evidence) :
    review check_2ae4e0e4396f_17 e = outcome check_2ae4e0e4396f_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ae4e0e4396f_17.context = .yes ∧ e.party check_2ae4e0e4396f_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ae4e0e4396f_17.action = .yes ∧ qualification check_2ae4e0e4396f_17 e = .yes :=
  review_iff check_2ae4e0e4396f_17 e
example : tests check_2ae4e0e4396f_17 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第十八条（节选）　校车应当随车配备监护人员。
适用语境与履行义务
-/
def check_2ae4e0e4396f_18 : Rule :=
  ⟨"校车", "校车", "", "随车配备监护人员", .duty⟩
theorem rule_2ae4e0e4396f_18 (e : Evidence) :
    review check_2ae4e0e4396f_18 e = outcome check_2ae4e0e4396f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ae4e0e4396f_18.context = .yes ∧ e.party check_2ae4e0e4396f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ae4e0e4396f_18.action = .yes ∧ qualification check_2ae4e0e4396f_18 e = .yes :=
  review_iff check_2ae4e0e4396f_18 e
example : tests check_2ae4e0e4396f_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第二十五条（节选）　城市停车场的建设应当纳入城市规划，与城市建设和改造同步进行。
适用语境与履行义务
-/
def check_2ae4e0e4396f_25 : Rule :=
  ⟨"城市停车场的建设", "城市停车场的建设", "", "纳入城市规划，与城市建设和改造同步进行", .duty⟩
theorem rule_2ae4e0e4396f_25 (e : Evidence) :
    review check_2ae4e0e4396f_25 e = outcome check_2ae4e0e4396f_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ae4e0e4396f_25.context = .yes ∧ e.party check_2ae4e0e4396f_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ae4e0e4396f_25.action = .yes ∧ qualification check_2ae4e0e4396f_25 e = .yes :=
  review_iff check_2ae4e0e4396f_25 e
example : tests check_2ae4e0e4396f_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第二十九条（节选）　架设或者悬挂于道路上空的管线、广告以及各种物品等，其净空高度应当符合国家有关的技术标准或者规范要求。
适用语境与履行义务
-/
def check_2ae4e0e4396f_29 : Rule :=
  ⟨"架设或者悬挂于道路上空的管线、广告以及各种物品等", "其净空高度", "", "符合国家有关的技术标准或者规范要求", .duty⟩
theorem rule_2ae4e0e4396f_29 (e : Evidence) :
    review check_2ae4e0e4396f_29 e = outcome check_2ae4e0e4396f_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ae4e0e4396f_29.context = .yes ∧ e.party check_2ae4e0e4396f_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ae4e0e4396f_29.action = .yes ∧ qualification check_2ae4e0e4396f_29 e = .yes :=
  review_iff check_2ae4e0e4396f_29 e
example : tests check_2ae4e0e4396f_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第三十一条（节选）　机动车在道路上行驶的时速应当符合限速规定。
适用语境与履行义务
-/
def check_2ae4e0e4396f_31 : Rule :=
  ⟨"机动车在道路上行驶的时速", "机动车在道路上行驶的时速", "", "符合限速规定", .duty⟩
theorem rule_2ae4e0e4396f_31 (e : Evidence) :
    review check_2ae4e0e4396f_31 e = outcome check_2ae4e0e4396f_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ae4e0e4396f_31.context = .yes ∧ e.party check_2ae4e0e4396f_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ae4e0e4396f_31.action = .yes ∧ qualification check_2ae4e0e4396f_31 e = .yes :=
  review_iff check_2ae4e0e4396f_31 e
example : tests check_2ae4e0e4396f_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第三十六条（节选）　无灯光信号装置的拖拉机夜间不得上道路行驶。
适用语境与禁止行为
-/
def check_2ae4e0e4396f_36 : Rule :=
  ⟨"无灯光信号装置的拖拉机夜间", "无灯光信号装置的拖拉机夜间", "", "上道路行驶", .ban⟩
theorem rule_2ae4e0e4396f_36 (e : Evidence) :
    review check_2ae4e0e4396f_36 e = outcome check_2ae4e0e4396f_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ae4e0e4396f_36.context = .yes ∧ e.party check_2ae4e0e4396f_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ae4e0e4396f_36.action = .yes ∧ qualification check_2ae4e0e4396f_36 e = .yes :=
  review_iff check_2ae4e0e4396f_36 e
example : tests check_2ae4e0e4396f_36 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第四十条（节选）　机动车行驶时，驾驶人和乘坐人员应当按照规定使用安全带。
适用语境与履行义务
-/
def check_2ae4e0e4396f_40 : Rule :=
  ⟨"机动车行驶时", "驾驶人和乘坐人员", "", "按照规定使用安全带", .duty⟩
theorem rule_2ae4e0e4396f_40 (e : Evidence) :
    review check_2ae4e0e4396f_40 e = outcome check_2ae4e0e4396f_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ae4e0e4396f_40.context = .yes ∧ e.party check_2ae4e0e4396f_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ae4e0e4396f_40.action = .yes ∧ qualification check_2ae4e0e4396f_40 e = .yes :=
  review_iff check_2ae4e0e4396f_40 e
example : tests check_2ae4e0e4396f_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第四十一条（节选）　摩托车行驶时，驾驶人以及乘坐人员应当配戴符合国家规定标准的安全头盔，并系扣牢固。
适用语境与履行义务
-/
def check_2ae4e0e4396f_41 : Rule :=
  ⟨"摩托车行驶时", "驾驶人以及乘坐人员", "", "配戴符合国家规定标准的安全头盔，并系扣牢固", .duty⟩
theorem rule_2ae4e0e4396f_41 (e : Evidence) :
    review check_2ae4e0e4396f_41 e = outcome check_2ae4e0e4396f_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ae4e0e4396f_41.context = .yes ∧ e.party check_2ae4e0e4396f_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ae4e0e4396f_41.action = .yes ∧ qualification check_2ae4e0e4396f_41 e = .yes :=
  review_iff check_2ae4e0e4396f_41 e
example : tests check_2ae4e0e4396f_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第十七条（节选）　用户交寄的邮件不符合封装、填写要求的，不使用规定的邮资凭证的，邮政企业的收寄人员应当指导用户更正。
适用语境与履行义务
-/
def check_395b168e7eb3_17 : Rule :=
  ⟨"用户交寄的邮件不符合封装、填写要求的，不使用规定的邮资凭证的", "邮政企业的收寄人员", "", "指导用户更正", .duty⟩
theorem rule_395b168e7eb3_17 (e : Evidence) :
    review check_395b168e7eb3_17 e = outcome check_395b168e7eb3_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_395b168e7eb3_17.context = .yes ∧ e.party check_395b168e7eb3_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_395b168e7eb3_17.action = .yes ∧ qualification check_395b168e7eb3_17 e = .yes :=
  review_iff check_395b168e7eb3_17 e
example : tests check_395b168e7eb3_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第二十六条（节选）　快递服务组织应当帮助加盟人按照快递服务国家标准建立统一、规范的快件收寄、验视、储运、投递、签收、损失赔偿、受理查询和投诉等方面服务流程，并加强对加盟人在服务流程、服务形象、用户投诉等方面的监督管理。
适用语境与履行义务
-/
def check_395b168e7eb3_26 : Rule :=
  ⟨"快递服务组织", "快递服务组织", "", "帮助加盟人按照快递服务国家标准建立统一、规范的快件收寄、验视、储运、投递、签收、损失赔偿、受理查询和投诉等方面服务流程，并加强对加盟人在服务流程、服务形象、用户投诉等方面的监督管理", .duty⟩
theorem rule_395b168e7eb3_26 (e : Evidence) :
    review check_395b168e7eb3_26 e = outcome check_395b168e7eb3_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_395b168e7eb3_26.context = .yes ∧ e.party check_395b168e7eb3_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_395b168e7eb3_26.action = .yes ∧ qualification check_395b168e7eb3_26 e = .yes :=
  review_iff check_395b168e7eb3_26 e
example : tests check_395b168e7eb3_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e268f02aba
原文节选
第二十八条（节选）　快递服务组织向用户提供的快递运单应当符合快递服务国家标准。
适用语境与履行义务
-/
def check_395b168e7eb3_28 : Rule :=
  ⟨"快递服务组织向用户提供的快递运单", "快递服务组织向用户提供的快递运单", "", "符合快递服务国家标准", .duty⟩
theorem rule_395b168e7eb3_28 (e : Evidence) :
    review check_395b168e7eb3_28 e = outcome check_395b168e7eb3_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_395b168e7eb3_28.context = .yes ∧ e.party check_395b168e7eb3_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_395b168e7eb3_28.action = .yes ∧ qualification check_395b168e7eb3_28 e = .yes :=
  review_iff check_395b168e7eb3_28 e
example : tests check_395b168e7eb3_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第三条（节选）　在本自治区行政区域内从事钟乳石资源保护、开发利用和采集、运输、销售的单位和个人，必须遵守本条例。
适用语境与履行义务
-/
def check_411729dea105_3 : Rule :=
  ⟨"在本自治区行政区域内从事钟乳石资源保护、开发利用和采集、运输、销售的单位和个人", "在本自治区行政区域内从事钟乳石资源保护、开发利用和采集、运输、销售的单位和个人", "", "遵守本条例", .duty⟩
theorem rule_411729dea105_3 (e : Evidence) :
    review check_411729dea105_3 e = outcome check_411729dea105_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_411729dea105_3.context = .yes ∧ e.party check_411729dea105_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_411729dea105_3.action = .yes ∧ qualification check_411729dea105_3 e = .yes :=
  review_iff check_411729dea105_3 e
example : tests check_411729dea105_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区钟乳石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b4c7dbfa13a5
原文节选
第十条（节选）　钟乳石采集人应当建立钟乳石采集档案，载明采集的钟乳石类型、数量、销售去向等内容。
适用语境与履行义务
-/
def check_411729dea105_10 : Rule :=
  ⟨"钟乳石采集人", "钟乳石采集人", "", "建立钟乳石采集档案，载明采集的钟乳石类型、数量、销售去向等内容", .duty⟩
theorem rule_411729dea105_10 (e : Evidence) :
    review check_411729dea105_10 e = outcome check_411729dea105_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_411729dea105_10.context = .yes ∧ e.party check_411729dea105_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_411729dea105_10.action = .yes ∧ qualification check_411729dea105_10 e = .yes :=
  review_iff check_411729dea105_10 e
example : tests check_411729dea105_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第四条（节选）　铁路沿线各级人民政府、铁路监督管理机构、铁路运输企业和社会公众应当依法共同维护铁路安全和秩序。
适用语境与履行义务
-/
def check_2defe9659d0d_4 : Rule :=
  ⟨"铁路沿线各级人民政府、铁路监督管理机构、铁路运输企业和社会公众", "铁路沿线各级人民政府、铁路监督管理机构、铁路运输企业和社会公众", "", "依法共同维护铁路安全和秩序", .duty⟩
theorem rule_2defe9659d0d_4 (e : Evidence) :
    review check_2defe9659d0d_4 e = outcome check_2defe9659d0d_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_2defe9659d0d_4.context = .yes ∧ e.party check_2defe9659d0d_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2defe9659d0d_4.action = .yes ∧ qualification check_2defe9659d0d_4 e = .yes :=
  review_iff check_2defe9659d0d_4 e
example : tests check_2defe9659d0d_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第二十六条（节选）　铁路运输企业应当派员对施工现场实行安全监督。
适用语境与履行义务
-/
def check_2defe9659d0d_26 : Rule :=
  ⟨"铁路运输企业", "铁路运输企业", "", "派员对施工现场实行安全监督", .duty⟩
theorem rule_2defe9659d0d_26 (e : Evidence) :
    review check_2defe9659d0d_26 e = outcome check_2defe9659d0d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_2defe9659d0d_26.context = .yes ∧ e.party check_2defe9659d0d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2defe9659d0d_26.action = .yes ∧ qualification check_2defe9659d0d_26 e = .yes :=
  review_iff check_2defe9659d0d_26 e
example : tests check_2defe9659d0d_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第二十七条（节选）　在铁路线路安全保护区外五百米范围内利用塑料薄膜、彩钢瓦、铁皮等轻质材料建造生产生活设施的，其产权人或者管理人应当采取安全措施，加强日常管理，防止其危及铁路安全。
适用语境与履行义务
-/
def check_2defe9659d0d_27 : Rule :=
  ⟨"在铁路线路安全保护区外五百米范围内利用塑料薄膜、彩钢瓦、铁皮等轻质材料建造生产生活设施的", "其产权人或者管理人", "", "采取安全措施，加强日常管理，防止其危及铁路安全", .duty⟩
theorem rule_2defe9659d0d_27 (e : Evidence) :
    review check_2defe9659d0d_27 e = outcome check_2defe9659d0d_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_2defe9659d0d_27.context = .yes ∧ e.party check_2defe9659d0d_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2defe9659d0d_27.action = .yes ∧ qualification check_2defe9659d0d_27 e = .yes :=
  review_iff check_2defe9659d0d_27 e
example : tests check_2defe9659d0d_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第三十条（节选）　在铁路隧道上方中心线两侧各二百米范围内，进行新建山塘、水库、堤坝，开挖河道、干渠，打井取水，钻探、采空等可能影响隧道安全的施工作业，应当事前与铁路运输企业协商一致并签订安全协议，采取措施防止危及铁路安全。
适用语境与履行义务
-/
def check_2defe9659d0d_30 : Rule :=
  ⟨"在铁路隧道上方中心线两侧各二百米范围内，进行新建山塘、水库、堤坝，开挖河道、干渠，打井取水，钻探、采空等可能影响隧道安全的施工作业", "在铁路隧道上方中心线两侧各二百米范围内，进行新建山塘、水库、堤坝，开挖河道、干渠，打井取水，钻探、采空等可能影响隧道安全的施工作业", "", "事前与铁路运输企业协商一致并签订安全协议，采取措施防止危及铁路安全", .duty⟩
theorem rule_2defe9659d0d_30 (e : Evidence) :
    review check_2defe9659d0d_30 e = outcome check_2defe9659d0d_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_2defe9659d0d_30.context = .yes ∧ e.party check_2defe9659d0d_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2defe9659d0d_30.action = .yes ∧ qualification check_2defe9659d0d_30 e = .yes :=
  review_iff check_2defe9659d0d_30 e
example : tests check_2defe9659d0d_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第三十五条（节选）　建设单位、施工单位或者个人设置、拓宽铁路道口、铁路人行过道，应当事前与铁路运输企业协商一致并签订安全协议，确定铁路道口或者铁路人行过道的安全管理责任及费用负担。
适用语境与履行义务
-/
def check_2defe9659d0d_35 : Rule :=
  ⟨"建设单位、施工单位或者个人设置、拓宽铁路道口、铁路人行过道", "建设单位、施工单位或者个人设置、拓宽铁路道口、铁路人行过道", "", "事前与铁路运输企业协商一致并签订安全协议，确定铁路道口或者铁路人行过道的安全管理责任及费用负担", .duty⟩
theorem rule_2defe9659d0d_35 (e : Evidence) :
    review check_2defe9659d0d_35 e = outcome check_2defe9659d0d_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_2defe9659d0d_35.context = .yes ∧ e.party check_2defe9659d0d_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2defe9659d0d_35.action = .yes ∧ qualification check_2defe9659d0d_35 e = .yes :=
  review_iff check_2defe9659d0d_35 e
example : tests check_2defe9659d0d_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第四十四条（节选）　旅客应当遵守铁路运输企业站台管理规定，自觉站在安全线以内，排队依序上车。
适用语境与履行义务
-/
def check_2defe9659d0d_44 : Rule :=
  ⟨"旅客", "旅客", "", "遵守铁路运输企业站台管理规定，自觉站在安全线以内，排队依序上车", .duty⟩
theorem rule_2defe9659d0d_44 (e : Evidence) :
    review check_2defe9659d0d_44 e = outcome check_2defe9659d0d_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_2defe9659d0d_44.context = .yes ∧ e.party check_2defe9659d0d_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2defe9659d0d_44.action = .yes ∧ qualification check_2defe9659d0d_44 e = .yes :=
  review_iff check_2defe9659d0d_44 e
example : tests check_2defe9659d0d_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb330acd4ef0
原文节选
第四十五条（节选）　旅客携带超过规定数量的限制携带物品，或者携带铁路运输企业公告影响公共安全的非管制类生活、生产类器具的，应当配合铁路运输企业采取相应处置措施。
适用语境与履行义务
-/
def check_2defe9659d0d_45 : Rule :=
  ⟨"旅客携带超过规定数量的限制携带物品，或者携带铁路运输企业公告影响公共安全的非管制类生活、生产类器具的", "旅客携带超过规定数量的限制携带物品，或者携带铁路运输企业公告影响公共安全的非管制类生活、生产类器具的", "", "配合铁路运输企业采取相应处置措施", .duty⟩
theorem rule_2defe9659d0d_45 (e : Evidence) :
    review check_2defe9659d0d_45 e = outcome check_2defe9659d0d_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_2defe9659d0d_45.context = .yes ∧ e.party check_2defe9659d0d_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2defe9659d0d_45.action = .yes ∧ qualification check_2defe9659d0d_45 e = .yes :=
  review_iff check_2defe9659d0d_45 e
example : tests check_2defe9659d0d_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第十三条（节选）　防震减灾规划由审批的人民政府负责向社会公布和监督实施，非经法定程序不得修改。
适用语境与禁止行为
-/
def check_1bc0869c33b6_13 : Rule :=
  ⟨"防震减灾规划由审批的人民政府负责向社会公布和监督实施", "非经法定程序", "", "修改", .ban⟩
theorem rule_1bc0869c33b6_13 (e : Evidence) :
    review check_1bc0869c33b6_13 e = outcome check_1bc0869c33b6_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bc0869c33b6_13.context = .yes ∧ e.party check_1bc0869c33b6_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bc0869c33b6_13.action = .yes ∧ qualification check_1bc0869c33b6_13 e = .yes :=
  review_iff check_1bc0869c33b6_13 e
example : tests check_1bc0869c33b6_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第十四条（节选）　县级以上人民政府地震工作主管部门应当根据上级地震监测台网规划，制定本级地震监测台网规划，报本级人民政府批准后实施，并报上一级人民政府地震工作主管部门备案。
适用语境与履行义务
-/
def check_1bc0869c33b6_14 : Rule :=
  ⟨"县级以上人民政府地震工作主管部门", "县级以上人民政府地震工作主管部门", "", "根据上级地震监测台网规划，制定本级地震监测台网规划，报本级人民政府批准后实施，并报上一级人民政府地震工作主管部门备案", .duty⟩
theorem rule_1bc0869c33b6_14 (e : Evidence) :
    review check_1bc0869c33b6_14 e = outcome check_1bc0869c33b6_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bc0869c33b6_14.context = .yes ∧ e.party check_1bc0869c33b6_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bc0869c33b6_14.action = .yes ∧ qualification check_1bc0869c33b6_14 e = .yes :=
  review_iff check_1bc0869c33b6_14 e
example : tests check_1bc0869c33b6_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第十六条（节选）　沿海县级以上人民政府应当加强海域地震监测台网建设，提高近海海域地震监测预测能力。
适用语境与履行义务
-/
def check_1bc0869c33b6_16 : Rule :=
  ⟨"沿海县级以上人民政府", "沿海县级以上人民政府", "", "加强海域地震监测台网建设，提高近海海域地震监测预测能力", .duty⟩
theorem rule_1bc0869c33b6_16 (e : Evidence) :
    review check_1bc0869c33b6_16 e = outcome check_1bc0869c33b6_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bc0869c33b6_16.context = .yes ∧ e.party check_1bc0869c33b6_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bc0869c33b6_16.action = .yes ∧ qualification check_1bc0869c33b6_16 e = .yes :=
  review_iff check_1bc0869c33b6_16 e
example : tests check_1bc0869c33b6_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第二十条（节选）　县级以上人民政府地震工作主管部门应当按照国务院的规定会同同级国土资源、城乡规划主管部门划定地震观测环境保护范围。
适用语境与履行义务
-/
def check_1bc0869c33b6_20 : Rule :=
  ⟨"县级以上人民政府地震工作主管部门", "县级以上人民政府地震工作主管部门", "", "按照国务院的规定会同同级国土资源、城乡规划主管部门划定地震观测环境保护范围", .duty⟩
theorem rule_1bc0869c33b6_20 (e : Evidence) :
    review check_1bc0869c33b6_20 e = outcome check_1bc0869c33b6_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bc0869c33b6_20.context = .yes ∧ e.party check_1bc0869c33b6_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bc0869c33b6_20.action = .yes ∧ qualification check_1bc0869c33b6_20 e = .yes :=
  review_iff check_1bc0869c33b6_20 e
example : tests check_1bc0869c33b6_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第二十七条（节选）　需要提交国务院地震工作主管部门评审的地震安全性评价报告，应当经自治区人民政府地震工作主管部门初审。
适用语境与履行义务
-/
def check_1bc0869c33b6_27 : Rule :=
  ⟨"需要提交国务院地震工作主管部门评审的地震安全性评价报告", "需要提交国务院地震工作主管部门评审的地震安全性评价报告", "", "经自治区人民政府地震工作主管部门初审", .duty⟩
theorem rule_1bc0869c33b6_27 (e : Evidence) :
    review check_1bc0869c33b6_27 e = outcome check_1bc0869c33b6_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bc0869c33b6_27.context = .yes ∧ e.party check_1bc0869c33b6_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bc0869c33b6_27.action = .yes ∧ qualification check_1bc0869c33b6_27 e = .yes :=
  review_iff check_1bc0869c33b6_27 e
example : tests check_1bc0869c33b6_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第三十条（节选）　县级以上人民政府应当加强对已经建成的社会公共基础设施、可能发生严重次生灾害的建设工程以及人员密集场所的建设工程的震害预测，并建立震害评估系统和震害预测数据库。
适用语境与履行义务
-/
def check_1bc0869c33b6_30 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强对已经建成的社会公共基础设施、可能发生严重次生灾害的建设工程以及人员密集场所的建设工程的震害预测，并建立震害评估系统和震害预测数据库", .duty⟩
theorem rule_1bc0869c33b6_30 (e : Evidence) :
    review check_1bc0869c33b6_30 e = outcome check_1bc0869c33b6_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bc0869c33b6_30.context = .yes ∧ e.party check_1bc0869c33b6_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bc0869c33b6_30.action = .yes ∧ qualification check_1bc0869c33b6_30 e = .yes :=
  review_iff check_1bc0869c33b6_30 e
example : tests check_1bc0869c33b6_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第三十九条（节选）　地震灾害事件发生后，自治区人民政府地震工作主管部门应当及时将震情和初判灾情报告自治区人民政府，并通报自治区抗震救灾指挥机构成员单位和受灾地区的市、县人民政府。
适用语境与履行义务
-/
def check_1bc0869c33b6_39 : Rule :=
  ⟨"地震灾害事件发生后", "自治区人民政府地震工作主管部门", "", "及时将震情和初判灾情报告自治区人民政府，并通报自治区抗震救灾指挥机构成员单位和受灾地区的市、县人民政府", .duty⟩
theorem rule_1bc0869c33b6_39 (e : Evidence) :
    review check_1bc0869c33b6_39 e = outcome check_1bc0869c33b6_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bc0869c33b6_39.context = .yes ∧ e.party check_1bc0869c33b6_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bc0869c33b6_39.action = .yes ∧ qualification check_1bc0869c33b6_39 e = .yes :=
  review_iff check_1bc0869c33b6_39 e
example : tests check_1bc0869c33b6_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第四十七条（节选）　地震灾区的县级以上人民政府应当组织发展改革、民族事务、住房城乡建设（规划）、环境保护、文化、地震、宗教事务等有关部门和专家，根据地震灾害损失调查评估结果，制定清理保护方案，明确典型地震遗址、遗迹和文物保护单位以及具有历史价值与民族、宗教特色的建筑物、构筑物的保护范围和措施。
适用语境与履行义务
-/
def check_1bc0869c33b6_47 : Rule :=
  ⟨"地震灾区的县级以上人民政府", "地震灾区的县级以上人民政府", "", "组织发展改革、民族事务、住房城乡建设（规划）、环境保护、文化、地震、宗教事务等有关部门和专家，根据地震灾害损失调查评估结果，制定清理保护方案，明确典型地震遗址、遗迹和文物保护单位以及具有历史价值与民族、宗教特色的建筑物、构筑物的保护范围和措施", .duty⟩
theorem rule_1bc0869c33b6_47 (e : Evidence) :
    review check_1bc0869c33b6_47 e = outcome check_1bc0869c33b6_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_1bc0869c33b6_47.context = .yes ∧ e.party check_1bc0869c33b6_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1bc0869c33b6_47.action = .yes ∧ qualification check_1bc0869c33b6_47 e = .yes :=
  review_iff check_1bc0869c33b6_47 e
example : tests check_1bc0869c33b6_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第七条（节选）　乡(镇)人民政府和街道办事处应当协助县级以上人民政府文化主管部门做好本行政区域内非物质文化遗产的保护、保存工作。
适用语境与履行义务
-/
def check_f7666d3403b1_7 : Rule :=
  ⟨"乡(镇)人民政府和街道办事处", "乡(镇)人民政府和街道办事处", "", "协助县级以上人民政府文化主管部门做好本行政区域内非物质文化遗产的保护、保存工作", .duty⟩
theorem rule_f7666d3403b1_7 (e : Evidence) :
    review check_f7666d3403b1_7 e = outcome check_f7666d3403b1_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7666d3403b1_7.context = .yes ∧ e.party check_f7666d3403b1_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7666d3403b1_7.action = .yes ∧ qualification check_f7666d3403b1_7 e = .yes :=
  review_iff check_f7666d3403b1_7 e
example : tests check_f7666d3403b1_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第三十七条（节选）　文化生态保护区应当以保护区域内的非物质文化遗产为核心，兼顾历史文化名城、名镇、名村、名宅和相关文物的保护，设定保护范围和保护标识，对非物质文化遗产项目、代表性传承人、保护单位予以公布。
适用语境与履行义务
-/
def check_f7666d3403b1_37 : Rule :=
  ⟨"文化生态保护区", "文化生态保护区", "", "以保护区域内的非物质文化遗产为核心，兼顾历史文化名城、名镇、名村、名宅和相关文物的保护，设定保护范围和保护标识，对非物质文化遗产项目、代表性传承人、保护单位予以公布", .duty⟩
theorem rule_f7666d3403b1_37 (e : Evidence) :
    review check_f7666d3403b1_37 e = outcome check_f7666d3403b1_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7666d3403b1_37.context = .yes ∧ e.party check_f7666d3403b1_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7666d3403b1_37.action = .yes ∧ qualification check_f7666d3403b1_37 e = .yes :=
  review_iff check_f7666d3403b1_37 e
example : tests check_f7666d3403b1_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第三十八条（节选）　文化生态保护区内应当设置非物质文化遗产展示场馆或者传习场所。
适用语境与履行义务
-/
def check_f7666d3403b1_38 : Rule :=
  ⟨"文化生态保护区内", "文化生态保护区内", "", "设置非物质文化遗产展示场馆或者传习场所", .duty⟩
theorem rule_f7666d3403b1_38 (e : Evidence) :
    review check_f7666d3403b1_38 e = outcome check_f7666d3403b1_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7666d3403b1_38.context = .yes ∧ e.party check_f7666d3403b1_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7666d3403b1_38.action = .yes ∧ qualification check_f7666d3403b1_38 e = .yes :=
  review_iff check_f7666d3403b1_38 e
example : tests check_f7666d3403b1_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第七条（节选）　县级以上人民代表大会常务委员会在开展预算审查监督工作中发现的问题涉及下级人民政府的，可以与下级人民代表大会常务委员会协同开展监督。
适用语境与选择办理
-/
def check_716111822760_7 : Rule :=
  ⟨"县级以上人民代表大会常务委员会在开展预算审查监督工作中发现的问题涉及下级人民政府的", "县级以上人民代表大会常务委员会在开展预算审查监督工作中发现的问题涉及下级人民政府的", "", "与下级人民代表大会常务委员会协同开展监督", .choice⟩
theorem rule_716111822760_7 (e : Evidence) :
    review check_716111822760_7 e = outcome check_716111822760_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_716111822760_7.context = .yes ∧ e.party check_716111822760_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_716111822760_7.action = .yes ∧ qualification check_716111822760_7 e = .yes :=
  review_iff check_716111822760_7 e
example : tests check_716111822760_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第十七条（节选）　县级以上人民代表大会财政经济委员会对预算草案进行初步审查时，应当结合人民代表大会常务委员会年度监督工作重点、人大代表和人民群众关心的热点难点问题、审计查出问题等，对有关支出预算和政策开展专题审议。
适用语境与履行义务
-/
def check_716111822760_17 : Rule :=
  ⟨"县级以上人民代表大会财政经济委员会对预算草案进行初步审查时", "县级以上人民代表大会财政经济委员会对预算草案进行初步审查时", "", "结合人民代表大会常务委员会年度监督工作重点、人大代表和人民群众关心的热点难点问题、审计查出问题等，对有关支出预算和政策开展专题审议", .duty⟩
theorem rule_716111822760_17 (e : Evidence) :
    review check_716111822760_17 e = outcome check_716111822760_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_716111822760_17.context = .yes ∧ e.party check_716111822760_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_716111822760_17.action = .yes ∧ qualification check_716111822760_17 e = .yes :=
  review_iff check_716111822760_17 e
example : tests check_716111822760_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第三十六条（节选）　县级以上人民政府财政部门编制的本级决算草案，经本级人民政府审计机关审计后，本级人民政府应当在每年六月至九月期间提请本级人民代表大会常务委员会审查和批准。
适用语境与履行义务
-/
def check_716111822760_36 : Rule :=
  ⟨"县级以上人民政府财政部门编制的本级决算草案，经本级人民政府审计机关审计后", "本级人民政府", "", "在每年六月至九月期间提请本级人民代表大会常务委员会审查和批准", .duty⟩
theorem rule_716111822760_36 (e : Evidence) :
    review check_716111822760_36 e = outcome check_716111822760_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_716111822760_36.context = .yes ∧ e.party check_716111822760_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_716111822760_36.action = .yes ∧ qualification check_716111822760_36 e = .yes :=
  review_iff check_716111822760_36 e
example : tests check_716111822760_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第三十七条（节选）　决算报告的内容应当满足本条例第四十条第二款规定的重点审查需要。
适用语境与履行义务
-/
def check_716111822760_37 : Rule :=
  ⟨"决算报告的内容", "决算报告的内容", "", "满足本条例第四十条第二款规定的重点审查需要", .duty⟩
theorem rule_716111822760_37 (e : Evidence) :
    review check_716111822760_37 e = outcome check_716111822760_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_716111822760_37.context = .yes ∧ e.party check_716111822760_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_716111822760_37.action = .yes ∧ qualification check_716111822760_37 e = .yes :=
  review_iff check_716111822760_37 e
example : tests check_716111822760_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第四十五条（节选）　根据需要，县级以上人民代表大会常务委员会可以听取存在审计查出问题责任部门单位的整改情况报告。
适用语境与选择办理
-/
def check_716111822760_45 : Rule :=
  ⟨"根据需要", "县级以上人民代表大会常务委员会", "", "听取存在审计查出问题责任部门单位的整改情况报告", .choice⟩
theorem rule_716111822760_45 (e : Evidence) :
    review check_716111822760_45 e = outcome check_716111822760_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_716111822760_45.context = .yes ∧ e.party check_716111822760_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_716111822760_45.action = .yes ∧ qualification check_716111822760_45 e = .yes :=
  review_iff check_716111822760_45 e
example : tests check_716111822760_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《广西壮族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
原文节选
第五十五条（节选）　县级以上人民政府及其部门门户网站应当设立预算公开专栏，便于公众查询，并保持长期公开状态。
适用语境与履行义务
-/
def check_716111822760_55 : Rule :=
  ⟨"县级以上人民政府及其部门门户网站", "县级以上人民政府及其部门门户网站", "", "设立预算公开专栏，便于公众查询，并保持长期公开状态", .duty⟩
theorem rule_716111822760_55 (e : Evidence) :
    review check_716111822760_55 e = outcome check_716111822760_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_716111822760_55.context = .yes ∧ e.party check_716111822760_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_716111822760_55.action = .yes ∧ qualification check_716111822760_55 e = .yes :=
  review_iff check_716111822760_55 e
example : tests check_716111822760_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc55bf55e63da
原文节选
第三条（节选）　县级以上人民政府教育行政部门应当健全中小学生安全教育管理制度，指导督促中小学校落实在校期间预防溺水主体责任，普及预防溺水安全知识，牵头推广中小学校游泳技能教育，完善家校安全联系机制。
适用语境与履行义务
-/
def check_2ede376892dc_3 : Rule :=
  ⟨"县级以上人民政府教育行政部门", "县级以上人民政府教育行政部门", "", "健全中小学生安全教育管理制度，指导督促中小学校落实在校期间预防溺水主体责任，普及预防溺水安全知识，牵头推广中小学校游泳技能教育，完善家校安全联系机制", .duty⟩
theorem rule_2ede376892dc_3 (e : Evidence) :
    review check_2ede376892dc_3 e = outcome check_2ede376892dc_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ede376892dc_3.context = .yes ∧ e.party check_2ede376892dc_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ede376892dc_3.action = .yes ∧ qualification check_2ede376892dc_3 e = .yes :=
  review_iff check_2ede376892dc_3 e
example : tests check_2ede376892dc_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc55bf55e63da
原文节选
第五条（节选）　共同生活的具有完全民事行为能力的其他家庭成员应当协助监护人履行预防溺水职责。
适用语境与履行义务
-/
def check_2ede376892dc_5 : Rule :=
  ⟨"共同生活的具有完全民事行为能力的其他家庭成员", "共同生活的具有完全民事行为能力的其他家庭成员", "", "协助监护人履行预防溺水职责", .duty⟩
theorem rule_2ede376892dc_5 (e : Evidence) :
    review check_2ede376892dc_5 e = outcome check_2ede376892dc_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ede376892dc_5.context = .yes ∧ e.party check_2ede376892dc_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ede376892dc_5.action = .yes ∧ qualification check_2ede376892dc_5 e = .yes :=
  review_iff check_2ede376892dc_5 e
example : tests check_2ede376892dc_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc55bf55e63da
原文节选
第七条（节选）　游泳场所、水上游乐场应当按照规定采取相应安全措施。
适用语境与履行义务
-/
def check_2ede376892dc_7 : Rule :=
  ⟨"游泳场所、水上游乐场", "游泳场所、水上游乐场", "", "按照规定采取相应安全措施", .duty⟩
theorem rule_2ede376892dc_7 (e : Evidence) :
    review check_2ede376892dc_7 e = outcome check_2ede376892dc_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ede376892dc_7.context = .yes ∧ e.party check_2ede376892dc_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ede376892dc_7.action = .yes ∧ qualification check_2ede376892dc_7 e = .yes :=
  review_iff check_2ede376892dc_7 e
example : tests check_2ede376892dc_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc55bf55e63da
原文节选
第十条（节选）　县级以上人民政府应当将游泳设施建设纳入本行政区域体育发展专项规划，并组织实施。
适用语境与履行义务
-/
def check_2ede376892dc_10 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将游泳设施建设纳入本行政区域体育发展专项规划，并组织实施", .duty⟩
theorem rule_2ede376892dc_10 (e : Evidence) :
    review check_2ede376892dc_10 e = outcome check_2ede376892dc_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ede376892dc_10.context = .yes ∧ e.party check_2ede376892dc_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ede376892dc_10.action = .yes ∧ qualification check_2ede376892dc_10 e = .yes :=
  review_iff check_2ede376892dc_10 e
example : tests check_2ede376892dc_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第十条（节选）　各级人民政府以及有关部门、学校、未成年人的父母或者其他监护人应当依法履行职责，保障未成年人接受义务教育的权利，保证适龄的未成年人完成法律规定的义务教育，防止未成年人失学、辍学。
适用语境与履行义务
-/
def check_7fb4ee274020_10 : Rule :=
  ⟨"各级人民政府以及有关部门、学校、未成年人的父母或者其他监护人", "各级人民政府以及有关部门、学校、未成年人的父母或者其他监护人", "", "依法履行职责，保障未成年人接受义务教育的权利，保证适龄的未成年人完成法律规定的义务教育，防止未成年人失学、辍学", .duty⟩
theorem rule_7fb4ee274020_10 (e : Evidence) :
    review check_7fb4ee274020_10 e = outcome check_7fb4ee274020_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fb4ee274020_10.context = .yes ∧ e.party check_7fb4ee274020_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fb4ee274020_10.action = .yes ∧ qualification check_7fb4ee274020_10 e = .yes :=
  review_iff check_7fb4ee274020_10 e
example : tests check_7fb4ee274020_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第二十四条（节选）　学校工作人员发现学生欺凌行为的，应当及时制止、报告。
适用语境与履行义务
-/
def check_7fb4ee274020_24 : Rule :=
  ⟨"学校工作人员发现学生欺凌行为的", "学校工作人员发现学生欺凌行为的", "", "及时制止、报告", .duty⟩
theorem rule_7fb4ee274020_24 (e : Evidence) :
    review check_7fb4ee274020_24 e = outcome check_7fb4ee274020_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fb4ee274020_24.context = .yes ∧ e.party check_7fb4ee274020_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fb4ee274020_24.action = .yes ∧ qualification check_7fb4ee274020_24 e = .yes :=
  review_iff check_7fb4ee274020_24 e
example : tests check_7fb4ee274020_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第二十六条（节选）　对有严重不良行为的未成年人，其父母或者其他监护人、学校应当加强日常心理、行为等方面情况的沟通，强化家庭监护和学校教育的协作配合。
适用语境与履行义务
-/
def check_7fb4ee274020_26 : Rule :=
  ⟨"对有严重不良行为的未成年人", "其父母或者其他监护人、学校", "", "加强日常心理、行为等方面情况的沟通，强化家庭监护和学校教育的协作配合", .duty⟩
theorem rule_7fb4ee274020_26 (e : Evidence) :
    review check_7fb4ee274020_26 e = outcome check_7fb4ee274020_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fb4ee274020_26.context = .yes ∧ e.party check_7fb4ee274020_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fb4ee274020_26.action = .yes ∧ qualification check_7fb4ee274020_26 e = .yes :=
  review_iff check_7fb4ee274020_26 e
example : tests check_7fb4ee274020_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第三十九条（节选）　执行机关应当创设远程视频等多种探视途径，为父母或者其他监护人提供探视便利条件。
适用语境与履行义务
-/
def check_7fb4ee274020_39 : Rule :=
  ⟨"执行机关", "执行机关", "", "创设远程视频等多种探视途径，为父母或者其他监护人提供探视便利条件", .duty⟩
theorem rule_7fb4ee274020_39 (e : Evidence) :
    review check_7fb4ee274020_39 e = outcome check_7fb4ee274020_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fb4ee274020_39.context = .yes ∧ e.party check_7fb4ee274020_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fb4ee274020_39.action = .yes ∧ qualification check_7fb4ee274020_39 e = .yes :=
  review_iff check_7fb4ee274020_39 e
example : tests check_7fb4ee274020_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第四十二条（节选）　未成年人解除社区矫正的，社区矫正机构应当告知其安置帮教有关规定，并与安置帮教工作部门妥善交接，协助落实或者解决其就学、就业等问题。
适用语境与履行义务
-/
def check_7fb4ee274020_42 : Rule :=
  ⟨"未成年人解除社区矫正的", "社区矫正机构", "", "告知其安置帮教有关规定，并与安置帮教工作部门妥善交接，协助落实或者解决其就学、就业等问题", .duty⟩
theorem rule_7fb4ee274020_42 (e : Evidence) :
    review check_7fb4ee274020_42 e = outcome check_7fb4ee274020_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_7fb4ee274020_42.context = .yes ∧ e.party check_7fb4ee274020_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7fb4ee274020_42.action = .yes ∧ qualification check_7fb4ee274020_42 e = .yes :=
  review_iff check_7fb4ee274020_42 e
example : tests check_7fb4ee274020_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第七条（节选）　风景名胜区工作应当坚持严格保护、统一规划、统一管理、合理开发、永续利用的方针。
适用语境与履行义务
-/
def check_ad85c9b891b0_7 : Rule :=
  ⟨"风景名胜区工作", "风景名胜区工作", "", "坚持严格保护、统一规划、统一管理、合理开发、永续利用的方针", .duty⟩
theorem rule_ad85c9b891b0_7 (e : Evidence) :
    review check_ad85c9b891b0_7 e = outcome check_ad85c9b891b0_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad85c9b891b0_7.context = .yes ∧ e.party check_ad85c9b891b0_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad85c9b891b0_7.action = .yes ∧ qualification check_ad85c9b891b0_7 e = .yes :=
  review_iff check_ad85c9b891b0_7 e
example : tests check_ad85c9b891b0_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第十四条（节选）　风景名胜区应当编制总体规划和详细规划。
适用语境与履行义务
-/
def check_ad85c9b891b0_14 : Rule :=
  ⟨"风景名胜区", "风景名胜区", "", "编制总体规划和详细规划", .duty⟩
theorem rule_ad85c9b891b0_14 (e : Evidence) :
    review check_ad85c9b891b0_14 e = outcome check_ad85c9b891b0_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad85c9b891b0_14.context = .yes ∧ e.party check_ad85c9b891b0_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad85c9b891b0_14.action = .yes ∧ qualification check_ad85c9b891b0_14 e = .yes :=
  review_iff check_ad85c9b891b0_14 e
example : tests check_ad85c9b891b0_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第十七条（节选）　编制风景名胜区规划，应当通过招标、投标的方式选择具有相应规划设计资质等级的单位承担。
适用语境与履行义务
-/
def check_ad85c9b891b0_17 : Rule :=
  ⟨"编制风景名胜区规划", "编制风景名胜区规划", "", "通过招标、投标的方式选择具有相应规划设计资质等级的单位承担", .duty⟩
theorem rule_ad85c9b891b0_17 (e : Evidence) :
    review check_ad85c9b891b0_17 e = outcome check_ad85c9b891b0_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad85c9b891b0_17.context = .yes ∧ e.party check_ad85c9b891b0_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad85c9b891b0_17.action = .yes ∧ qualification check_ad85c9b891b0_17 e = .yes :=
  review_iff check_ad85c9b891b0_17 e
example : tests check_ad85c9b891b0_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第二十一条（节选）　风景名胜区的各项开发、建设活动应当根据已经批准的风景名胜区规划进行。
适用语境与履行义务
-/
def check_ad85c9b891b0_21 : Rule :=
  ⟨"风景名胜区的各项开发、建设活动", "风景名胜区的各项开发、建设活动", "", "根据已经批准的风景名胜区规划进行", .duty⟩
theorem rule_ad85c9b891b0_21 (e : Evidence) :
    review check_ad85c9b891b0_21 e = outcome check_ad85c9b891b0_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad85c9b891b0_21.context = .yes ∧ e.party check_ad85c9b891b0_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad85c9b891b0_21.action = .yes ∧ qualification check_ad85c9b891b0_21 e = .yes :=
  review_iff check_ad85c9b891b0_21 e
example : tests check_ad85c9b891b0_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第二十三条（节选）　在风景名胜区及其外围保护地带内，不得违反规划建设与景观和游览无关或者破坏景观、妨碍游览的项目和设施。
适用语境与禁止行为
-/
def check_ad85c9b891b0_23 : Rule :=
  ⟨"在风景名胜区及其外围保护地带内", "在风景名胜区及其外围保护地带内", "", "违反规划建设与景观和游览无关或者破坏景观、妨碍游览的项目和设施", .ban⟩
theorem rule_ad85c9b891b0_23 (e : Evidence) :
    review check_ad85c9b891b0_23 e = outcome check_ad85c9b891b0_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad85c9b891b0_23.context = .yes ∧ e.party check_ad85c9b891b0_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad85c9b891b0_23.action = .yes ∧ qualification check_ad85c9b891b0_23 e = .yes :=
  review_iff check_ad85c9b891b0_23 e
example : tests check_ad85c9b891b0_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5aac2252c2b
原文节选
第二十七条（节选）　设在风景名胜区内的单位，应当依照有关法律、法规的规定，认真履行各自职责，并服从风景名胜区管理机构对风景名胜区的管理。
适用语境与履行义务
-/
def check_ad85c9b891b0_27 : Rule :=
  ⟨"设在风景名胜区内的单位", "设在风景名胜区内的单位", "", "依照有关法律、法规的规定，认真履行各自职责，并服从风景名胜区管理机构对风景名胜区的管理", .duty⟩
theorem rule_ad85c9b891b0_27 (e : Evidence) :
    review check_ad85c9b891b0_27 e = outcome check_ad85c9b891b0_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad85c9b891b0_27.context = .yes ∧ e.party check_ad85c9b891b0_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad85c9b891b0_27.action = .yes ∧ qualification check_ad85c9b891b0_27 e = .yes :=
  review_iff check_ad85c9b891b0_27 e
example : tests check_ad85c9b891b0_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第八条（节选）　任何组织或者个人都有权对食品小作坊、小餐饮和食品摊贩生产经营活动中的违法行为进行投诉、举报。
适用语境与行使权利
-/
def check_a5651f64cedf_8 : Rule :=
  ⟨"任何组织或者个人都", "任何组织或者个人都", "", "对食品小作坊、小餐饮和食品摊贩生产经营活动中的违法行为进行投诉、举报", .right⟩
theorem rule_a5651f64cedf_8 (e : Evidence) :
    review check_a5651f64cedf_8 e = outcome check_a5651f64cedf_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5651f64cedf_8.context = .yes ∧ e.party check_a5651f64cedf_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5651f64cedf_8.action = .yes ∧ qualification check_a5651f64cedf_8 e = .yes :=
  review_iff check_a5651f64cedf_8 e
example : tests check_a5651f64cedf_8 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第九条（节选）　食品小作坊应当依法办理营业执照，并取得食品小作坊登记证。
适用语境与履行义务
-/
def check_a5651f64cedf_9 : Rule :=
  ⟨"食品小作坊", "食品小作坊", "", "依法办理营业执照，并取得食品小作坊登记证", .duty⟩
theorem rule_a5651f64cedf_9 (e : Evidence) :
    review check_a5651f64cedf_9 e = outcome check_a5651f64cedf_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5651f64cedf_9.context = .yes ∧ e.party check_a5651f64cedf_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5651f64cedf_9.action = .yes ∧ qualification check_a5651f64cedf_9 e = .yes :=
  review_iff check_a5651f64cedf_9 e
example : tests check_a5651f64cedf_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区食品小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b6f0f70171b72115b10037
原文节选
第十一条（节选）　食品小作坊不得生产加工食品小作坊登记证载明的品种范围以外的食品。
适用语境与禁止行为
-/
def check_a5651f64cedf_11 : Rule :=
  ⟨"食品小作坊", "食品小作坊", "", "生产加工食品小作坊登记证载明的品种范围以外的食品", .ban⟩
theorem rule_a5651f64cedf_11 (e : Evidence) :
    review check_a5651f64cedf_11 e = outcome check_a5651f64cedf_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5651f64cedf_11.context = .yes ∧ e.party check_a5651f64cedf_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5651f64cedf_11.action = .yes ∧ qualification check_a5651f64cedf_11 e = .yes :=
  review_iff check_a5651f64cedf_11 e
example : tests check_a5651f64cedf_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第四条（节选）　高新区的建设和发展应当坚持经济建设、文化建设、社会建设和生态文明建设相协调的原则。
适用语境与履行义务
-/
def check_11b5f0992d8d_4 : Rule :=
  ⟨"高新区的建设和发展", "高新区的建设和发展", "", "坚持经济建设、文化建设、社会建设和生态文明建设相协调的原则", .duty⟩
theorem rule_11b5f0992d8d_4 (e : Evidence) :
    review check_11b5f0992d8d_4 e = outcome check_11b5f0992d8d_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_11b5f0992d8d_4.context = .yes ∧ e.party check_11b5f0992d8d_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11b5f0992d8d_4.action = .yes ∧ qualification check_11b5f0992d8d_4 e = .yes :=
  review_iff check_11b5f0992d8d_4 e
example : tests check_11b5f0992d8d_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第十六条（节选）　对涉及高新区内国有土地使用权的出让、转让、抵押、收回、注销，高新区以及所在地的市自然资源主管部门应当优先办理。
限定方式与履行义务
-/
def check_11b5f0992d8d_16 : Rule :=
  ⟨"对涉及高新区内国有土地使用权的出让、转让、抵押、收回、注销", "高新区以及所在地的市自然资源主管部门", "优先", "办理", .duty⟩
theorem rule_11b5f0992d8d_16 (e : Evidence) :
    review check_11b5f0992d8d_16 e = outcome check_11b5f0992d8d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_11b5f0992d8d_16.context = .yes ∧ e.party check_11b5f0992d8d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11b5f0992d8d_16.action = .yes ∧ qualification check_11b5f0992d8d_16 e = .yes :=
  review_iff check_11b5f0992d8d_16 e
example : tests check_11b5f0992d8d_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第十八条（节选）　高新区在发展高新技术产业的同时，应当积极培育战略性新兴产业。
适用语境与履行义务
-/
def check_11b5f0992d8d_18 : Rule :=
  ⟨"高新区在发展高新技术产业的同时", "高新区在发展高新技术产业的同时", "", "积极培育战略性新兴产业", .duty⟩
theorem rule_11b5f0992d8d_18 (e : Evidence) :
    review check_11b5f0992d8d_18 e = outcome check_11b5f0992d8d_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_11b5f0992d8d_18.context = .yes ∧ e.party check_11b5f0992d8d_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11b5f0992d8d_18.action = .yes ∧ qualification check_11b5f0992d8d_18 e = .yes :=
  review_iff check_11b5f0992d8d_18 e
example : tests check_11b5f0992d8d_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第二十九条（节选）　鼓励各类人才在高新区开展创新创业活动，有关部门应当在工作条件、户口迁入、生活安置、配偶安置、子女入学、出入境等方面提供优惠或者便利条件。
适用语境与履行义务
-/
def check_11b5f0992d8d_29 : Rule :=
  ⟨"鼓励各类人才在高新区开展创新创业活动", "有关部门", "", "在工作条件、户口迁入、生活安置、配偶安置、子女入学、出入境等方面提供优惠或者便利条件", .duty⟩
theorem rule_11b5f0992d8d_29 (e : Evidence) :
    review check_11b5f0992d8d_29 e = outcome check_11b5f0992d8d_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_11b5f0992d8d_29.context = .yes ∧ e.party check_11b5f0992d8d_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11b5f0992d8d_29.action = .yes ∧ qualification check_11b5f0992d8d_29 e = .yes :=
  review_iff check_11b5f0992d8d_29 e
example : tests check_11b5f0992d8d_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b074713004530
原文节选
第三十五条（节选）　高新区所在地的市人民政府及其有关部门对高新区内的企业和其他组织开展生产经营以及其他相关活动而办理有关行政许可、非行政许可审批、年检和其他服务、管理事项时，应当通过明确权限、简化程序、减少层级、下放权力、优化流程等方式提高行政管理和服务水平。
适用语境与履行义务
-/
def check_11b5f0992d8d_35 : Rule :=
  ⟨"高新区所在地的市人民政府及其有关部门对高新区内的企业和其他组织开展生产经营以及其他相关活动而办理有关行政许可、非行政许可审批、年检和其他服务、管理事项时", "高新区所在地的市人民政府及其有关部门对高新区内的企业和其他组织开展生产经营以及其他相关活动而办理有关行政许可、非行政许可审批、年检和其他服务、管理事项时", "", "通过明确权限、简化程序、减少层级、下放权力、优化流程等方式提高行政管理和服务水平", .duty⟩
theorem rule_11b5f0992d8d_35 (e : Evidence) :
    review check_11b5f0992d8d_35 e = outcome check_11b5f0992d8d_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_11b5f0992d8d_35.context = .yes ∧ e.party check_11b5f0992d8d_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_11b5f0992d8d_35.action = .yes ∧ qualification check_11b5f0992d8d_35 e = .yes :=
  review_iff check_11b5f0992d8d_35 e
example : tests check_11b5f0992d8d_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第十条（节选）　高速公路附属设施应当按照国家和自治区规定的程序、标准，与高速公路项目主体工程同步设计、同步建设、同步验收交付使用。
适用语境与履行义务
-/
def check_a940fc36abe8_10 : Rule :=
  ⟨"高速公路附属设施", "高速公路附属设施", "", "按照国家和自治区规定的程序、标准，与高速公路项目主体工程同步设计、同步建设、同步验收交付使用", .duty⟩
theorem rule_a940fc36abe8_10 (e : Evidence) :
    review check_a940fc36abe8_10 e = outcome check_a940fc36abe8_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_a940fc36abe8_10.context = .yes ∧ e.party check_a940fc36abe8_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a940fc36abe8_10.action = .yes ∧ qualification check_a940fc36abe8_10 e = .yes :=
  review_iff check_a940fc36abe8_10 e
example : tests check_a940fc36abe8_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第十八条（节选）　高速公路经营者在服务区、停车区应当提供停车、休息、如厕、饮水、交通信息查询等免费服务。
适用语境与履行义务
-/
def check_a940fc36abe8_18 : Rule :=
  ⟨"高速公路经营者在服务区、停车区", "高速公路经营者在服务区、停车区", "", "提供停车、休息、如厕、饮水、交通信息查询等免费服务", .duty⟩
theorem rule_a940fc36abe8_18 (e : Evidence) :
    review check_a940fc36abe8_18 e = outcome check_a940fc36abe8_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_a940fc36abe8_18.context = .yes ∧ e.party check_a940fc36abe8_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a940fc36abe8_18.action = .yes ∧ qualification check_a940fc36abe8_18 e = .yes :=
  review_iff check_a940fc36abe8_18 e
example : tests check_a940fc36abe8_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第三十条（节选）　高速公路经营者应当按照国家和自治区的规定，建立健全互联互通的养护管理信息系统。
适用语境与履行义务
-/
def check_a940fc36abe8_30 : Rule :=
  ⟨"高速公路经营者", "高速公路经营者", "", "按照国家和自治区的规定，建立健全互联互通的养护管理信息系统", .duty⟩
theorem rule_a940fc36abe8_30 (e : Evidence) :
    review check_a940fc36abe8_30 e = outcome check_a940fc36abe8_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_a940fc36abe8_30.context = .yes ∧ e.party check_a940fc36abe8_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a940fc36abe8_30.action = .yes ∧ qualification check_a940fc36abe8_30 e = .yes :=
  review_iff check_a940fc36abe8_30 e
example : tests check_a940fc36abe8_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第三十四条（节选）　自治区人民政府交通运输主管部门应当对执行高速公路监督检查任务的专用车辆使用情况进行监督检查。
适用语境与履行义务
-/
def check_a940fc36abe8_34 : Rule :=
  ⟨"自治区人民政府交通运输主管部门", "自治区人民政府交通运输主管部门", "", "对执行高速公路监督检查任务的专用车辆使用情况进行监督检查", .duty⟩
theorem rule_a940fc36abe8_34 (e : Evidence) :
    review check_a940fc36abe8_34 e = outcome check_a940fc36abe8_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_a940fc36abe8_34.context = .yes ∧ e.party check_a940fc36abe8_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a940fc36abe8_34.action = .yes ∧ qualification check_a940fc36abe8_34 e = .yes :=
  review_iff check_a940fc36abe8_34 e
example : tests check_a940fc36abe8_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《广西壮族自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c5a17050065
原文节选
第四十条（节选）　高速公路经营者应当积极配合，及时将有关交通管制信息向社会公告。
适用语境与履行义务
-/
def check_a940fc36abe8_40 : Rule :=
  ⟨"高速公路经营者", "高速公路经营者", "", "积极配合，及时将有关交通管制信息向社会公告", .duty⟩
theorem rule_a940fc36abe8_40 (e : Evidence) :
    review check_a940fc36abe8_40 e = outcome check_a940fc36abe8_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_a940fc36abe8_40.context = .yes ∧ e.party check_a940fc36abe8_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a940fc36abe8_40.action = .yes ∧ qualification check_a940fc36abe8_40 e = .yes :=
  review_iff check_a940fc36abe8_40 e
example : tests check_a940fc36abe8_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
