import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第二十九条（节选）　对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织，县级以上人民政府或者有关部门应当予以表彰、奖励。
适用语境与履行义务
-/
def check_2ee503995010_29 : Rule :=
  ⟨"对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织", "县级以上人民政府或者有关部门", "", "予以表彰、奖励", .duty⟩
theorem rule_2ee503995010_29 (e : Evidence) :
    review check_2ee503995010_29 e = outcome check_2ee503995010_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ee503995010_29.context = .yes ∧ e.party check_2ee503995010_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ee503995010_29.action = .yes ∧ qualification check_2ee503995010_29 e = .yes :=
  review_iff check_2ee503995010_29 e
example : tests check_2ee503995010_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第六条（节选）　慈善组织有业务主管单位的，业务主管单位应当对慈善组织进行指导、监督。
适用语境与履行义务
-/
def check_7d1cdf90eea6_6 : Rule :=
  ⟨"慈善组织有业务主管单位的", "业务主管单位", "", "对慈善组织进行指导、监督", .duty⟩
theorem rule_7d1cdf90eea6_6 (e : Evidence) :
    review check_7d1cdf90eea6_6 e = outcome check_7d1cdf90eea6_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d1cdf90eea6_6.context = .yes ∧ e.party check_7d1cdf90eea6_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d1cdf90eea6_6.action = .yes ∧ qualification check_7d1cdf90eea6_6 e = .yes :=
  review_iff check_7d1cdf90eea6_6 e
example : tests check_7d1cdf90eea6_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第九条（节选）　慈善组织的设立登记、认定应当符合法律、行政法规规定的条件和程序。
适用语境与履行义务
-/
def check_7d1cdf90eea6_9 : Rule :=
  ⟨"慈善组织的设立登记、认定", "慈善组织的设立登记、认定", "", "符合法律、行政法规规定的条件和程序", .duty⟩
theorem rule_7d1cdf90eea6_9 (e : Evidence) :
    review check_7d1cdf90eea6_9 e = outcome check_7d1cdf90eea6_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d1cdf90eea6_9.context = .yes ∧ e.party check_7d1cdf90eea6_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d1cdf90eea6_9.action = .yes ∧ qualification check_7d1cdf90eea6_9 e = .yes :=
  review_iff check_7d1cdf90eea6_9 e
example : tests check_7d1cdf90eea6_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第十七条（节选）　慈善组织以外的其他组织以及个人可以直接利用自身资源或者时间、知识、技能等，向社会或者他人提供慈善服务。
适用语境与选择办理
-/
def check_7d1cdf90eea6_17 : Rule :=
  ⟨"慈善组织以外的其他组织以及个人", "慈善组织以外的其他组织以及个人", "", "直接利用自身资源或者时间、知识、技能等，向社会或者他人提供慈善服务", .choice⟩
theorem rule_7d1cdf90eea6_17 (e : Evidence) :
    review check_7d1cdf90eea6_17 e = outcome check_7d1cdf90eea6_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d1cdf90eea6_17.context = .yes ∧ e.party check_7d1cdf90eea6_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d1cdf90eea6_17.action = .yes ∧ qualification check_7d1cdf90eea6_17 e = .yes :=
  review_iff check_7d1cdf90eea6_17 e
example : tests check_7d1cdf90eea6_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第十八条（节选）　不具有公开募捐资格的组织或者个人不得以任何形式自行开展公开募捐。
适用语境与禁止行为
-/
def check_7d1cdf90eea6_18 : Rule :=
  ⟨"不具有公开募捐资格的组织或者个人", "不具有公开募捐资格的组织或者个人", "", "以任何形式自行开展公开募捐", .ban⟩
theorem rule_7d1cdf90eea6_18 (e : Evidence) :
    review check_7d1cdf90eea6_18 e = outcome check_7d1cdf90eea6_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d1cdf90eea6_18.context = .yes ∧ e.party check_7d1cdf90eea6_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d1cdf90eea6_18.action = .yes ∧ qualification check_7d1cdf90eea6_18 e = .yes :=
  review_iff check_7d1cdf90eea6_18 e
example : tests check_7d1cdf90eea6_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第二十二条（节选）　慈善组织自设立登记、认定之日起可以开展面向特定对象的定向募捐。
适用语境与选择办理
-/
def check_7d1cdf90eea6_22 : Rule :=
  ⟨"慈善组织自设立登记、认定之日起", "慈善组织自设立登记、认定之日起", "", "开展面向特定对象的定向募捐", .choice⟩
theorem rule_7d1cdf90eea6_22 (e : Evidence) :
    review check_7d1cdf90eea6_22 e = outcome check_7d1cdf90eea6_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d1cdf90eea6_22.context = .yes ∧ e.party check_7d1cdf90eea6_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d1cdf90eea6_22.action = .yes ∧ qualification check_7d1cdf90eea6_22 e = .yes :=
  review_iff check_7d1cdf90eea6_22 e
example : tests check_7d1cdf90eea6_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第二十五条（节选）　捐赠人可以捐赠财产兴建公益事业工程项目，并与受赠人签订捐赠协议，约定工程项目的资金、建设、管理和使用等事项。
适用语境与选择办理
-/
def check_7d1cdf90eea6_25 : Rule :=
  ⟨"捐赠人", "捐赠人", "", "捐赠财产兴建公益事业工程项目，并与受赠人签订捐赠协议，约定工程项目的资金、建设、管理和使用等事项", .choice⟩
theorem rule_7d1cdf90eea6_25 (e : Evidence) :
    review check_7d1cdf90eea6_25 e = outcome check_7d1cdf90eea6_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d1cdf90eea6_25.context = .yes ∧ e.party check_7d1cdf90eea6_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d1cdf90eea6_25.action = .yes ∧ qualification check_7d1cdf90eea6_25 e = .yes :=
  review_iff check_7d1cdf90eea6_25 e
example : tests check_7d1cdf90eea6_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第二十九条（节选）　自依法登记、认定之日起，慈善组织可以凭登记证书向本级人民政府财政部门申领捐赠票据。
适用语境与选择办理
-/
def check_7d1cdf90eea6_29 : Rule :=
  ⟨"自依法登记、认定之日起", "慈善组织", "", "凭登记证书向本级人民政府财政部门申领捐赠票据", .choice⟩
theorem rule_7d1cdf90eea6_29 (e : Evidence) :
    review check_7d1cdf90eea6_29 e = outcome check_7d1cdf90eea6_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d1cdf90eea6_29.context = .yes ∧ e.party check_7d1cdf90eea6_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d1cdf90eea6_29.action = .yes ∧ qualification check_7d1cdf90eea6_29 e = .yes :=
  review_iff check_7d1cdf90eea6_29 e
example : tests check_7d1cdf90eea6_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第四十八条（节选）　县级以上人民政府民政部门应当加强慈善组织负责人和其他慈善组织从业人员的培训，提升慈善组织从业人员的专业能力和综合素质。
适用语境与履行义务
-/
def check_7d1cdf90eea6_48 : Rule :=
  ⟨"县级以上人民政府民政部门", "县级以上人民政府民政部门", "", "加强慈善组织负责人和其他慈善组织从业人员的培训，提升慈善组织从业人员的专业能力和综合素质", .duty⟩
theorem rule_7d1cdf90eea6_48 (e : Evidence) :
    review check_7d1cdf90eea6_48 e = outcome check_7d1cdf90eea6_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d1cdf90eea6_48.context = .yes ∧ e.party check_7d1cdf90eea6_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d1cdf90eea6_48.action = .yes ∧ qualification check_7d1cdf90eea6_48 e = .yes :=
  review_iff check_7d1cdf90eea6_48 e
example : tests check_7d1cdf90eea6_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a0db8b31add
原文节选
第五十五条（节选）　任何单位和个人发现慈善组织、慈善信托等有违法行为的，可以向县级以上人民政府民政部门、其他有关部门或者慈善行业组织投诉、举报。
适用语境与选择办理
-/
def check_7d1cdf90eea6_55 : Rule :=
  ⟨"任何单位和个人发现慈善组织、慈善信托等有违法行为的", "任何单位和个人发现慈善组织、慈善信托等有违法行为的", "", "向县级以上人民政府民政部门、其他有关部门或者慈善行业组织投诉、举报", .choice⟩
theorem rule_7d1cdf90eea6_55 (e : Evidence) :
    review check_7d1cdf90eea6_55 e = outcome check_7d1cdf90eea6_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d1cdf90eea6_55.context = .yes ∧ e.party check_7d1cdf90eea6_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d1cdf90eea6_55.action = .yes ∧ qualification check_7d1cdf90eea6_55 e = .yes :=
  review_iff check_7d1cdf90eea6_55 e
example : tests check_7d1cdf90eea6_55 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb729cb2289
原文节选
第七条（节选）　各级财政、税务、审计、统计等部门，应当按照各自的职责，协同做好技术市场的管理工作。
适用语境与履行义务
-/
def check_3a00ab540ea8_7 : Rule :=
  ⟨"各级财政、税务、审计、统计等部门", "各级财政、税务、审计、统计等部门", "", "按照各自的职责，协同做好技术市场的管理工作", .duty⟩
theorem rule_3a00ab540ea8_7 (e : Evidence) :
    review check_3a00ab540ea8_7 e = outcome check_3a00ab540ea8_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a00ab540ea8_7.context = .yes ∧ e.party check_3a00ab540ea8_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a00ab540ea8_7.action = .yes ∧ qualification check_3a00ab540ea8_7 e = .yes :=
  review_iff check_3a00ab540ea8_7 e
example : tests check_3a00ab540ea8_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第六条（节选）　有抗旱防汛任务的其他部门、乡（镇）人民政府、街道办事处和企业事业单位，应当做好本部门和本单位的抗旱防汛工作。
适用语境与履行义务
-/
def check_d4cfe08f06ad_6 : Rule :=
  ⟨"有抗旱防汛任务的其他部门、乡（镇）人民政府、街道办事处和企业事业单位", "有抗旱防汛任务的其他部门、乡（镇）人民政府、街道办事处和企业事业单位", "", "做好本部门和本单位的抗旱防汛工作", .duty⟩
theorem rule_d4cfe08f06ad_6 (e : Evidence) :
    review check_d4cfe08f06ad_6 e = outcome check_d4cfe08f06ad_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4cfe08f06ad_6.context = .yes ∧ e.party check_d4cfe08f06ad_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4cfe08f06ad_6.action = .yes ∧ qualification check_d4cfe08f06ad_6 e = .yes :=
  review_iff check_d4cfe08f06ad_6 e
example : tests check_d4cfe08f06ad_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第九条（节选）　各级人民政府对在抗旱防汛工作中做出突出贡献的单位和个人，应当给予表彰和奖励。
适用语境与履行义务
-/
def check_d4cfe08f06ad_9 : Rule :=
  ⟨"各级人民政府对在抗旱防汛工作中做出突出贡献的单位和个人", "各级人民政府对在抗旱防汛工作中做出突出贡献的单位和个人", "", "给予表彰和奖励", .duty⟩
theorem rule_d4cfe08f06ad_9 (e : Evidence) :
    review check_d4cfe08f06ad_9 e = outcome check_d4cfe08f06ad_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4cfe08f06ad_9.context = .yes ∧ e.party check_d4cfe08f06ad_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4cfe08f06ad_9.action = .yes ∧ qualification check_d4cfe08f06ad_9 e = .yes :=
  review_iff check_d4cfe08f06ad_9 e
example : tests check_d4cfe08f06ad_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第十六条（节选）　气象、水文、国土资源、农牧、住房和城乡建设、民政等部门应当向本级抗旱防汛指挥机构报送气象、水情、墒情、供用水、灾害等抗旱防汛信息和资料。
适用语境与履行义务
-/
def check_d4cfe08f06ad_16 : Rule :=
  ⟨"气象、水文、国土资源、农牧、住房和城乡建设、民政等部门", "气象、水文、国土资源、农牧、住房和城乡建设、民政等部门", "", "向本级抗旱防汛指挥机构报送气象、水情、墒情、供用水、灾害等抗旱防汛信息和资料", .duty⟩
theorem rule_d4cfe08f06ad_16 (e : Evidence) :
    review check_d4cfe08f06ad_16 e = outcome check_d4cfe08f06ad_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4cfe08f06ad_16.context = .yes ∧ e.party check_d4cfe08f06ad_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4cfe08f06ad_16.action = .yes ∧ qualification check_d4cfe08f06ad_16 e = .yes :=
  review_iff check_d4cfe08f06ad_16 e
example : tests check_d4cfe08f06ad_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第二十四条（节选）　紧急抗旱防汛期的旱情或者汛情缓解后，县级以上人民政府抗旱防汛指挥机构应当宣布结束紧急抗旱防汛期，并及时报告上一级抗旱防汛指挥机构。
适用语境与履行义务
-/
def check_d4cfe08f06ad_24 : Rule :=
  ⟨"紧急抗旱防汛期的旱情或者汛情缓解后", "县级以上人民政府抗旱防汛指挥机构", "", "宣布结束紧急抗旱防汛期，并及时报告上一级抗旱防汛指挥机构", .duty⟩
theorem rule_d4cfe08f06ad_24 (e : Evidence) :
    review check_d4cfe08f06ad_24 e = outcome check_d4cfe08f06ad_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4cfe08f06ad_24.context = .yes ∧ e.party check_d4cfe08f06ad_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4cfe08f06ad_24.action = .yes ∧ qualification check_d4cfe08f06ad_24 e = .yes :=
  review_iff check_d4cfe08f06ad_24 e
example : tests check_d4cfe08f06ad_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第三十二条（节选）　其他任何单位和个人不得擅自向社会发布抗旱防汛信息。
限定方式与禁止行为
-/
def check_d4cfe08f06ad_32 : Rule :=
  ⟨"其他任何单位和个人", "其他任何单位和个人", "擅自", "向社会发布抗旱防汛信息", .ban⟩
theorem rule_d4cfe08f06ad_32 (e : Evidence) :
    review check_d4cfe08f06ad_32 e = outcome check_d4cfe08f06ad_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4cfe08f06ad_32.context = .yes ∧ e.party check_d4cfe08f06ad_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4cfe08f06ad_32.action = .yes ∧ qualification check_d4cfe08f06ad_32 e = .yes :=
  review_iff check_d4cfe08f06ad_32 e
example : tests check_d4cfe08f06ad_32 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第三十四条（节选）　抗旱防汛结束后，县级以上人民政府以及有关部门应当采取措施，防止次生、衍生灾害的发生，做好灾后恢复以及相关善后工作，归还调用的物资、设备、交通运输工具等，并依法给予相应补偿。
适用语境与履行义务
-/
def check_d4cfe08f06ad_34 : Rule :=
  ⟨"抗旱防汛结束后", "县级以上人民政府以及有关部门", "", "采取措施，防止次生、衍生灾害的发生，做好灾后恢复以及相关善后工作，归还调用的物资、设备、交通运输工具等，并依法给予相应补偿", .duty⟩
theorem rule_d4cfe08f06ad_34 (e : Evidence) :
    review check_d4cfe08f06ad_34 e = outcome check_d4cfe08f06ad_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4cfe08f06ad_34.context = .yes ∧ e.party check_d4cfe08f06ad_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4cfe08f06ad_34.action = .yes ∧ qualification check_d4cfe08f06ad_34 e = .yes :=
  review_iff check_d4cfe08f06ad_34 e
example : tests check_d4cfe08f06ad_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第十五条（节选）　经自治区人民政府批准设置的收费站，应当在明显位置悬挂自治区人民政府交通主管部门统一制式的收费站牌和物价主管部门核发的收费许可证复制件并设置公告牌，公布审批机关、主管部门、收费标准、收费期限、收费单位和监督电话。
适用语境与履行义务
-/
def check_7c328f5835db_15 : Rule :=
  ⟨"经自治区人民政府批准设置的收费站", "经自治区人民政府批准设置的收费站", "", "在明显位置悬挂自治区人民政府交通主管部门统一制式的收费站牌和物价主管部门核发的收费许可证复制件并设置公告牌，公布审批机关、主管部门、收费标准、收费期限、收费单位和监督电话", .duty⟩
theorem rule_7c328f5835db_15 (e : Evidence) :
    review check_7c328f5835db_15 e = outcome check_7c328f5835db_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c328f5835db_15.context = .yes ∧ e.party check_7c328f5835db_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c328f5835db_15.action = .yes ∧ qualification check_7c328f5835db_15 e = .yes :=
  review_iff check_7c328f5835db_15 e
example : tests check_7c328f5835db_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea14ec2983
原文节选
第四条（节选）　县级以上人民政府应当做好散装水泥、预拌混凝土、预拌砂浆推广应用工作，编制散装水泥发展规划，并将其纳入国民经济和社会发展规划。
适用语境与履行义务
-/
def check_d29709da019b_4 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "做好散装水泥、预拌混凝土、预拌砂浆推广应用工作，编制散装水泥发展规划，并将其纳入国民经济和社会发展规划", .duty⟩
theorem rule_d29709da019b_4 (e : Evidence) :
    review check_d29709da019b_4 e = outcome check_d29709da019b_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d29709da019b_4.context = .yes ∧ e.party check_d29709da019b_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d29709da019b_4.action = .yes ∧ qualification check_d29709da019b_4 e = .yes :=
  review_iff check_d29709da019b_4 e
example : tests check_d29709da019b_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea14ec2983
原文节选
第十四条（节选）　散装水泥、预拌混凝土、预拌砂浆专用车辆在运行中，应当遵守道路交通安全规定，并采取措施防止抛、撒、滴、漏。
适用语境与履行义务
-/
def check_d29709da019b_14 : Rule :=
  ⟨"散装水泥、预拌混凝土、预拌砂浆专用车辆在运行中", "散装水泥、预拌混凝土、预拌砂浆专用车辆在运行中", "", "遵守道路交通安全规定，并采取措施防止抛、撒、滴、漏", .duty⟩
theorem rule_d29709da019b_14 (e : Evidence) :
    review check_d29709da019b_14 e = outcome check_d29709da019b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d29709da019b_14.context = .yes ∧ e.party check_d29709da019b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d29709da019b_14.action = .yes ∧ qualification check_d29709da019b_14 e = .yes :=
  review_iff check_d29709da019b_14 e
example : tests check_d29709da019b_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第十四条（节选）　自治区建立公共数据回流机制，上级政府部门应当依法在确保数据安全的前提下，及时、完整回流本部门业务信息系统收集和产生的下级政府行政区域内的公共数据。
适用语境与履行义务
-/
def check_a517d136b85e_14 : Rule :=
  ⟨"自治区建立公共数据回流机制", "上级政府部门", "", "依法在确保数据安全的前提下，及时、完整回流本部门业务信息系统收集和产生的下级政府行政区域内的公共数据", .duty⟩
theorem rule_a517d136b85e_14 (e : Evidence) :
    review check_a517d136b85e_14 e = outcome check_a517d136b85e_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_a517d136b85e_14.context = .yes ∧ e.party check_a517d136b85e_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a517d136b85e_14.action = .yes ∧ qualification check_a517d136b85e_14 e = .yes :=
  review_iff check_a517d136b85e_14 e
example : tests check_a517d136b85e_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第四十五条（节选）　县级以上人民政府及其有关部门，应当推动数据在葡萄酒、枸杞、牛奶、肉牛、滩羊、冷凉蔬菜等特色农牧业生产、销售、物流、科研等环节的应用，支持开发以数据和模型为支撑的应用场景，提升农牧业生产经营、管理服务水平。
适用语境与履行义务
-/
def check_a517d136b85e_45 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "推动数据在葡萄酒、枸杞、牛奶、肉牛、滩羊、冷凉蔬菜等特色农牧业生产、销售、物流、科研等环节的应用，支持开发以数据和模型为支撑的应用场景，提升农牧业生产经营、管理服务水平", .duty⟩
theorem rule_a517d136b85e_45 (e : Evidence) :
    review check_a517d136b85e_45 e = outcome check_a517d136b85e_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_a517d136b85e_45.context = .yes ∧ e.party check_a517d136b85e_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a517d136b85e_45.action = .yes ∧ qualification check_a517d136b85e_45 e = .yes :=
  review_iff check_a517d136b85e_45 e
example : tests check_a517d136b85e_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第五十一条（节选）　自治区人民政府有关部门应当制定重要数据目录，建立健全重要数据处理活动风险评估和报送机制，加强对重要数据的保护。
适用语境与履行义务
-/
def check_a517d136b85e_51 : Rule :=
  ⟨"自治区人民政府有关部门", "自治区人民政府有关部门", "", "制定重要数据目录，建立健全重要数据处理活动风险评估和报送机制，加强对重要数据的保护", .duty⟩
theorem rule_a517d136b85e_51 (e : Evidence) :
    review check_a517d136b85e_51 e = outcome check_a517d136b85e_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_a517d136b85e_51.context = .yes ∧ e.party check_a517d136b85e_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a517d136b85e_51.action = .yes ∧ qualification check_a517d136b85e_51 e = .yes :=
  review_iff check_a517d136b85e_51 e
example : tests check_a517d136b85e_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036c0b3bd3a08
原文节选
第二十条（节选）　县级以上人民政府市场监督管理部门应当加强对生产、销售车用燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂的监督管理，及时查处生产、销售不符合标准的车用燃料等违法行为。
适用语境与履行义务
-/
def check_5131b4984288_20 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", "县级以上人民政府市场监督管理部门", "", "加强对生产、销售车用燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂的监督管理，及时查处生产、销售不符合标准的车用燃料等违法行为", .duty⟩
theorem rule_5131b4984288_20 (e : Evidence) :
    review check_5131b4984288_20 e = outcome check_5131b4984288_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5131b4984288_20.context = .yes ∧ e.party check_5131b4984288_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5131b4984288_20.action = .yes ∧ qualification check_5131b4984288_20 e = .yes :=
  review_iff check_5131b4984288_20 e
example : tests check_5131b4984288_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第三条（节选）　村民委员会主任、副主任和委员，由村民采取差额和无记名投票方式直接选举产生，任何组织和个人不得指定、委派、撤换村民委员会成员或者擅自停止村民委员会成员的工作。
适用语境与禁止行为
-/
def check_03e8974e4416_3 : Rule :=
  ⟨"村民委员会主任、副主任和委员，由村民采取差额和无记名投票方式直接选举产生", "任何组织和个人", "", "指定、委派、撤换村民委员会成员或者擅自停止村民委员会成员的工作", .ban⟩
theorem rule_03e8974e4416_3 (e : Evidence) :
    review check_03e8974e4416_3 e = outcome check_03e8974e4416_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_03e8974e4416_3.context = .yes ∧ e.party check_03e8974e4416_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03e8974e4416_3.action = .yes ∧ qualification check_03e8974e4416_3 e = .yes :=
  review_iff check_03e8974e4416_3 e
example : tests check_03e8974e4416_3 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第四条（节选）　因特殊情况需要提前或者延期换届选举的村民委员会，应当由所在乡、镇人民政府报县（市、区）人民政府批准。
适用语境与履行义务
-/
def check_03e8974e4416_4 : Rule :=
  ⟨"因特殊情况需要提前或者延期换届选举的村民委员会", "因特殊情况需要提前或者延期换届选举的村民委员会", "", "由所在乡、镇人民政府报县（市、区）人民政府批准", .duty⟩
theorem rule_03e8974e4416_4 (e : Evidence) :
    review check_03e8974e4416_4 e = outcome check_03e8974e4416_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_03e8974e4416_4.context = .yes ∧ e.party check_03e8974e4416_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03e8974e4416_4.action = .yes ∧ qualification check_03e8974e4416_4 e = .yes :=
  review_iff check_03e8974e4416_4 e
example : tests check_03e8974e4416_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第二十六条（节选）　村民委员会成员候选人及其配偶、父母子女和兄弟姐妹不得担任监票人、计票人、唱票人等选举工作人员。
适用语境与禁止行为
-/
def check_03e8974e4416_26 : Rule :=
  ⟨"村民委员会成员候选人及其配偶、父母子女和兄弟姐妹", "村民委员会成员候选人及其配偶、父母子女和兄弟姐妹", "", "担任监票人、计票人、唱票人等选举工作人员", .ban⟩
theorem rule_03e8974e4416_26 (e : Evidence) :
    review check_03e8974e4416_26 e = outcome check_03e8974e4416_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_03e8974e4416_26.context = .yes ∧ e.party check_03e8974e4416_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03e8974e4416_26.action = .yes ∧ qualification check_03e8974e4416_26 e = .yes :=
  review_iff check_03e8974e4416_26 e
example : tests check_03e8974e4416_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第三十三条（节选）　另行投票选举，当选名额仍不足应选名额，而当选人已达三人或者三人以上时，不足的名额可以暂缺。
适用语境与选择办理
-/
def check_03e8974e4416_33 : Rule :=
  ⟨"另行投票选举，当选名额仍不足应选名额，而当选人已达三人或者三人以上时", "不足的名额", "", "暂缺", .choice⟩
theorem rule_03e8974e4416_33 (e : Evidence) :
    review check_03e8974e4416_33 e = outcome check_03e8974e4416_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_03e8974e4416_33.context = .yes ∧ e.party check_03e8974e4416_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03e8974e4416_33.action = .yes ∧ qualification check_03e8974e4416_33 e = .yes :=
  review_iff check_03e8974e4416_33 e
example : tests check_03e8974e4416_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd2528d288d
原文节选
第三十六条（节选）　村民委员会选举产生后，应当在五日内组织村民推选或者选举产生下属委员会成员。
适用语境与履行义务
-/
def check_03e8974e4416_36 : Rule :=
  ⟨"村民委员会选举产生后", "村民委员会选举产生后", "", "在五日内组织村民推选或者选举产生下属委员会成员", .duty⟩
theorem rule_03e8974e4416_36 (e : Evidence) :
    review check_03e8974e4416_36 e = outcome check_03e8974e4416_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_03e8974e4416_36.context = .yes ∧ e.party check_03e8974e4416_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_03e8974e4416_36.action = .yes ∧ qualification check_03e8974e4416_36 e = .yes :=
  review_iff check_03e8974e4416_36 e
example : tests check_03e8974e4416_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第三条（节选）　枸杞产业发展应当坚持统一规划、绿色发展、品牌引领、质量保障的原则。
适用语境与履行义务
-/
def check_acb9fa39af93_3 : Rule :=
  ⟨"枸杞产业发展", "枸杞产业发展", "", "坚持统一规划、绿色发展、品牌引领、质量保障的原则", .duty⟩
theorem rule_acb9fa39af93_3 (e : Evidence) :
    review check_acb9fa39af93_3 e = outcome check_acb9fa39af93_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_acb9fa39af93_3.context = .yes ∧ e.party check_acb9fa39af93_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acb9fa39af93_3.action = .yes ∧ qualification check_acb9fa39af93_3 e = .yes :=
  review_iff check_acb9fa39af93_3 e
example : tests check_acb9fa39af93_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第十六条（节选）　自治区人民政府和枸杞产区设区的市、县（市、区）人民政府应当加强枸杞及其制品集散中心建设，完善配套设施，拓展功能业态，巩固提升市场竞争力、影响力和辐射力。
适用语境与履行义务
-/
def check_acb9fa39af93_16 : Rule :=
  ⟨"自治区人民政府和枸杞产区设区的市、县（市、区）人民政府", "自治区人民政府和枸杞产区设区的市、县（市、区）人民政府", "", "加强枸杞及其制品集散中心建设，完善配套设施，拓展功能业态，巩固提升市场竞争力、影响力和辐射力", .duty⟩
theorem rule_acb9fa39af93_16 (e : Evidence) :
    review check_acb9fa39af93_16 e = outcome check_acb9fa39af93_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_acb9fa39af93_16.context = .yes ∧ e.party check_acb9fa39af93_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acb9fa39af93_16.action = .yes ∧ qualification check_acb9fa39af93_16 e = .yes :=
  review_iff check_acb9fa39af93_16 e
example : tests check_acb9fa39af93_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第二十五条（节选）　自治区人民政府和枸杞产区设区的市、县（市、区）人民政府应当加强枸杞产地保护范围内的基础设施建设。
适用语境与履行义务
-/
def check_acb9fa39af93_25 : Rule :=
  ⟨"自治区人民政府和枸杞产区设区的市、县（市、区）人民政府", "自治区人民政府和枸杞产区设区的市、县（市、区）人民政府", "", "加强枸杞产地保护范围内的基础设施建设", .duty⟩
theorem rule_acb9fa39af93_25 (e : Evidence) :
    review check_acb9fa39af93_25 e = outcome check_acb9fa39af93_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_acb9fa39af93_25.context = .yes ∧ e.party check_acb9fa39af93_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acb9fa39af93_25.action = .yes ∧ qualification check_acb9fa39af93_25 e = .yes :=
  review_iff check_acb9fa39af93_25 e
example : tests check_acb9fa39af93_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第四十条（节选）　对注册商标、地理标志保护产品等专用标志和枸杞及其制品知名品牌，应当依法予以保护。
限定方式与履行义务
-/
def check_acb9fa39af93_40 : Rule :=
  ⟨"对注册商标、地理标志保护产品等专用标志和枸杞及其制品知名品牌", "对注册商标、地理标志保护产品等专用标志和枸杞及其制品知名品牌", "依法", "予以保护", .duty⟩
theorem rule_acb9fa39af93_40 (e : Evidence) :
    review check_acb9fa39af93_40 e = outcome check_acb9fa39af93_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_acb9fa39af93_40.context = .yes ∧ e.party check_acb9fa39af93_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_acb9fa39af93_40.action = .yes ∧ qualification check_acb9fa39af93_40 e = .yes :=
  review_iff check_acb9fa39af93_40 e
example : tests check_acb9fa39af93_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第三条（节选）　档案工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，实行统一领导、分级管理的原则，维护档案完整与安全，便于社会各方面的利用。
适用语境与履行义务
-/
def check_ebb54f093d10_3 : Rule :=
  ⟨"档案工作", "档案工作", "", "坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，实行统一领导、分级管理的原则，维护档案完整与安全，便于社会各方面的利用", .duty⟩
theorem rule_ebb54f093d10_3 (e : Evidence) :
    review check_ebb54f093d10_3 e = outcome check_ebb54f093d10_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebb54f093d10_3.context = .yes ∧ e.party check_ebb54f093d10_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebb54f093d10_3.action = .yes ∧ qualification check_ebb54f093d10_3 e = .yes :=
  review_iff check_ebb54f093d10_3 e
example : tests check_ebb54f093d10_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第十一条（节选）　档案工作人员应当遵纪守法、忠于职守、履职尽责，具备档案专业知识与技能，定期接受档案业务培训和档案继续教育培训。
适用语境与履行义务
-/
def check_ebb54f093d10_11 : Rule :=
  ⟨"档案工作人员", "档案工作人员", "", "遵纪守法、忠于职守、履职尽责，具备档案专业知识与技能，定期接受档案业务培训和档案继续教育培训", .duty⟩
theorem rule_ebb54f093d10_11 (e : Evidence) :
    review check_ebb54f093d10_11 e = outcome check_ebb54f093d10_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebb54f093d10_11.context = .yes ∧ e.party check_ebb54f093d10_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebb54f093d10_11.action = .yes ∧ qualification check_ebb54f093d10_11 e = .yes :=
  review_iff check_ebb54f093d10_11 e
example : tests check_ebb54f093d10_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第十四条（节选）　机关、团体、企业事业单位和其他组织应当按照规定期限和要求向有关档案馆移交档案。
适用语境与履行义务
-/
def check_ebb54f093d10_14 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织", "机关、团体、企业事业单位和其他组织", "", "按照规定期限和要求向有关档案馆移交档案", .duty⟩
theorem rule_ebb54f093d10_14 (e : Evidence) :
    review check_ebb54f093d10_14 e = outcome check_ebb54f093d10_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebb54f093d10_14.context = .yes ∧ e.party check_ebb54f093d10_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebb54f093d10_14.action = .yes ∧ qualification check_ebb54f093d10_14 e = .yes :=
  review_iff check_ebb54f093d10_14 e
example : tests check_ebb54f093d10_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第十九条（节选）　档案馆可以按照国家有关规定，通过接受捐献、购买、代存、交换等方式收集反映地方文化习俗、民族风貌、历史人物、特色品牌等的档案，并通过口述历史等方式采录档案资料。
适用语境与选择办理
-/
def check_ebb54f093d10_19 : Rule :=
  ⟨"档案馆", "档案馆", "", "按照国家有关规定，通过接受捐献、购买、代存、交换等方式收集反映地方文化习俗、民族风貌、历史人物、特色品牌等的档案，并通过口述历史等方式采录档案资料", .choice⟩
theorem rule_ebb54f093d10_19 (e : Evidence) :
    review check_ebb54f093d10_19 e = outcome check_ebb54f093d10_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebb54f093d10_19.context = .yes ∧ e.party check_ebb54f093d10_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebb54f093d10_19.action = .yes ∧ qualification check_ebb54f093d10_19 e = .yes :=
  review_iff check_ebb54f093d10_19 e
example : tests check_ebb54f093d10_19 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第二十二条（节选）　档案馆和机关、团体、企业事业单位以及其他组织通过委托方式辅助实现档案工作基本任务的，应当对服务提供方的服务进行全程指导和监督，确保档案安全和服务质量。
适用语境与履行义务
-/
def check_ebb54f093d10_22 : Rule :=
  ⟨"档案馆和机关、团体、企业事业单位以及其他组织通过委托方式辅助实现档案工作基本任务的", "档案馆和机关、团体、企业事业单位以及其他组织通过委托方式辅助实现档案工作基本任务的", "", "对服务提供方的服务进行全程指导和监督，确保档案安全和服务质量", .duty⟩
theorem rule_ebb54f093d10_22 (e : Evidence) :
    review check_ebb54f093d10_22 e = outcome check_ebb54f093d10_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebb54f093d10_22.context = .yes ∧ e.party check_ebb54f093d10_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebb54f093d10_22.action = .yes ∧ qualification check_ebb54f093d10_22 e = .yes :=
  review_iff check_ebb54f093d10_22 e
example : tests check_ebb54f093d10_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第三十条（节选）　档案馆应当加强红色档案征集保护和研究利用工作，通过编辑出版红色档案史料，举办红色档案专题展览、公益讲座、媒体宣传、学术研讨等活动，弘扬红色文化，增强文化自信，推动红色档案研究成果转化和应用，培育和践行社会主义核心价值观。
适用语境与履行义务
-/
def check_ebb54f093d10_30 : Rule :=
  ⟨"档案馆", "档案馆", "", "加强红色档案征集保护和研究利用工作，通过编辑出版红色档案史料，举办红色档案专题展览、公益讲座、媒体宣传、学术研讨等活动，弘扬红色文化，增强文化自信，推动红色档案研究成果转化和应用，培育和践行社会主义核心价值观", .duty⟩
theorem rule_ebb54f093d10_30 (e : Evidence) :
    review check_ebb54f093d10_30 e = outcome check_ebb54f093d10_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebb54f093d10_30.context = .yes ∧ e.party check_ebb54f093d10_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebb54f093d10_30.action = .yes ∧ qualification check_ebb54f093d10_30 e = .yes :=
  review_iff check_ebb54f093d10_30 e
example : tests check_ebb54f093d10_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第三十四条（节选）　县级以上人民政府应当将档案信息化建设纳入信息化发展规划，推动档案信息化与各项信息化工作协调发展。
适用语境与履行义务
-/
def check_ebb54f093d10_34 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将档案信息化建设纳入信息化发展规划，推动档案信息化与各项信息化工作协调发展", .duty⟩
theorem rule_ebb54f093d10_34 (e : Evidence) :
    review check_ebb54f093d10_34 e = outcome check_ebb54f093d10_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebb54f093d10_34.context = .yes ∧ e.party check_ebb54f093d10_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebb54f093d10_34.action = .yes ∧ qualification check_ebb54f093d10_34 e = .yes :=
  review_iff check_ebb54f093d10_34 e
example : tests check_ebb54f093d10_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第三十五条（节选）　鼓励、支持档案馆和机关、团体、企业事业单位以及其他组织开展传统载体档案数字化工作，逐步提高传统载体档案数字化比重，已经形成的档案数字化成果应当同步向档案馆移交。
限定方式与履行义务
-/
def check_ebb54f093d10_35 : Rule :=
  ⟨"鼓励、支持档案馆和机关、团体、企业事业单位以及其他组织开展传统载体档案数字化工作，逐步提高传统载体档案数字化比重", "已经形成的档案数字化成果", "同步", "向档案馆移交", .duty⟩
theorem rule_ebb54f093d10_35 (e : Evidence) :
    review check_ebb54f093d10_35 e = outcome check_ebb54f093d10_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebb54f093d10_35.context = .yes ∧ e.party check_ebb54f093d10_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebb54f093d10_35.action = .yes ∧ qualification check_ebb54f093d10_35 e = .yes :=
  review_iff check_ebb54f093d10_35 e
example : tests check_ebb54f093d10_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第三十六条（节选）　有特殊要求的电子档案，经同级档案主管部门同意，可以延期移交。
适用语境与选择办理
-/
def check_ebb54f093d10_36 : Rule :=
  ⟨"有特殊要求的电子档案，经同级档案主管部门同意", "有特殊要求的电子档案，经同级档案主管部门同意", "", "延期移交", .choice⟩
theorem rule_ebb54f093d10_36 (e : Evidence) :
    review check_ebb54f093d10_36 e = outcome check_ebb54f093d10_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebb54f093d10_36.context = .yes ∧ e.party check_ebb54f093d10_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebb54f093d10_36.action = .yes ∧ qualification check_ebb54f093d10_36 e = .yes :=
  review_iff check_ebb54f093d10_36 e
example : tests check_ebb54f093d10_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第三十七条（节选）　档案馆可以根据需要建设灾难备份系统，实现重要电子档案及其管理系统的在线备份与灾难恢复。
适用语境与选择办理
-/
def check_ebb54f093d10_37 : Rule :=
  ⟨"档案馆", "档案馆", "", "根据需要建设灾难备份系统，实现重要电子档案及其管理系统的在线备份与灾难恢复", .choice⟩
theorem rule_ebb54f093d10_37 (e : Evidence) :
    review check_ebb54f093d10_37 e = outcome check_ebb54f093d10_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_ebb54f093d10_37.context = .yes ∧ e.party check_ebb54f093d10_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ebb54f093d10_37.action = .yes ∧ qualification check_ebb54f093d10_37 e = .yes :=
  review_iff check_ebb54f093d10_37 e
example : tests check_ebb54f093d10_37 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第十五条（节选）　县级以上人民政府及其有关部门应当发挥红色资源教育功能，建立健全各级各类学校与爱国主义教育基地共建共享工作机制，常态化组织开展爱国主义教育活动，传承红色基因，弘扬革命精神，激发爱国热情。
适用语境与履行义务
-/
def check_486237c3273b_15 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "发挥红色资源教育功能，建立健全各级各类学校与爱国主义教育基地共建共享工作机制，常态化组织开展爱国主义教育活动，传承红色基因，弘扬革命精神，激发爱国热情", .duty⟩
theorem rule_486237c3273b_15 (e : Evidence) :
    review check_486237c3273b_15 e = outcome check_486237c3273b_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_486237c3273b_15.context = .yes ∧ e.party check_486237c3273b_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_486237c3273b_15.action = .yes ∧ qualification check_486237c3273b_15 e = .yes :=
  review_iff check_486237c3273b_15 e
example : tests check_486237c3273b_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第十七条（节选）　报刊、广播、电视等新闻媒体和出版单位、网络服务提供者应当开展有关铸牢中华民族共同体意识、推进中华民族共同体建设的宣传报道、成就展示等工作。
适用语境与履行义务
-/
def check_486237c3273b_17 : Rule :=
  ⟨"报刊、广播、电视等新闻媒体和出版单位、网络服务提供者", "报刊、广播、电视等新闻媒体和出版单位、网络服务提供者", "", "开展有关铸牢中华民族共同体意识、推进中华民族共同体建设的宣传报道、成就展示等工作", .duty⟩
theorem rule_486237c3273b_17 (e : Evidence) :
    review check_486237c3273b_17 e = outcome check_486237c3273b_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_486237c3273b_17.context = .yes ∧ e.party check_486237c3273b_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_486237c3273b_17.action = .yes ∧ qualification check_486237c3273b_17 e = .yes :=
  review_iff check_486237c3273b_17 e
example : tests check_486237c3273b_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第二十三条（节选）　县级以上人民政府应当优化城乡建设布局规划，统筹新建住宅小区、分配保障性住房、地质灾害避险搬迁，引导各族群众互嵌式居住生活。
适用语境与履行义务
-/
def check_486237c3273b_23 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "优化城乡建设布局规划，统筹新建住宅小区、分配保障性住房、地质灾害避险搬迁，引导各族群众互嵌式居住生活", .duty⟩
theorem rule_486237c3273b_23 (e : Evidence) :
    review check_486237c3273b_23 e = outcome check_486237c3273b_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_486237c3273b_23.context = .yes ∧ e.party check_486237c3273b_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_486237c3273b_23.action = .yes ∧ qualification check_486237c3273b_23 e = .yes :=
  review_iff check_486237c3273b_23 e
example : tests check_486237c3273b_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
原文节选
第四十二条（节选）　工会、共产主义青年团、妇女联合会、工商业联合会、文学艺术界联合会、作家协会、科学技术协会、归国华侨联合会、台湾同胞联谊会、残疾人联合会和其他群团组织，应当发挥各自特点和优势，面向所联系的领域开展铸牢中华民族共同体意识工作，团结所联系的群体为中华民族共同体建设贡献力量。
适用语境与履行义务
-/
def check_486237c3273b_42 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、工商业联合会、文学艺术界联合会、作家协会、科学技术协会、归国华侨联合会、台湾同胞联谊会、残疾人联合会和其他群团组织", "工会、共产主义青年团、妇女联合会、工商业联合会、文学艺术界联合会、作家协会、科学技术协会、归国华侨联合会、台湾同胞联谊会、残疾人联合会和其他群团组织", "", "发挥各自特点和优势，面向所联系的领域开展铸牢中华民族共同体意识工作，团结所联系的群体为中华民族共同体建设贡献力量", .duty⟩
theorem rule_486237c3273b_42 (e : Evidence) :
    review check_486237c3273b_42 e = outcome check_486237c3273b_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_486237c3273b_42.context = .yes ∧ e.party check_486237c3273b_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_486237c3273b_42.action = .yes ∧ qualification check_486237c3273b_42 e = .yes :=
  review_iff check_486237c3273b_42 e
example : tests check_486237c3273b_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第十一条（节选）　县级以上人民政府及其有关部门应当常态化开展市场准入壁垒排查工作，清理违规对民营经济组织等各类经济组织设置市场准入壁垒的不合法、不合理规定和做法，完善投诉和处理回应机制，开展市场准入效能评估，监测市场准入制度落实、审批效率、壁垒破除及意见反馈等情况，优化市场准入环境。
适用语境与履行义务
-/
def check_dd13725a4479_11 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "县级以上人民政府及其有关部门", "", "常态化开展市场准入壁垒排查工作，清理违规对民营经济组织等各类经济组织设置市场准入壁垒的不合法、不合理规定和做法，完善投诉和处理回应机制，开展市场准入效能评估，监测市场准入制度落实、审批效率、壁垒破除及意见反馈等情况，优化市场准入环境", .duty⟩
theorem rule_dd13725a4479_11 (e : Evidence) :
    review check_dd13725a4479_11 e = outcome check_dd13725a4479_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd13725a4479_11.context = .yes ∧ e.party check_dd13725a4479_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd13725a4479_11.action = .yes ∧ qualification check_dd13725a4479_11 e = .yes :=
  review_iff check_dd13725a4479_11 e
example : tests check_dd13725a4479_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第三十四条（节选）　政府投资基金应当充分发挥引导带动作用，吸引和带动社会资本支持民营经济发展。
适用语境与履行义务
-/
def check_dd13725a4479_34 : Rule :=
  ⟨"政府投资基金", "政府投资基金", "", "充分发挥引导带动作用，吸引和带动社会资本支持民营经济发展", .duty⟩
theorem rule_dd13725a4479_34 (e : Evidence) :
    review check_dd13725a4479_34 e = outcome check_dd13725a4479_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd13725a4479_34.context = .yes ∧ e.party check_dd13725a4479_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd13725a4479_34.action = .yes ∧ qualification check_dd13725a4479_34 e = .yes :=
  review_iff check_dd13725a4479_34 e
example : tests check_dd13725a4479_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第四十六条（节选）　县级以上人民政府及其有关部门、法律法规授权的具有管理公共事务职能的组织，应当加强对本单位工作人员的教育培训，引导、督促工作人员树立平等对待各类经济组织的意识，提升服务民营经济组织的水平，依法维护民营经济组织的合法权益。
适用语境与履行义务
-/
def check_dd13725a4479_46 : Rule :=
  ⟨"县级以上人民政府及其有关部门、法律法规授权的具有管理公共事务职能的组织", "县级以上人民政府及其有关部门、法律法规授权的具有管理公共事务职能的组织", "", "加强对本单位工作人员的教育培训，引导、督促工作人员树立平等对待各类经济组织的意识，提升服务民营经济组织的水平，依法维护民营经济组织的合法权益", .duty⟩
theorem rule_dd13725a4479_46 (e : Evidence) :
    review check_dd13725a4479_46 e = outcome check_dd13725a4479_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd13725a4479_46.context = .yes ∧ e.party check_dd13725a4479_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd13725a4479_46.action = .yes ∧ qualification check_dd13725a4479_46 e = .yes :=
  review_iff check_dd13725a4479_46 e
example : tests check_dd13725a4479_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第五十条（节选）　对查封、扣押的涉案财物，应当妥善保管。
适用语境与履行义务
-/
def check_dd13725a4479_50 : Rule :=
  ⟨"对查封、扣押的涉案财物", "对查封、扣押的涉案财物", "", "妥善保管", .duty⟩
theorem rule_dd13725a4479_50 (e : Evidence) :
    review check_dd13725a4479_50 e = outcome check_dd13725a4479_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_dd13725a4479_50.context = .yes ∧ e.party check_dd13725a4479_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dd13725a4479_50.action = .yes ∧ qualification check_dd13725a4479_50 e = .yes :=
  review_iff check_dd13725a4479_50 e
example : tests check_dd13725a4479_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第二条（节选）　在自治区行政区域内从事气象探测、预报、服务和气象灾害防御、气候资源开发利用、气象科学技术研究等活动，应当遵守本条例。
适用语境与履行义务
-/
def check_4f0ce48c8e81_2 : Rule :=
  ⟨"在自治区行政区域内从事气象探测、预报、服务和气象灾害防御、气候资源开发利用、气象科学技术研究等活动", "在自治区行政区域内从事气象探测、预报、服务和气象灾害防御、气候资源开发利用、气象科学技术研究等活动", "", "遵守本条例", .duty⟩
theorem rule_4f0ce48c8e81_2 (e : Evidence) :
    review check_4f0ce48c8e81_2 e = outcome check_4f0ce48c8e81_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f0ce48c8e81_2.context = .yes ∧ e.party check_4f0ce48c8e81_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f0ce48c8e81_2.action = .yes ∧ qualification check_4f0ce48c8e81_2 e = .yes :=
  review_iff check_4f0ce48c8e81_2 e
example : tests check_4f0ce48c8e81_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第七条（节选）　气象台站的探测场地、仪器、设施、标志和气象通信线路受法律保护，任何组织或者个人不得侵占、损毁或者擅自移动。
适用语境与禁止行为
-/
def check_4f0ce48c8e81_7 : Rule :=
  ⟨"气象台站的探测场地、仪器、设施、标志和气象通信线路受法律保护", "任何组织或者个人", "", "侵占、损毁或者擅自移动", .ban⟩
theorem rule_4f0ce48c8e81_7 (e : Evidence) :
    review check_4f0ce48c8e81_7 e = outcome check_4f0ce48c8e81_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f0ce48c8e81_7.context = .yes ∧ e.party check_4f0ce48c8e81_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f0ce48c8e81_7.action = .yes ∧ qualification check_4f0ce48c8e81_7 e = .yes :=
  review_iff check_4f0ce48c8e81_7 e
example : tests check_4f0ce48c8e81_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第十九条（节选）　各级人民政府和有关部门在接到可能发生气象灾害的预测信息时，应当提前采取防御措施，防止或减轻可能造成的损失。
适用语境与履行义务
-/
def check_4f0ce48c8e81_19 : Rule :=
  ⟨"各级人民政府和有关部门在接到可能发生气象灾害的预测信息时", "各级人民政府和有关部门在接到可能发生气象灾害的预测信息时", "", "提前采取防御措施，防止或减轻可能造成的损失", .duty⟩
theorem rule_4f0ce48c8e81_19 (e : Evidence) :
    review check_4f0ce48c8e81_19 e = outcome check_4f0ce48c8e81_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f0ce48c8e81_19.context = .yes ∧ e.party check_4f0ce48c8e81_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f0ce48c8e81_19.action = .yes ∧ qualification check_4f0ce48c8e81_19 e = .yes :=
  review_iff check_4f0ce48c8e81_19 e
example : tests check_4f0ce48c8e81_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第二十条（节选）　县级以上人民政府应当建立和完善防御、减轻气象灾害的工作体系和相应的管理制度，制定气象灾害防御方案，并组织实施。
适用语境与履行义务
-/
def check_4f0ce48c8e81_20 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "建立和完善防御、减轻气象灾害的工作体系和相应的管理制度，制定气象灾害防御方案，并组织实施", .duty⟩
theorem rule_4f0ce48c8e81_20 (e : Evidence) :
    review check_4f0ce48c8e81_20 e = outcome check_4f0ce48c8e81_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f0ce48c8e81_20.context = .yes ∧ e.party check_4f0ce48c8e81_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f0ce48c8e81_20.action = .yes ∧ qualification check_4f0ce48c8e81_20 e = .yes :=
  review_iff check_4f0ce48c8e81_20 e
example : tests check_4f0ce48c8e81_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第二十二条（节选）　县级以上人民政府应当加强对防雷安全工作的领导，督促各部门依法履行防雷安全监督管理职责，全面落实防雷安全责任。
适用语境与履行义务
-/
def check_4f0ce48c8e81_22 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "加强对防雷安全工作的领导，督促各部门依法履行防雷安全监督管理职责，全面落实防雷安全责任", .duty⟩
theorem rule_4f0ce48c8e81_22 (e : Evidence) :
    review check_4f0ce48c8e81_22 e = outcome check_4f0ce48c8e81_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f0ce48c8e81_22.context = .yes ∧ e.party check_4f0ce48c8e81_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f0ce48c8e81_22.action = .yes ∧ qualification check_4f0ce48c8e81_22 e = .yes :=
  review_iff check_4f0ce48c8e81_22 e
example : tests check_4f0ce48c8e81_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第二十五条（节选）　具有大气环境影响评价资质的单位进行工程建设项目大气环境影响评价时，应当使用符合国家气象技术标准的气象资料。
适用语境与履行义务
-/
def check_4f0ce48c8e81_25 : Rule :=
  ⟨"具有大气环境影响评价资质的单位进行工程建设项目大气环境影响评价时", "具有大气环境影响评价资质的单位进行工程建设项目大气环境影响评价时", "", "使用符合国家气象技术标准的气象资料", .duty⟩
theorem rule_4f0ce48c8e81_25 (e : Evidence) :
    review check_4f0ce48c8e81_25 e = outcome check_4f0ce48c8e81_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f0ce48c8e81_25.context = .yes ∧ e.party check_4f0ce48c8e81_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f0ce48c8e81_25.action = .yes ∧ qualification check_4f0ce48c8e81_25 e = .yes :=
  review_iff check_4f0ce48c8e81_25 e
example : tests check_4f0ce48c8e81_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第二条（节选）　在自治区行政区域内从事气象灾害防御活动的，应当遵守本条例。
适用语境与履行义务
-/
def check_3041c040a94d_2 : Rule :=
  ⟨"在自治区行政区域内从事气象灾害防御活动的", "在自治区行政区域内从事气象灾害防御活动的", "", "遵守本条例", .duty⟩
theorem rule_3041c040a94d_2 (e : Evidence) :
    review check_3041c040a94d_2 e = outcome check_3041c040a94d_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_3041c040a94d_2.context = .yes ∧ e.party check_3041c040a94d_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3041c040a94d_2.action = .yes ∧ qualification check_3041c040a94d_2 e = .yes :=
  review_iff check_3041c040a94d_2 e
example : tests check_3041c040a94d_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第四条（节选）　气象灾害防御工作应当坚持以人为本、统筹规划、预防为主、防治结合、科学防御的原则。
适用语境与履行义务
-/
def check_3041c040a94d_4 : Rule :=
  ⟨"气象灾害防御工作", "气象灾害防御工作", "", "坚持以人为本、统筹规划、预防为主、防治结合、科学防御的原则", .duty⟩
theorem rule_3041c040a94d_4 (e : Evidence) :
    review check_3041c040a94d_4 e = outcome check_3041c040a94d_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_3041c040a94d_4.context = .yes ∧ e.party check_3041c040a94d_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3041c040a94d_4.action = .yes ∧ qualification check_3041c040a94d_4 e = .yes :=
  review_iff check_3041c040a94d_4 e
example : tests check_3041c040a94d_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第六条（节选）　气象灾害监测站点应当接受气象主管机构对其气象工作的指导、监督和行业管理。
适用语境与履行义务
-/
def check_3041c040a94d_6 : Rule :=
  ⟨"气象灾害监测站点", "气象灾害监测站点", "", "接受气象主管机构对其气象工作的指导、监督和行业管理", .duty⟩
theorem rule_3041c040a94d_6 (e : Evidence) :
    review check_3041c040a94d_6 e = outcome check_3041c040a94d_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_3041c040a94d_6.context = .yes ∧ e.party check_3041c040a94d_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3041c040a94d_6.action = .yes ∧ qualification check_3041c040a94d_6 e = .yes :=
  review_iff check_3041c040a94d_6 e
example : tests check_3041c040a94d_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第七条（节选）　县级以上人民政府应当支持和鼓励气象灾害防御的科学技术研究，宣传普及气象灾害防御知识，推广先进的气象灾害防御技术，并纳入本地区的科技发展规划。
适用语境与履行义务
-/
def check_3041c040a94d_7 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "支持和鼓励气象灾害防御的科学技术研究，宣传普及气象灾害防御知识，推广先进的气象灾害防御技术，并纳入本地区的科技发展规划", .duty⟩
theorem rule_3041c040a94d_7 (e : Evidence) :
    review check_3041c040a94d_7 e = outcome check_3041c040a94d_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_3041c040a94d_7.context = .yes ∧ e.party check_3041c040a94d_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3041c040a94d_7.action = .yes ∧ qualification check_3041c040a94d_7 e = .yes :=
  review_iff check_3041c040a94d_7 e
example : tests check_3041c040a94d_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第八条（节选）　公民、法人和其他组织应当参与气象灾害防御工作，增强防御气象灾害意识，提高避险、避灾减灾、自救互救等应救能力。
适用语境与履行义务
-/
def check_3041c040a94d_8 : Rule :=
  ⟨"公民、法人和其他组织", "公民、法人和其他组织", "", "参与气象灾害防御工作，增强防御气象灾害意识，提高避险、避灾减灾、自救互救等应救能力", .duty⟩
theorem rule_3041c040a94d_8 (e : Evidence) :
    review check_3041c040a94d_8 e = outcome check_3041c040a94d_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_3041c040a94d_8.context = .yes ∧ e.party check_3041c040a94d_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3041c040a94d_8.action = .yes ∧ qualification check_3041c040a94d_8 e = .yes :=
  review_iff check_3041c040a94d_8 e
example : tests check_3041c040a94d_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第十一条（节选）　气象灾害防御规划应当作为城市总体规划、镇总体规划的强制性内容。
适用语境与履行义务
-/
def check_3041c040a94d_11 : Rule :=
  ⟨"气象灾害防御规划", "气象灾害防御规划", "", "作为城市总体规划、镇总体规划的强制性内容", .duty⟩
theorem rule_3041c040a94d_11 (e : Evidence) :
    review check_3041c040a94d_11 e = outcome check_3041c040a94d_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_3041c040a94d_11.context = .yes ∧ e.party check_3041c040a94d_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3041c040a94d_11.action = .yes ∧ qualification check_3041c040a94d_11 e = .yes :=
  review_iff check_3041c040a94d_11 e
example : tests check_3041c040a94d_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第十四条（节选）　气象灾害防御设施因不可抗力或者其他因素遭受破坏时，县级以上人民政府应当及时组织修复，确保气象灾害防御设施正常运行、使用。
适用语境与履行义务
-/
def check_3041c040a94d_14 : Rule :=
  ⟨"气象灾害防御设施因不可抗力或者其他因素遭受破坏时", "县级以上人民政府", "", "及时组织修复，确保气象灾害防御设施正常运行、使用", .duty⟩
theorem rule_3041c040a94d_14 (e : Evidence) :
    review check_3041c040a94d_14 e = outcome check_3041c040a94d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_3041c040a94d_14.context = .yes ∧ e.party check_3041c040a94d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3041c040a94d_14.action = .yes ∧ qualification check_3041c040a94d_14 e = .yes :=
  review_iff check_3041c040a94d_14 e
example : tests check_3041c040a94d_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第十六条（节选）　新建、扩建、改建工程项目涉及危害气象探测环境许可事项的，未经气象主管机构同意，发展和改革、住房和城乡建设、自然资源等行政主管部门不得审批或者核准。
适用语境与禁止行为
-/
def check_3041c040a94d_16 : Rule :=
  ⟨"新建、扩建、改建工程项目涉及危害气象探测环境许可事项的，未经气象主管机构同意", "发展和改革、住房和城乡建设、自然资源等行政主管部门", "", "审批或者核准", .ban⟩
theorem rule_3041c040a94d_16 (e : Evidence) :
    review check_3041c040a94d_16 e = outcome check_3041c040a94d_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_3041c040a94d_16.context = .yes ∧ e.party check_3041c040a94d_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3041c040a94d_16.action = .yes ∧ qualification check_3041c040a94d_16 e = .yes :=
  review_iff check_3041c040a94d_16 e
example : tests check_3041c040a94d_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第二十条（节选）　各级人民政府及其有关部门应当根据暴雪冰冻、大风、沙尘暴发生情况，加强对水、电、气、暖、通信等线路的规划、设计、铺设和维护，保证安全畅通，提高防御暴雪冰冻、大风灾害的能力。
适用语境与履行义务
-/
def check_3041c040a94d_20 : Rule :=
  ⟨"各级人民政府及其有关部门", "各级人民政府及其有关部门", "", "根据暴雪冰冻、大风、沙尘暴发生情况，加强对水、电、气、暖、通信等线路的规划、设计、铺设和维护，保证安全畅通，提高防御暴雪冰冻、大风灾害的能力", .duty⟩
theorem rule_3041c040a94d_20 (e : Evidence) :
    review check_3041c040a94d_20 e = outcome check_3041c040a94d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_3041c040a94d_20.context = .yes ∧ e.party check_3041c040a94d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3041c040a94d_20.action = .yes ∧ qualification check_3041c040a94d_20 e = .yes :=
  review_iff check_3041c040a94d_20 e
example : tests check_3041c040a94d_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第二十一条（节选）　发现干旱、沙尘暴和暴雨雪等气候征兆的，气象主管机构所属气象台站应当加强气象灾害监测，对灾害可能发生的区域及强度等级及时做出预报。
适用语境与履行义务
-/
def check_3041c040a94d_21 : Rule :=
  ⟨"发现干旱、沙尘暴和暴雨雪等气候征兆的", "气象主管机构所属气象台站", "", "加强气象灾害监测，对灾害可能发生的区域及强度等级及时做出预报", .duty⟩
theorem rule_3041c040a94d_21 (e : Evidence) :
    review check_3041c040a94d_21 e = outcome check_3041c040a94d_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_3041c040a94d_21.context = .yes ∧ e.party check_3041c040a94d_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3041c040a94d_21.action = .yes ∧ qualification check_3041c040a94d_21 e = .yes :=
  review_iff check_3041c040a94d_21 e
example : tests check_3041c040a94d_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffcefa4931cc
原文节选
第二十二条（节选）　县级以上人民政府应当将防雷减灾工作纳入公共安全监督管理的范围。
适用语境与履行义务
-/
def check_3041c040a94d_22 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "将防雷减灾工作纳入公共安全监督管理的范围", .duty⟩
theorem rule_3041c040a94d_22 (e : Evidence) :
    review check_3041c040a94d_22 e = outcome check_3041c040a94d_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_3041c040a94d_22.context = .yes ∧ e.party check_3041c040a94d_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3041c040a94d_22.action = .yes ∧ qualification check_3041c040a94d_22 e = .yes :=
  review_iff check_3041c040a94d_22 e
example : tests check_3041c040a94d_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第三条（节选）　水污染防治应当坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则。
适用语境与履行义务
-/
def check_5481e0afd7a1_3 : Rule :=
  ⟨"水污染防治", "水污染防治", "", "坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则", .duty⟩
theorem rule_5481e0afd7a1_3 (e : Evidence) :
    review check_5481e0afd7a1_3 e = outcome check_5481e0afd7a1_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_5481e0afd7a1_3.context = .yes ∧ e.party check_5481e0afd7a1_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5481e0afd7a1_3.action = .yes ∧ qualification check_5481e0afd7a1_3 e = .yes :=
  review_iff check_5481e0afd7a1_3 e
example : tests check_5481e0afd7a1_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第十二条（节选）　排放工业废水的企业应当采取有效措施，收集和处理产生的全部废水，防止污染水生态环境。
适用语境与履行义务
-/
def check_5481e0afd7a1_12 : Rule :=
  ⟨"排放工业废水的企业", "排放工业废水的企业", "", "采取有效措施，收集和处理产生的全部废水，防止污染水生态环境", .duty⟩
theorem rule_5481e0afd7a1_12 (e : Evidence) :
    review check_5481e0afd7a1_12 e = outcome check_5481e0afd7a1_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_5481e0afd7a1_12.context = .yes ∧ e.party check_5481e0afd7a1_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5481e0afd7a1_12.action = .yes ∧ qualification check_5481e0afd7a1_12 e = .yes :=
  review_iff check_5481e0afd7a1_12 e
example : tests check_5481e0afd7a1_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第十三条（节选）　新建排放重点水污染物的工业项目应当进入符合相关产业规划的工业集聚区。
适用语境与履行义务
-/
def check_5481e0afd7a1_13 : Rule :=
  ⟨"新建排放重点水污染物的工业项目", "新建排放重点水污染物的工业项目", "", "进入符合相关产业规划的工业集聚区", .duty⟩
theorem rule_5481e0afd7a1_13 (e : Evidence) :
    review check_5481e0afd7a1_13 e = outcome check_5481e0afd7a1_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5481e0afd7a1_13.context = .yes ∧ e.party check_5481e0afd7a1_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5481e0afd7a1_13.action = .yes ∧ qualification check_5481e0afd7a1_13 e = .yes :=
  review_iff check_5481e0afd7a1_13 e
example : tests check_5481e0afd7a1_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第十五条（节选）　排放工业废水的企业应当在排污口建设取样井（口），为生态环境主管部门和污水集中处理设施的运营单位提供取样、监测等便利条件。
适用语境与履行义务
-/
def check_5481e0afd7a1_15 : Rule :=
  ⟨"排放工业废水的企业", "排放工业废水的企业", "", "在排污口建设取样井（口），为生态环境主管部门和污水集中处理设施的运营单位提供取样、监测等便利条件", .duty⟩
theorem rule_5481e0afd7a1_15 (e : Evidence) :
    review check_5481e0afd7a1_15 e = outcome check_5481e0afd7a1_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_5481e0afd7a1_15.context = .yes ∧ e.party check_5481e0afd7a1_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5481e0afd7a1_15.action = .yes ∧ qualification check_5481e0afd7a1_15 e = .yes :=
  review_iff check_5481e0afd7a1_15 e
example : tests check_5481e0afd7a1_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第三十四条（节选）　经批准划定的饮用水水源保护区不得擅自调整。
限定方式与禁止行为
-/
def check_5481e0afd7a1_34 : Rule :=
  ⟨"经批准划定的饮用水水源保护区", "经批准划定的饮用水水源保护区", "擅自", "调整", .ban⟩
theorem rule_5481e0afd7a1_34 (e : Evidence) :
    review check_5481e0afd7a1_34 e = outcome check_5481e0afd7a1_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_5481e0afd7a1_34.context = .yes ∧ e.party check_5481e0afd7a1_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5481e0afd7a1_34.action = .yes ∧ qualification check_5481e0afd7a1_34 e = .yes :=
  review_iff check_5481e0afd7a1_34 e
example : tests check_5481e0afd7a1_34 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第四十一条（节选）　县级以上人民政府应当组织生态环境、自然资源、水行政等部门建立健全水生态环境监测网络和信息平台，实现对重点地区的有效监测。
适用语境与履行义务
-/
def check_5481e0afd7a1_41 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "组织生态环境、自然资源、水行政等部门建立健全水生态环境监测网络和信息平台，实现对重点地区的有效监测", .duty⟩
theorem rule_5481e0afd7a1_41 (e : Evidence) :
    review check_5481e0afd7a1_41 e = outcome check_5481e0afd7a1_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_5481e0afd7a1_41.context = .yes ∧ e.party check_5481e0afd7a1_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5481e0afd7a1_41.action = .yes ∧ qualification check_5481e0afd7a1_41 e = .yes :=
  review_iff check_5481e0afd7a1_41 e
example : tests check_5481e0afd7a1_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第三十五条（节选）　开采（勘查）煤、石油等矿产资源、修建地下工程的，建设单位应当对水生态环境进行科学评价，并根据评价结果采取相应措施，防止疏干排水、施工降水造成地下水水位下降、水体污染、水源枯竭或者地面塌陷。
适用语境与履行义务
-/
def check_6c459d7cdb52_35 : Rule :=
  ⟨"开采（勘查）煤、石油等矿产资源、修建地下工程的", "建设单位", "", "对水生态环境进行科学评价，并根据评价结果采取相应措施，防止疏干排水、施工降水造成地下水水位下降、水体污染、水源枯竭或者地面塌陷", .duty⟩
theorem rule_6c459d7cdb52_35 (e : Evidence) :
    review check_6c459d7cdb52_35 e = outcome check_6c459d7cdb52_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c459d7cdb52_35.context = .yes ∧ e.party check_6c459d7cdb52_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c459d7cdb52_35.action = .yes ∧ qualification check_6c459d7cdb52_35 e = .yes :=
  review_iff check_6c459d7cdb52_35 e
example : tests check_6c459d7cdb52_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第十四条（节选）　排污许可证应当载明企业事业单位和其他生产经营者的名称、污染物的排放种类、排放浓度、排放数量、排放方式、有效期限、排污口设置、污染防治工艺和设施等事项。
适用语境与履行义务
-/
def check_bed5e5192b3f_14 : Rule :=
  ⟨"排污许可证", "排污许可证", "", "载明企业事业单位和其他生产经营者的名称、污染物的排放种类、排放浓度、排放数量、排放方式、有效期限、排污口设置、污染防治工艺和设施等事项", .duty⟩
theorem rule_bed5e5192b3f_14 (e : Evidence) :
    review check_bed5e5192b3f_14 e = outcome check_bed5e5192b3f_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed5e5192b3f_14.context = .yes ∧ e.party check_bed5e5192b3f_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed5e5192b3f_14.action = .yes ∧ qualification check_bed5e5192b3f_14 e = .yes :=
  review_iff check_bed5e5192b3f_14 e
example : tests check_bed5e5192b3f_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第二十二条（节选）　实行排污许可管理的企业事业单位和其他生产经营者应当按照规定向社会公开污染物排放种类、排放浓度和排放量，以及污染防治设施的建设运行情况、自行监测数据等污染物排放信息，接受社会监督。
适用语境与履行义务
-/
def check_bed5e5192b3f_22 : Rule :=
  ⟨"实行排污许可管理的企业事业单位和其他生产经营者", "实行排污许可管理的企业事业单位和其他生产经营者", "", "按照规定向社会公开污染物排放种类、排放浓度和排放量，以及污染防治设施的建设运行情况、自行监测数据等污染物排放信息，接受社会监督", .duty⟩
theorem rule_bed5e5192b3f_22 (e : Evidence) :
    review check_bed5e5192b3f_22 e = outcome check_bed5e5192b3f_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed5e5192b3f_22.context = .yes ∧ e.party check_bed5e5192b3f_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed5e5192b3f_22.action = .yes ∧ qualification check_bed5e5192b3f_22 e = .yes :=
  review_iff check_bed5e5192b3f_22 e
example : tests check_bed5e5192b3f_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区污染物排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036bdb03839b8
原文节选
第二十七条（节选）　县级以上人民政府生态环境主管部门应当加强监测数据质量管理，建立监测数据共享机制。
适用语境与履行义务
-/
def check_bed5e5192b3f_27 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门", "县级以上人民政府生态环境主管部门", "", "加强监测数据质量管理，建立监测数据共享机制", .duty⟩
theorem rule_bed5e5192b3f_27 (e : Evidence) :
    review check_bed5e5192b3f_27 e = outcome check_bed5e5192b3f_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_bed5e5192b3f_27.context = .yes ∧ e.party check_bed5e5192b3f_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bed5e5192b3f_27.action = .yes ∧ qualification check_bed5e5192b3f_27 e = .yes :=
  review_iff check_bed5e5192b3f_27 e
example : tests check_bed5e5192b3f_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第三条（节选）　河湖管理保护应当坚持科学规划、保护优先、综合施策、系统治理、合理利用的原则。
适用语境与履行义务
-/
def check_2bc87f90eaa3_3 : Rule :=
  ⟨"河湖管理保护", "河湖管理保护", "", "坚持科学规划、保护优先、综合施策、系统治理、合理利用的原则", .duty⟩
theorem rule_2bc87f90eaa3_3 (e : Evidence) :
    review check_2bc87f90eaa3_3 e = outcome check_2bc87f90eaa3_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_2bc87f90eaa3_3.context = .yes ∧ e.party check_2bc87f90eaa3_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2bc87f90eaa3_3.action = .yes ∧ qualification check_2bc87f90eaa3_3 e = .yes :=
  review_iff check_2bc87f90eaa3_3 e
example : tests check_2bc87f90eaa3_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第十三条（节选）　自治区人民政府应当根据相关法律法规和国家有关规定和标准，划定河湖管理范围并公布，明确河湖水域岸线等水生态空间管控规定，严格控制开发利用行为。
适用语境与履行义务
-/
def check_2bc87f90eaa3_13 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "根据相关法律法规和国家有关规定和标准，划定河湖管理范围并公布，明确河湖水域岸线等水生态空间管控规定，严格控制开发利用行为", .duty⟩
theorem rule_2bc87f90eaa3_13 (e : Evidence) :
    review check_2bc87f90eaa3_13 e = outcome check_2bc87f90eaa3_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_2bc87f90eaa3_13.context = .yes ∧ e.party check_2bc87f90eaa3_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2bc87f90eaa3_13.action = .yes ∧ qualification check_2bc87f90eaa3_13 e = .yes :=
  review_iff check_2bc87f90eaa3_13 e
example : tests check_2bc87f90eaa3_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第四条（节选）　法制宣传教育工作应当坚持全面规划，统一组织，突出重点，分类指导的原则。
适用语境与履行义务
-/
def check_e83f645c482c_4 : Rule :=
  ⟨"法制宣传教育工作", "法制宣传教育工作", "", "坚持全面规划，统一组织，突出重点，分类指导的原则", .duty⟩
theorem rule_e83f645c482c_4 (e : Evidence) :
    review check_e83f645c482c_4 e = outcome check_e83f645c482c_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_e83f645c482c_4.context = .yes ∧ e.party check_e83f645c482c_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e83f645c482c_4.action = .yes ∧ qualification check_e83f645c482c_4 e = .yes :=
  review_iff check_e83f645c482c_4 e
example : tests check_e83f645c482c_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第九条（节选）　有效期满三个月前，持证单位应当向自治区人民政府自然资源主管部门提出换证申请。
适用语境与履行义务
-/
def check_2ddb56b6a1aa_9 : Rule :=
  ⟨"有效期满三个月前", "持证单位", "", "向自治区人民政府自然资源主管部门提出换证申请", .duty⟩
theorem rule_2ddb56b6a1aa_9 (e : Evidence) :
    review check_2ddb56b6a1aa_9 e = outcome check_2ddb56b6a1aa_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ddb56b6a1aa_9.context = .yes ∧ e.party check_2ddb56b6a1aa_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ddb56b6a1aa_9.action = .yes ∧ qualification check_2ddb56b6a1aa_9 e = .yes :=
  review_iff check_2ddb56b6a1aa_9 e
example : tests check_2ddb56b6a1aa_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第十六条（节选）　使用已完成的国家和自治区基础地理信息数据的单位，不得擅自利用基础测绘资料生成地理信息数据。
限定方式与禁止行为
-/
def check_2ddb56b6a1aa_16 : Rule :=
  ⟨"使用已完成的国家和自治区基础地理信息数据的单位", "使用已完成的国家和自治区基础地理信息数据的单位", "擅自", "利用基础测绘资料生成地理信息数据", .ban⟩
theorem rule_2ddb56b6a1aa_16 (e : Evidence) :
    review check_2ddb56b6a1aa_16 e = outcome check_2ddb56b6a1aa_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ddb56b6a1aa_16.context = .yes ∧ e.party check_2ddb56b6a1aa_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ddb56b6a1aa_16.action = .yes ∧ qualification check_2ddb56b6a1aa_16 e = .yes :=
  review_iff check_2ddb56b6a1aa_16 e
example : tests check_2ddb56b6a1aa_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第二十三条（节选）　各级人民政府自然资源主管部门，应当加强对测绘成果质量的监督检查，并向测绘单位提供相关的咨询服务。
适用语境与履行义务
-/
def check_2ddb56b6a1aa_23 : Rule :=
  ⟨"各级人民政府自然资源主管部门", "各级人民政府自然资源主管部门", "", "加强对测绘成果质量的监督检查，并向测绘单位提供相关的咨询服务", .duty⟩
theorem rule_2ddb56b6a1aa_23 (e : Evidence) :
    review check_2ddb56b6a1aa_23 e = outcome check_2ddb56b6a1aa_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ddb56b6a1aa_23.context = .yes ∧ e.party check_2ddb56b6a1aa_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ddb56b6a1aa_23.action = .yes ∧ qualification check_2ddb56b6a1aa_23 e = .yes :=
  review_iff check_2ddb56b6a1aa_23 e
example : tests check_2ddb56b6a1aa_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第二十六条（节选）　在自治区行政区域内编制、印刷、出版、展示、登载地图，应当遵守测绘法律、行政法规和本条例的规定。
适用语境与履行义务
-/
def check_2ddb56b6a1aa_26 : Rule :=
  ⟨"在自治区行政区域内编制、印刷、出版、展示、登载地图", "在自治区行政区域内编制、印刷、出版、展示、登载地图", "", "遵守测绘法律、行政法规和本条例的规定", .duty⟩
theorem rule_2ddb56b6a1aa_26 (e : Evidence) :
    review check_2ddb56b6a1aa_26 e = outcome check_2ddb56b6a1aa_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ddb56b6a1aa_26.context = .yes ∧ e.party check_2ddb56b6a1aa_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ddb56b6a1aa_26.action = .yes ∧ qualification check_2ddb56b6a1aa_26 e = .yes :=
  review_iff check_2ddb56b6a1aa_26 e
example : tests check_2ddb56b6a1aa_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第三条（节选）　在自治区行政区域内从事清真食品生产、经营、管理活动，应当遵守本条例。
适用语境与履行义务
-/
def check_90ce0cc03161_3 : Rule :=
  ⟨"在自治区行政区域内从事清真食品生产、经营、管理活动", "在自治区行政区域内从事清真食品生产、经营、管理活动", "", "遵守本条例", .duty⟩
theorem rule_90ce0cc03161_3 (e : Evidence) :
    review check_90ce0cc03161_3 e = outcome check_90ce0cc03161_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_90ce0cc03161_3.context = .yes ∧ e.party check_90ce0cc03161_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_90ce0cc03161_3.action = .yes ∧ qualification check_90ce0cc03161_3 e = .yes :=
  review_iff check_90ce0cc03161_3 e
example : tests check_90ce0cc03161_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第十条（节选）　申领《清真食品准营证》的个体工商户，其业主及主要烹饪人员必须是回族等有清真饮食习惯的少数民族。
适用语境与履行义务
-/
def check_90ce0cc03161_10 : Rule :=
  ⟨"申领《清真食品准营证》的个体工商户", "其业主及主要烹饪人员", "", "是回族等有清真饮食习惯的少数民族", .duty⟩
theorem rule_90ce0cc03161_10 (e : Evidence) :
    review check_90ce0cc03161_10 e = outcome check_90ce0cc03161_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_90ce0cc03161_10.context = .yes ∧ e.party check_90ce0cc03161_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_90ce0cc03161_10.action = .yes ∧ qualification check_90ce0cc03161_10 e = .yes :=
  review_iff check_90ce0cc03161_10 e
example : tests check_90ce0cc03161_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第十八条（节选）　生产清真牛羊肉和其他清真畜、禽肉，应当按照清真饮食习惯屠宰。
适用语境与履行义务
-/
def check_90ce0cc03161_18 : Rule :=
  ⟨"生产清真牛羊肉和其他清真畜、禽肉", "生产清真牛羊肉和其他清真畜、禽肉", "", "按照清真饮食习惯屠宰", .duty⟩
theorem rule_90ce0cc03161_18 (e : Evidence) :
    review check_90ce0cc03161_18 e = outcome check_90ce0cc03161_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_90ce0cc03161_18.context = .yes ∧ e.party check_90ce0cc03161_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_90ce0cc03161_18.action = .yes ∧ qualification check_90ce0cc03161_18 e = .yes :=
  review_iff check_90ce0cc03161_18 e
example : tests check_90ce0cc03161_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第十九条（节选）　任何人不得将回族等有清真饮食习惯的少数民族禁忌的食品、原料带入清真食品生产、经营场所。
适用语境与禁止行为
-/
def check_90ce0cc03161_19 : Rule :=
  ⟨"任何人", "任何人", "", "将回族等有清真饮食习惯的少数民族禁忌的食品、原料带入清真食品生产、经营场所", .ban⟩
theorem rule_90ce0cc03161_19 (e : Evidence) :
    review check_90ce0cc03161_19 e = outcome check_90ce0cc03161_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_90ce0cc03161_19.context = .yes ∧ e.party check_90ce0cc03161_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_90ce0cc03161_19.action = .yes ∧ qualification check_90ce0cc03161_19 e = .yes :=
  review_iff check_90ce0cc03161_19 e
example : tests check_90ce0cc03161_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第四条（节选）　湿地保护应当遵循保护优先、严格管理、系统治理、科学修复、合理利用、持续发展的原则。
适用语境与履行义务
-/
def check_d54ad78be947_4 : Rule :=
  ⟨"湿地保护", "湿地保护", "", "遵循保护优先、严格管理、系统治理、科学修复、合理利用、持续发展的原则", .duty⟩
theorem rule_d54ad78be947_4 (e : Evidence) :
    review check_d54ad78be947_4 e = outcome check_d54ad78be947_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d54ad78be947_4.context = .yes ∧ e.party check_d54ad78be947_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d54ad78be947_4.action = .yes ∧ qualification check_d54ad78be947_4 e = .yes :=
  review_iff check_d54ad78be947_4 e
example : tests check_d54ad78be947_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第十四条（节选）　编制湿地保护规划，应当通过论证会、听证会等形式，广泛征求有关单位、专家和公众的意见。
适用语境与履行义务
-/
def check_d54ad78be947_14 : Rule :=
  ⟨"编制湿地保护规划", "编制湿地保护规划", "", "通过论证会、听证会等形式，广泛征求有关单位、专家和公众的意见", .duty⟩
theorem rule_d54ad78be947_14 (e : Evidence) :
    review check_d54ad78be947_14 e = outcome check_d54ad78be947_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d54ad78be947_14.context = .yes ∧ e.party check_d54ad78be947_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d54ad78be947_14.action = .yes ∧ qualification check_d54ad78be947_14 e = .yes :=
  review_iff check_d54ad78be947_14 e
example : tests check_d54ad78be947_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第十七条（节选）　湿地自然保护区应当列入自治区级重要湿地名录。
适用语境与履行义务
-/
def check_d54ad78be947_17 : Rule :=
  ⟨"湿地自然保护区", "湿地自然保护区", "", "列入自治区级重要湿地名录", .duty⟩
theorem rule_d54ad78be947_17 (e : Evidence) :
    review check_d54ad78be947_17 e = outcome check_d54ad78be947_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_d54ad78be947_17.context = .yes ∧ e.party check_d54ad78be947_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d54ad78be947_17.action = .yes ∧ qualification check_d54ad78be947_17 e = .yes :=
  review_iff check_d54ad78be947_17 e
example : tests check_d54ad78be947_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第二十一条（节选）　县级以上人民政府林业草原主管部门应当加强对一般湿地的动态监测。
适用语境与履行义务
-/
def check_d54ad78be947_21 : Rule :=
  ⟨"县级以上人民政府林业草原主管部门", "县级以上人民政府林业草原主管部门", "", "加强对一般湿地的动态监测", .duty⟩
theorem rule_d54ad78be947_21 (e : Evidence) :
    review check_d54ad78be947_21 e = outcome check_d54ad78be947_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_d54ad78be947_21.context = .yes ∧ e.party check_d54ad78be947_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d54ad78be947_21.action = .yes ∧ qualification check_d54ad78be947_21 e = .yes :=
  review_iff check_d54ad78be947_21 e
example : tests check_d54ad78be947_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第三十二条（节选）　在重要湿地内从事捕捞作业的，应当严格遵守渔业管理的法律法规。
限定方式与履行义务
-/
def check_d54ad78be947_32 : Rule :=
  ⟨"在重要湿地内从事捕捞作业的", "在重要湿地内从事捕捞作业的", "严格", "遵守渔业管理的法律法规", .duty⟩
theorem rule_d54ad78be947_32 (e : Evidence) :
    review check_d54ad78be947_32 e = outcome check_d54ad78be947_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_d54ad78be947_32.context = .yes ∧ e.party check_d54ad78be947_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d54ad78be947_32.action = .yes ∧ qualification check_d54ad78be947_32 e = .yes :=
  review_iff check_d54ad78be947_32 e
example : tests check_d54ad78be947_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第三条（节选）　燃气工作应当坚持统筹规划、保障安全、确保供应、规范服务、节能高效、依法监管的原则。
适用语境与履行义务
-/
def check_31dd8a21a374_3 : Rule :=
  ⟨"燃气工作", "燃气工作", "", "坚持统筹规划、保障安全、确保供应、规范服务、节能高效、依法监管的原则", .duty⟩
theorem rule_31dd8a21a374_3 (e : Evidence) :
    review check_31dd8a21a374_3 e = outcome check_31dd8a21a374_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_31dd8a21a374_3.context = .yes ∧ e.party check_31dd8a21a374_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31dd8a21a374_3.action = .yes ∧ qualification check_31dd8a21a374_3 e = .yes :=
  review_iff check_31dd8a21a374_3 e
example : tests check_31dd8a21a374_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第十一条（节选）　城乡建设应当按照国土空间规划和燃气发展规划配套建设燃气设施或者预留燃气设施建设用地。
适用语境与履行义务
-/
def check_31dd8a21a374_11 : Rule :=
  ⟨"城乡建设", "城乡建设", "", "按照国土空间规划和燃气发展规划配套建设燃气设施或者预留燃气设施建设用地", .duty⟩
theorem rule_31dd8a21a374_11 (e : Evidence) :
    review check_31dd8a21a374_11 e = outcome check_31dd8a21a374_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_31dd8a21a374_11.context = .yes ∧ e.party check_31dd8a21a374_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31dd8a21a374_11.action = .yes ∧ qualification check_31dd8a21a374_11 e = .yes :=
  review_iff check_31dd8a21a374_11 e
example : tests check_31dd8a21a374_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第十三条（节选）　燃气设施建设工程自竣工验收合格之日起十五日内，建设单位应当将竣工验收情况报燃气管理部门备案，并在三个月内向城建档案管理机构移交建设项目档案。
适用语境与履行义务
-/
def check_31dd8a21a374_13 : Rule :=
  ⟨"燃气设施建设工程自竣工验收合格之日起十五日内", "建设单位", "", "将竣工验收情况报燃气管理部门备案，并在三个月内向城建档案管理机构移交建设项目档案", .duty⟩
theorem rule_31dd8a21a374_13 (e : Evidence) :
    review check_31dd8a21a374_13 e = outcome check_31dd8a21a374_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_31dd8a21a374_13.context = .yes ∧ e.party check_31dd8a21a374_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31dd8a21a374_13.action = .yes ∧ qualification check_31dd8a21a374_13 e = .yes :=
  review_iff check_31dd8a21a374_13 e
example : tests check_31dd8a21a374_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第十五条（节选）　从事燃气经营活动的企业，应当向设区的市人民政府燃气管理部门申请核发燃气经营许可证，并依照许可的经营类别、区域和期限等从事燃气经营活动。
适用语境与履行义务
-/
def check_31dd8a21a374_15 : Rule :=
  ⟨"从事燃气经营活动的企业", "从事燃气经营活动的企业", "", "向设区的市人民政府燃气管理部门申请核发燃气经营许可证，并依照许可的经营类别、区域和期限等从事燃气经营活动", .duty⟩
theorem rule_31dd8a21a374_15 (e : Evidence) :
    review check_31dd8a21a374_15 e = outcome check_31dd8a21a374_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_31dd8a21a374_15.context = .yes ∧ e.party check_31dd8a21a374_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31dd8a21a374_15.action = .yes ∧ qualification check_31dd8a21a374_15 e = .yes :=
  review_iff check_31dd8a21a374_15 e
example : tests check_31dd8a21a374_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第十六条（节选）　燃气经营企业应当建立健全全员安全生产责任制和安全生产规章制度，加强安全生产标准化、信息化建设，加大安全生产投入。
适用语境与履行义务
-/
def check_31dd8a21a374_16 : Rule :=
  ⟨"燃气经营企业", "燃气经营企业", "", "建立健全全员安全生产责任制和安全生产规章制度，加强安全生产标准化、信息化建设，加大安全生产投入", .duty⟩
theorem rule_31dd8a21a374_16 (e : Evidence) :
    review check_31dd8a21a374_16 e = outcome check_31dd8a21a374_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_31dd8a21a374_16.context = .yes ∧ e.party check_31dd8a21a374_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31dd8a21a374_16.action = .yes ∧ qualification check_31dd8a21a374_16 e = .yes :=
  review_iff check_31dd8a21a374_16 e
example : tests check_31dd8a21a374_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第三十三条（节选）　燃气经营企业应当设置并向社会公布抢险抢修电话，设专岗每天二十四小时值班。
适用语境与履行义务
-/
def check_31dd8a21a374_33 : Rule :=
  ⟨"燃气经营企业", "燃气经营企业", "", "设置并向社会公布抢险抢修电话，设专岗每天二十四小时值班", .duty⟩
theorem rule_31dd8a21a374_33 (e : Evidence) :
    review check_31dd8a21a374_33 e = outcome check_31dd8a21a374_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_31dd8a21a374_33.context = .yes ∧ e.party check_31dd8a21a374_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_31dd8a21a374_33.action = .yes ∧ qualification check_31dd8a21a374_33 e = .yes :=
  review_iff check_31dd8a21a374_33 e
example : tests check_31dd8a21a374_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
