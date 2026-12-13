import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第十九条（节选）　各级人民政府制定发布的行政规范性文件，应当报本级人民代表大会常务委员会和上一级人民政府备案。
适用语境与履行义务
-/
def check_59a581020a34_19 : Rule :=
  ⟨"各级人民政府制定发布的行政规范性文件", "各级人民政府制定发布的行政规范性文件", "", "报本级人民代表大会常务委员会和上一级人民政府备案", .duty⟩
theorem rule_59a581020a34_19 (e : Evidence) :
    review check_59a581020a34_19 e = outcome check_59a581020a34_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_59a581020a34_19.context = .yes ∧ e.party check_59a581020a34_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59a581020a34_19.action = .yes ∧ qualification check_59a581020a34_19 e = .yes :=
  review_iff check_59a581020a34_19 e
example : tests check_59a581020a34_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第二十三条（节选）　行政执法监督机关或者监督机构根据本条例实施监督时，被监督的行政执法主体或者行政执法人员应当如实报告有关情况，并提供有关资料。
适用语境与履行义务
-/
def check_59a581020a34_23 : Rule :=
  ⟨"行政执法监督机关或者监督机构根据本条例实施监督时", "被监督的行政执法主体或者行政执法人员", "", "如实报告有关情况，并提供有关资料", .duty⟩
theorem rule_59a581020a34_23 (e : Evidence) :
    review check_59a581020a34_23 e = outcome check_59a581020a34_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_59a581020a34_23.context = .yes ∧ e.party check_59a581020a34_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59a581020a34_23.action = .yes ∧ qualification check_59a581020a34_23 e = .yes :=
  review_iff check_59a581020a34_23 e
example : tests check_59a581020a34_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第二十五条（节选）　行政执法主体收到《行政执法监督决定书》后，应当立即执行，并将执行情况在三十日内向作出行政执法监督决定的机关报告。
适用语境与履行义务
-/
def check_59a581020a34_25 : Rule :=
  ⟨"行政执法主体收到《行政执法监督决定书》后", "行政执法主体收到《行政执法监督决定书》后", "", "立即执行，并将执行情况在三十日内向作出行政执法监督决定的机关报告", .duty⟩
theorem rule_59a581020a34_25 (e : Evidence) :
    review check_59a581020a34_25 e = outcome check_59a581020a34_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_59a581020a34_25.context = .yes ∧ e.party check_59a581020a34_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_59a581020a34_25.action = .yes ∧ qualification check_59a581020a34_25 e = .yes :=
  review_iff check_59a581020a34_25 e
example : tests check_59a581020a34_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区进出口商品检验监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca1e4e0ad3
原文节选
第十二条（节选）　车辆所有者应当于车辆质量保证期满前30日内，将质量情况报宁夏商检机构备案。
适用语境与履行义务
-/
def check_f48e19602511_12 : Rule :=
  ⟨"车辆所有者", "车辆所有者", "", "于车辆质量保证期满前30日内，将质量情况报宁夏商检机构备案", .duty⟩
theorem rule_f48e19602511_12 (e : Evidence) :
    review check_f48e19602511_12 e = outcome check_f48e19602511_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f48e19602511_12.context = .yes ∧ e.party check_f48e19602511_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f48e19602511_12.action = .yes ∧ qualification check_f48e19602511_12 e = .yes :=
  review_iff check_f48e19602511_12 e
example : tests check_f48e19602511_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第六条（节选）　县级以上人民政府应当建立健全道路交通安全责任制和交通安全工作协调机制，将道路交通安全工作纳入安全生产和社会管理综合治理考核，定期组织评价交通安全状况。
适用语境与履行义务
-/
def check_50e39f718b2e_6 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立健全道路交通安全责任制和交通安全工作协调机制，将道路交通安全工作纳入安全生产和社会管理综合治理考核，定期组织评价交通安全状况", .duty⟩
theorem rule_50e39f718b2e_6 (e : Evidence) :
    review check_50e39f718b2e_6 e = outcome check_50e39f718b2e_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_6.context = .yes ∧ e.party check_50e39f718b2e_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_6.action = .yes ∧ qualification check_50e39f718b2e_6 e = .yes :=
  review_iff check_50e39f718b2e_6 e
example : tests check_50e39f718b2e_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第二十九条（节选）　使用道路停车泊位不得收取任何费用。
适用语境与禁止行为
-/
def check_50e39f718b2e_29 : Rule :=
  ⟨"使用道路停车泊位", "使用道路停车泊位", "", "收取任何费用", .ban⟩
theorem rule_50e39f718b2e_29 (e : Evidence) :
    review check_50e39f718b2e_29 e = outcome check_50e39f718b2e_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_29.context = .yes ∧ e.party check_50e39f718b2e_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_29.action = .yes ∧ qualification check_50e39f718b2e_29 e = .yes :=
  review_iff check_50e39f718b2e_29 e
example : tests check_50e39f718b2e_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第四十八条（节选）　在设置出租汽车临时停靠站（位）的地点，出租汽车临时停车上下乘客后，应当立即驶离。
限定方式与履行义务
-/
def check_50e39f718b2e_48 : Rule :=
  ⟨"在设置出租汽车临时停靠站（位）的地点，出租汽车临时停车上下乘客后", "在设置出租汽车临时停靠站（位）的地点，出租汽车临时停车上下乘客后", "立即", "驶离", .duty⟩
theorem rule_50e39f718b2e_48 (e : Evidence) :
    review check_50e39f718b2e_48 e = outcome check_50e39f718b2e_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_50e39f718b2e_48.context = .yes ∧ e.party check_50e39f718b2e_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50e39f718b2e_48.action = .yes ∧ qualification check_50e39f718b2e_48 e = .yes :=
  review_iff check_50e39f718b2e_48 e
example : tests check_50e39f718b2e_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第三条（节选）　各级人民政府应当设立预防未成年人犯罪工作协调机构，完善制度，组织、协调有关部门和其他社会组织，做好本行政区域预防未成年人犯罪工作。
适用语境与履行义务
-/
def check_73080d1649fa_3 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "设立预防未成年人犯罪工作协调机构，完善制度，组织、协调有关部门和其他社会组织，做好本行政区域预防未成年人犯罪工作", .duty⟩
theorem rule_73080d1649fa_3 (e : Evidence) :
    review check_73080d1649fa_3 e = outcome check_73080d1649fa_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_73080d1649fa_3.context = .yes ∧ e.party check_73080d1649fa_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73080d1649fa_3.action = .yes ∧ qualification check_73080d1649fa_3 e = .yes :=
  review_iff check_73080d1649fa_3 e
example : tests check_73080d1649fa_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第四条（节选）　各级人民政府应当将预防未成年人犯罪工作经费列入本级财政预算。
适用语境与履行义务
-/
def check_73080d1649fa_4 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "将预防未成年人犯罪工作经费列入本级财政预算", .duty⟩
theorem rule_73080d1649fa_4 (e : Evidence) :
    review check_73080d1649fa_4 e = outcome check_73080d1649fa_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_73080d1649fa_4.context = .yes ∧ e.party check_73080d1649fa_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73080d1649fa_4.action = .yes ∧ qualification check_73080d1649fa_4 e = .yes :=
  review_iff check_73080d1649fa_4 e
example : tests check_73080d1649fa_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第八条（节选）　离异的父母双方对未成年子女都有抚养教育的义务，任何一方不得因离异而放弃履行管教子女的义务。
适用语境与禁止行为
-/
def check_73080d1649fa_8 : Rule :=
  ⟨"离异的父母双方对未成年子女都有抚养教育的义务", "任何一方", "", "因离异而放弃履行管教子女的义务", .ban⟩
theorem rule_73080d1649fa_8 (e : Evidence) :
    review check_73080d1649fa_8 e = outcome check_73080d1649fa_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_73080d1649fa_8.context = .yes ∧ e.party check_73080d1649fa_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73080d1649fa_8.action = .yes ∧ qualification check_73080d1649fa_8 e = .yes :=
  review_iff check_73080d1649fa_8 e
example : tests check_73080d1649fa_8 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第十三条（节选）　学校应当建立健全与家长联系的制度，及时反映和了解未成年学生的情况，指导和帮助未成年学生的父母或者其他监护人学习和采取科学的家庭教育方法。
适用语境与履行义务
-/
def check_73080d1649fa_13 : Rule :=
  ⟨"学校", "学校", "", "建立健全与家长联系的制度，及时反映和了解未成年学生的情况，指导和帮助未成年学生的父母或者其他监护人学习和采取科学的家庭教育方法", .duty⟩
theorem rule_73080d1649fa_13 (e : Evidence) :
    review check_73080d1649fa_13 e = outcome check_73080d1649fa_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_73080d1649fa_13.context = .yes ∧ e.party check_73080d1649fa_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73080d1649fa_13.action = .yes ∧ qualification check_73080d1649fa_13 e = .yes :=
  review_iff check_73080d1649fa_13 e
example : tests check_73080d1649fa_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第十六条（节选）　学校应当指导未成年学生正确使用互联网，拒绝不良的网络游戏产品和网络信息。
适用语境与履行义务
-/
def check_73080d1649fa_16 : Rule :=
  ⟨"学校", "学校", "", "指导未成年学生正确使用互联网，拒绝不良的网络游戏产品和网络信息", .duty⟩
theorem rule_73080d1649fa_16 (e : Evidence) :
    review check_73080d1649fa_16 e = outcome check_73080d1649fa_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_73080d1649fa_16.context = .yes ∧ e.party check_73080d1649fa_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73080d1649fa_16.action = .yes ∧ qualification check_73080d1649fa_16 e = .yes :=
  review_iff check_73080d1649fa_16 e
example : tests check_73080d1649fa_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第二十一条（节选）　中小学、中等专业学校周围二百米范围内和居民住宅楼（院）内不得设立互联网上网服务营业场所、营业性歌舞厅、营业性电子游戏场所以及其他未成年人不宜进入的营业场所。
适用语境与禁止行为
-/
def check_73080d1649fa_21 : Rule :=
  ⟨"中小学、中等专业学校周围二百米范围内和居民住宅楼（院）内", "中小学、中等专业学校周围二百米范围内和居民住宅楼（院）内", "", "设立互联网上网服务营业场所、营业性歌舞厅、营业性电子游戏场所以及其他未成年人不宜进入的营业场所", .ban⟩
theorem rule_73080d1649fa_21 (e : Evidence) :
    review check_73080d1649fa_21 e = outcome check_73080d1649fa_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_73080d1649fa_21.context = .yes ∧ e.party check_73080d1649fa_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73080d1649fa_21.action = .yes ∧ qualification check_73080d1649fa_21 e = .yes :=
  review_iff check_73080d1649fa_21 e
example : tests check_73080d1649fa_21 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第二十五条（节选）　任何人不得在中小学校的教室、阅览室、寝室、活动室和未成年人集中活动的其他场所吸烟。
适用语境与禁止行为
-/
def check_73080d1649fa_25 : Rule :=
  ⟨"任何人", "任何人", "", "在中小学校的教室、阅览室、寝室、活动室和未成年人集中活动的其他场所吸烟", .ban⟩
theorem rule_73080d1649fa_25 (e : Evidence) :
    review check_73080d1649fa_25 e = outcome check_73080d1649fa_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_73080d1649fa_25.context = .yes ∧ e.party check_73080d1649fa_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73080d1649fa_25.action = .yes ∧ qualification check_73080d1649fa_25 e = .yes :=
  review_iff check_73080d1649fa_25 e
example : tests check_73080d1649fa_25 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第三十五条（节选）　对正在监管场所服刑的未成年人，其父母或者其他监护人应当主动探视，配合执行机关对其进行教育、矫治。
适用语境与履行义务
-/
def check_73080d1649fa_35 : Rule :=
  ⟨"对正在监管场所服刑的未成年人", "其父母或者其他监护人", "", "主动探视，配合执行机关对其进行教育、矫治", .duty⟩
theorem rule_73080d1649fa_35 (e : Evidence) :
    review check_73080d1649fa_35 e = outcome check_73080d1649fa_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_73080d1649fa_35.context = .yes ∧ e.party check_73080d1649fa_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_73080d1649fa_35.action = .yes ∧ qualification check_73080d1649fa_35 e = .yes :=
  review_iff check_73080d1649fa_35 e
example : tests check_73080d1649fa_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
