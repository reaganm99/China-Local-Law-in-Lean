import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第七条（节选）　自贸试验区建立以支持改革创新为导向的考核评估机制，对各片区的考核评估应当按照国家制定的考核评估办法统一执行，
首项明确行为的履行义务
-/
def check_91637a509686_7 : Rule :=
  ⟨"自贸试验区建立以支持改革创新为导向的考核评估机制", "对各片区的考核评估", "", "按照国家制定的考核评估办法统一执行", .duty⟩
theorem rule_91637a509686_7 (e : Evidence) :
    review check_91637a509686_7 e = outcome check_91637a509686_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_91637a509686_7.context = .yes ∧ e.party check_91637a509686_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_91637a509686_7.action = .yes ∧ qualification check_91637a509686_7 e = .yes :=
  review_iff check_91637a509686_7 e
example : tests check_91637a509686_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第三十一条（节选）　管理专利工作的部门查处假冒专利案件，应当自立案之日起1个月内查处结案，
首项明确行为的履行义务
-/
def check_8db0bf5a8a17_31 : Rule :=
  ⟨"管理专利工作的部门查处假冒专利案件，", "本分句依上下文确定的适用主体", "", "自立案之日起1个月内查处结案", .duty⟩
theorem rule_8db0bf5a8a17_31 (e : Evidence) :
    review check_8db0bf5a8a17_31 e = outcome check_8db0bf5a8a17_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_8db0bf5a8a17_31.context = .yes ∧ e.party check_8db0bf5a8a17_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8db0bf5a8a17_31.action = .yes ∧ qualification check_8db0bf5a8a17_31 e = .yes :=
  review_iff check_8db0bf5a8a17_31 e
example : tests check_8db0bf5a8a17_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第十一条（节选）　县级以上人民政府应当支持中医医疗机构组建多种形式的医疗联合体，
首项明确行为的履行义务
-/
def check_e0158d0e7f7b_11 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "支持中医医疗机构组建多种形式的医疗联合体", .duty⟩
theorem rule_e0158d0e7f7b_11 (e : Evidence) :
    review check_e0158d0e7f7b_11 e = outcome check_e0158d0e7f7b_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0158d0e7f7b_11.context = .yes ∧ e.party check_e0158d0e7f7b_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0158d0e7f7b_11.action = .yes ∧ qualification check_e0158d0e7f7b_11 e = .yes :=
  review_iff check_e0158d0e7f7b_11 e
example : tests check_e0158d0e7f7b_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文节选
第四条（节选）　各级人民政府及有关管理部门应当鼓励一切组织和个人对产品质量进行监督，
首项明确行为的履行义务
-/
def check_a038fca6cae9_4 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府及有关管理部门", "", "鼓励一切组织和个人对产品质量进行监督", .duty⟩
theorem rule_a038fca6cae9_4 (e : Evidence) :
    review check_a038fca6cae9_4 e = outcome check_a038fca6cae9_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_a038fca6cae9_4.context = .yes ∧ e.party check_a038fca6cae9_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a038fca6cae9_4.action = .yes ∧ qualification check_a038fca6cae9_4 e = .yes :=
  review_iff check_a038fca6cae9_4 e
example : tests check_a038fca6cae9_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第三十五条（节选）　常务委员会会议审议地方性法规案时，会议工作人员应当全面、准确地记录分组会议审议的意见，
首项明确行为的履行义务
-/
def check_97c3cc85b930_35 : Rule :=
  ⟨"常务委员会会议审议地方性法规案时", "会议工作人员", "", "全面、准确地记录分组会议审议的意见", .duty⟩
theorem rule_97c3cc85b930_35 (e : Evidence) :
    review check_97c3cc85b930_35 e = outcome check_97c3cc85b930_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_97c3cc85b930_35.context = .yes ∧ e.party check_97c3cc85b930_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97c3cc85b930_35.action = .yes ∧ qualification check_97c3cc85b930_35 e = .yes :=
  review_iff check_97c3cc85b930_35 e
example : tests check_97c3cc85b930_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第五十一条（节选）　设区的市、自治州的人民代表大会及其常务委员会根据本行政区域的具体情况和实际需要，在不同宪法、法律、行政法规和本省的地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，
首项明确行为的选择办理
-/
def check_97c3cc85b930_51 : Rule :=
  ⟨"设区的市、自治州的人民代表大会及其常务委员会根据本行政区域的具体情况和实际需要，在不同宪法、法律、行政法规和本省的地方性法规相抵触的前提下，", "本分句依上下文确定的适用主体", "", "对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规", .choice⟩
theorem rule_97c3cc85b930_51 (e : Evidence) :
    review check_97c3cc85b930_51 e = outcome check_97c3cc85b930_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_97c3cc85b930_51.context = .yes ∧ e.party check_97c3cc85b930_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97c3cc85b930_51.action = .yes ∧ qualification check_97c3cc85b930_51 e = .yes :=
  review_iff check_97c3cc85b930_51 e
example : tests check_97c3cc85b930_51 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第十九条（节选）　省人大常委会审议有关重大经济事项监督议案时，提出议案的组织或者人员应当到会作说明，
首项明确行为的履行义务
-/
def check_45e8c844b237_19 : Rule :=
  ⟨"省人大常委会审议有关重大经济事项监督议案时", "提出议案的组织或者人员", "", "到会作说明", .duty⟩
theorem rule_45e8c844b237_19 (e : Evidence) :
    review check_45e8c844b237_19 e = outcome check_45e8c844b237_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_45e8c844b237_19.context = .yes ∧ e.party check_45e8c844b237_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45e8c844b237_19.action = .yes ∧ qualification check_45e8c844b237_19 e = .yes :=
  review_iff check_45e8c844b237_19 e
example : tests check_45e8c844b237_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ed7cb7e51
原文节选
第八条（节选）　省人大及其常委会各委员会、办公厅、研究室，应当加强与省人大代表的联系，
首项明确行为的履行义务
-/
def check_801d57c97d13_8 : Rule :=
  ⟨"省人大及其常委会各委员会、办公厅、研究室，", "本分句依上下文确定的适用主体", "", "加强与省人大代表的联系", .duty⟩
theorem rule_801d57c97d13_8 (e : Evidence) :
    review check_801d57c97d13_8 e = outcome check_801d57c97d13_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_801d57c97d13_8.context = .yes ∧ e.party check_801d57c97d13_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_801d57c97d13_8.action = .yes ∧ qualification check_801d57c97d13_8 e = .yes :=
  review_iff check_801d57c97d13_8 e
example : tests check_801d57c97d13_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第三十三条（节选）　本区域、本行业内的企业可以在区域性、行业性工资专项集体合同的框架下与本企业职工方开展工资集体协商，
首项明确行为的选择办理
-/
def check_0cffaca70271_33 : Rule :=
  ⟨"本条适用范围与共同条件", "本区域、本行业内的企业", "", "在区域性、行业性工资专项集体合同的框架下与本企业职工方开展工资集体协商", .choice⟩
theorem rule_0cffaca70271_33 (e : Evidence) :
    review check_0cffaca70271_33 e = outcome check_0cffaca70271_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_0cffaca70271_33.context = .yes ∧ e.party check_0cffaca70271_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0cffaca70271_33.action = .yes ∧ qualification check_0cffaca70271_33 e = .yes :=
  review_iff check_0cffaca70271_33 e
example : tests check_0cffaca70271_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第十七条（节选）　各级人民政府应当维护和保障市场主体正常的生产经营活动，
首项明确行为的履行义务
-/
def check_dbcf27b4b922_17 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "维护和保障市场主体正常的生产经营活动", .duty⟩
theorem rule_dbcf27b4b922_17 (e : Evidence) :
    review check_dbcf27b4b922_17 e = outcome check_dbcf27b4b922_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbcf27b4b922_17.context = .yes ∧ e.party check_dbcf27b4b922_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbcf27b4b922_17.action = .yes ∧ qualification check_dbcf27b4b922_17 e = .yes :=
  review_iff check_dbcf27b4b922_17 e
example : tests check_dbcf27b4b922_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第三十三条（节选）　各级人民政府应当坚持预防为主的方针，
首项明确行为的履行义务
-/
def check_60583ffdd8c4_33 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "", "坚持预防为主的方针", .duty⟩
theorem rule_60583ffdd8c4_33 (e : Evidence) :
    review check_60583ffdd8c4_33 e = outcome check_60583ffdd8c4_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_60583ffdd8c4_33.context = .yes ∧ e.party check_60583ffdd8c4_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60583ffdd8c4_33.action = .yes ∧ qualification check_60583ffdd8c4_33 e = .yes :=
  review_iff check_60583ffdd8c4_33 e
example : tests check_60583ffdd8c4_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第二十七条（节选）　医疗机构发布医疗广告，应当向其所在地的州（市）卫生行政部门申请办理《医疗广告审查证明》，
首项明确行为的履行义务
-/
def check_eb51bd8a8dac_27 : Rule :=
  ⟨"医疗机构发布医疗广告，", "本分句依上下文确定的适用主体", "", "向其所在地的州（市）卫生行政部门申请办理《医疗广告审查证明》", .duty⟩
theorem rule_eb51bd8a8dac_27 (e : Evidence) :
    review check_eb51bd8a8dac_27 e = outcome check_eb51bd8a8dac_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb51bd8a8dac_27.context = .yes ∧ e.party check_eb51bd8a8dac_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb51bd8a8dac_27.action = .yes ∧ qualification check_eb51bd8a8dac_27 e = .yes :=
  review_iff check_eb51bd8a8dac_27 e
example : tests check_eb51bd8a8dac_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第三十一条（节选）　州（市）、县（市、区）人民政府应当单独或者依托救助管理机构设立临时庇护场所，
首项明确行为的履行义务
-/
def check_169c35ea7c19_31 : Rule :=
  ⟨"本条适用范围与共同条件", "州（市）、县（市、区）人民政府", "", "单独或者依托救助管理机构设立临时庇护场所", .duty⟩
theorem rule_169c35ea7c19_31 (e : Evidence) :
    review check_169c35ea7c19_31 e = outcome check_169c35ea7c19_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_169c35ea7c19_31.context = .yes ∧ e.party check_169c35ea7c19_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_169c35ea7c19_31.action = .yes ∧ qualification check_169c35ea7c19_31 e = .yes :=
  review_iff check_169c35ea7c19_31 e
example : tests check_169c35ea7c19_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第三十七条（节选）　任何单位或者个人都有权对城乡规划的制定和实施提出意见和建议，
首项明确行为的行使权利
-/
def check_bba0e05a6b9b_37 : Rule :=
  ⟨"任何单位或者个人都", "本分句依上下文确定的适用主体", "", "对城乡规划的制定和实施提出意见和建议", .right⟩
theorem rule_bba0e05a6b9b_37 (e : Evidence) :
    review check_bba0e05a6b9b_37 e = outcome check_bba0e05a6b9b_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_bba0e05a6b9b_37.context = .yes ∧ e.party check_bba0e05a6b9b_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bba0e05a6b9b_37.action = .yes ∧ qualification check_bba0e05a6b9b_37 e = .yes :=
  review_iff check_bba0e05a6b9b_37 e
example : tests check_bba0e05a6b9b_37 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第十八条（节选）　文化和旅游、公安、市场监管、新闻出版等部门应当按照各自职责加强对出版物经营场所、互联网上网服务营业场所、营业性娱乐场所、点播影院等的检查，
首项明确行为的履行义务
-/
def check_97b28c9ae061_18 : Rule :=
  ⟨"本条适用范围与共同条件", "文化和旅游、公安、市场监管、新闻出版等部门", "", "按照各自职责加强对出版物经营场所、互联网上网服务营业场所、营业性娱乐场所、点播影院等的检查", .duty⟩
theorem rule_97b28c9ae061_18 (e : Evidence) :
    review check_97b28c9ae061_18 e = outcome check_97b28c9ae061_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_97b28c9ae061_18.context = .yes ∧ e.party check_97b28c9ae061_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97b28c9ae061_18.action = .yes ∧ qualification check_97b28c9ae061_18 e = .yes :=
  review_iff check_97b28c9ae061_18 e
example : tests check_97b28c9ae061_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第二十三条（节选）　生产经营单位委托其他有专业资质的单位进行危险作业的，应当在作业前与受托方签订安全生产管理协议，
首项明确行为的履行义务
-/
def check_2f23ad7f1a9c_23 : Rule :=
  ⟨"生产经营单位委托其他有专业资质的单位进行危险作业的，", "本分句依上下文确定的适用主体", "", "在作业前与受托方签订安全生产管理协议", .duty⟩
theorem rule_2f23ad7f1a9c_23 (e : Evidence) :
    review check_2f23ad7f1a9c_23 e = outcome check_2f23ad7f1a9c_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f23ad7f1a9c_23.context = .yes ∧ e.party check_2f23ad7f1a9c_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f23ad7f1a9c_23.action = .yes ∧ qualification check_2f23ad7f1a9c_23 e = .yes :=
  review_iff check_2f23ad7f1a9c_23 e
example : tests check_2f23ad7f1a9c_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第二十七条（节选）　旅游景区（点）所有者、管理者、经营者应当确保旅游设施、项目符合国家有关规定和标准，
首项明确行为的履行义务
-/
def check_2f23ad7f1a9c_27 : Rule :=
  ⟨"本条适用范围与共同条件", "旅游景区（点）所有者、管理者、经营者", "", "确保旅游设施、项目符合国家有关规定和标准", .duty⟩
theorem rule_2f23ad7f1a9c_27 (e : Evidence) :
    review check_2f23ad7f1a9c_27 e = outcome check_2f23ad7f1a9c_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f23ad7f1a9c_27.context = .yes ∧ e.party check_2f23ad7f1a9c_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f23ad7f1a9c_27.action = .yes ∧ qualification check_2f23ad7f1a9c_27 e = .yes :=
  review_iff check_2f23ad7f1a9c_27 e
example : tests check_2f23ad7f1a9c_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第二十七条（节选）　县级人民政府征兵办公室应当严格执行审批定兵程序，
首项明确行为的履行义务
-/
def check_4cf538d97d2c_27 : Rule :=
  ⟨"县级人民政府征兵办公室", "本分句依上下文确定的适用主体", "严格", "执行审批定兵程序", .duty⟩
theorem rule_4cf538d97d2c_27 (e : Evidence) :
    review check_4cf538d97d2c_27 e = outcome check_4cf538d97d2c_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_4cf538d97d2c_27.context = .yes ∧ e.party check_4cf538d97d2c_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4cf538d97d2c_27.action = .yes ∧ qualification check_4cf538d97d2c_27 e = .yes :=
  review_iff check_4cf538d97d2c_27 e
example : tests check_4cf538d97d2c_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第二十六条（节选）　县级以上人民政府有关部门在干旱期间应当加强公共饮用水源的水质监测和管理，
首项明确行为的履行义务
-/
def check_a6530fa5b52f_26 : Rule :=
  ⟨"县级以上人民政府有关部门在干旱期间", "本分句依上下文确定的适用主体", "", "加强公共饮用水源的水质监测和管理", .duty⟩
theorem rule_a6530fa5b52f_26 (e : Evidence) :
    review check_a6530fa5b52f_26 e = outcome check_a6530fa5b52f_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6530fa5b52f_26.context = .yes ∧ e.party check_a6530fa5b52f_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6530fa5b52f_26.action = .yes ∧ qualification check_a6530fa5b52f_26 e = .yes :=
  review_iff check_a6530fa5b52f_26 e
example : tests check_a6530fa5b52f_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第二十二条（节选）　森林防火期内，县级以上人民政府可以决定在森林防火区设立临时性的森林防火检查站，
首项明确行为的选择办理
-/
def check_329dec0875f5_22 : Rule :=
  ⟨"森林防火期内", "县级以上人民政府", "", "决定在森林防火区设立临时性的森林防火检查站", .choice⟩
theorem rule_329dec0875f5_22 (e : Evidence) :
    review check_329dec0875f5_22 e = outcome check_329dec0875f5_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_329dec0875f5_22.context = .yes ∧ e.party check_329dec0875f5_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_329dec0875f5_22.action = .yes ∧ qualification check_329dec0875f5_22 e = .yes :=
  review_iff check_329dec0875f5_22 e
example : tests check_329dec0875f5_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第二十五条（节选）　在森林防火区架设输电线路、电信线路和铺设石油天然气输送管道等，产权单位应当采取防火措施，
首项明确行为的履行义务
-/
def check_329dec0875f5_25 : Rule :=
  ⟨"在森林防火区架设输电线路、电信线路和铺设石油天然气输送管道等", "产权单位", "", "采取防火措施", .duty⟩
theorem rule_329dec0875f5_25 (e : Evidence) :
    review check_329dec0875f5_25 e = outcome check_329dec0875f5_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_329dec0875f5_25.context = .yes ∧ e.party check_329dec0875f5_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_329dec0875f5_25.action = .yes ∧ qualification check_329dec0875f5_25 e = .yes :=
  review_iff check_329dec0875f5_25 e
example : tests check_329dec0875f5_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第十四条（节选）　县级以上人民政府渔业行政主管部门应当组织有关单位选育、培育、引进、推广水产优良品种，
首项明确行为的履行义务
-/
def check_2d2efe5c1d31_14 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府渔业行政主管部门", "", "组织有关单位选育、培育、引进、推广水产优良品种", .duty⟩
theorem rule_2d2efe5c1d31_14 (e : Evidence) :
    review check_2d2efe5c1d31_14 e = outcome check_2d2efe5c1d31_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d2efe5c1d31_14.context = .yes ∧ e.party check_2d2efe5c1d31_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d2efe5c1d31_14.action = .yes ∧ qualification check_2d2efe5c1d31_14 e = .yes :=
  review_iff check_2d2efe5c1d31_14 e
example : tests check_2d2efe5c1d31_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第二十条（节选）　水产养殖者应当保护水域生态环境，
首项明确行为的履行义务
-/
def check_2d2efe5c1d31_20 : Rule :=
  ⟨"水产养殖者", "本分句依上下文确定的适用主体", "", "保护水域生态环境", .duty⟩
theorem rule_2d2efe5c1d31_20 (e : Evidence) :
    review check_2d2efe5c1d31_20 e = outcome check_2d2efe5c1d31_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d2efe5c1d31_20.context = .yes ∧ e.party check_2d2efe5c1d31_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d2efe5c1d31_20.action = .yes ∧ qualification check_2d2efe5c1d31_20 e = .yes :=
  review_iff check_2d2efe5c1d31_20 e
example : tests check_2d2efe5c1d31_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第三十六条（节选）　燃气用户应当遵守安全用气规则，
首项明确行为的履行义务
-/
def check_945afbc0a546_36 : Rule :=
  ⟨"燃气用户", "本分句依上下文确定的适用主体", "", "遵守安全用气规则", .duty⟩
theorem rule_945afbc0a546_36 (e : Evidence) :
    review check_945afbc0a546_36 e = outcome check_945afbc0a546_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_945afbc0a546_36.context = .yes ∧ e.party check_945afbc0a546_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_945afbc0a546_36.action = .yes ∧ qualification check_945afbc0a546_36 e = .yes :=
  review_iff check_945afbc0a546_36 e
example : tests check_945afbc0a546_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第四十四条（节选）　电力设施突发事件处置过程中，征用集体或者个人所有的交通工具、房屋、设施、设备的，使用后应当予以返还并支付征用费，
首项明确行为的履行义务
-/
def check_b5cedd6ce132_44 : Rule :=
  ⟨"电力设施突发事件处置过程中，征用集体或者个人所有的交通工具、房屋、设施、设备的，使用后", "本分句依上下文确定的适用主体", "", "予以返还并支付征用费", .duty⟩
theorem rule_b5cedd6ce132_44 (e : Evidence) :
    review check_b5cedd6ce132_44 e = outcome check_b5cedd6ce132_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5cedd6ce132_44.context = .yes ∧ e.party check_b5cedd6ce132_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5cedd6ce132_44.action = .yes ∧ qualification check_b5cedd6ce132_44 e = .yes :=
  review_iff check_b5cedd6ce132_44 e
example : tests check_b5cedd6ce132_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第二条（节选）　社会治安综合治理应当坚持专门机关工作与群众路线相结合，
首项明确行为的履行义务
-/
def check_7782c8f83ee5_2 : Rule :=
  ⟨"本条适用范围与共同条件", "社会治安综合治理", "", "坚持专门机关工作与群众路线相结合", .duty⟩
theorem rule_7782c8f83ee5_2 (e : Evidence) :
    review check_7782c8f83ee5_2 e = outcome check_7782c8f83ee5_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_7782c8f83ee5_2.context = .yes ∧ e.party check_7782c8f83ee5_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7782c8f83ee5_2.action = .yes ∧ qualification check_7782c8f83ee5_2 e = .yes :=
  review_iff check_7782c8f83ee5_2 e
example : tests check_7782c8f83ee5_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第十三条（节选）　学校应当将青少年禁毒教育纳入教学计划，
首项明确行为的履行义务
-/
def check_0b7bf317dc4a_13 : Rule :=
  ⟨"本条适用范围与共同条件", "学校", "", "将青少年禁毒教育纳入教学计划", .duty⟩
theorem rule_0b7bf317dc4a_13 (e : Evidence) :
    review check_0b7bf317dc4a_13 e = outcome check_0b7bf317dc4a_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b7bf317dc4a_13.context = .yes ∧ e.party check_0b7bf317dc4a_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b7bf317dc4a_13.action = .yes ∧ qualification check_0b7bf317dc4a_13 e = .yes :=
  review_iff check_0b7bf317dc4a_13 e
example : tests check_0b7bf317dc4a_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第十九条（节选）　乡镇人民政府、街道办事处应当组织公安派出所、村（居）民委员会及有关人员加强巡查，
首项明确行为的履行义务
-/
def check_0b7bf317dc4a_19 : Rule :=
  ⟨"本条适用范围与共同条件", "乡镇人民政府、街道办事处", "", "组织公安派出所、村（居）民委员会及有关人员加强巡查", .duty⟩
theorem rule_0b7bf317dc4a_19 (e : Evidence) :
    review check_0b7bf317dc4a_19 e = outcome check_0b7bf317dc4a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b7bf317dc4a_19.context = .yes ∧ e.party check_0b7bf317dc4a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b7bf317dc4a_19.action = .yes ∧ qualification check_0b7bf317dc4a_19 e = .yes :=
  review_iff check_0b7bf317dc4a_19 e
example : tests check_0b7bf317dc4a_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第二十八条（节选）　反洗钱行政主管部门和金融机构应当加强对大额交易和可疑交易的监测，
首项明确行为的履行义务
-/
def check_0b7bf317dc4a_28 : Rule :=
  ⟨"本条适用范围与共同条件", "反洗钱行政主管部门和金融机构", "", "加强对大额交易和可疑交易的监测", .duty⟩
theorem rule_0b7bf317dc4a_28 (e : Evidence) :
    review check_0b7bf317dc4a_28 e = outcome check_0b7bf317dc4a_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b7bf317dc4a_28.context = .yes ∧ e.party check_0b7bf317dc4a_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b7bf317dc4a_28.action = .yes ∧ qualification check_0b7bf317dc4a_28 e = .yes :=
  review_iff check_0b7bf317dc4a_28 e
example : tests check_0b7bf317dc4a_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第四十五条（节选）　对被解除强制隔离戒毒的人员，公安机关应当根据其强制隔离戒毒诊断评估结果，
首项明确行为的履行义务
-/
def check_0b7bf317dc4a_45 : Rule :=
  ⟨"对被解除强制隔离戒毒的人员", "公安机关", "", "根据其强制隔离戒毒诊断评估结果", .duty⟩
theorem rule_0b7bf317dc4a_45 (e : Evidence) :
    review check_0b7bf317dc4a_45 e = outcome check_0b7bf317dc4a_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b7bf317dc4a_45.context = .yes ∧ e.party check_0b7bf317dc4a_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b7bf317dc4a_45.action = .yes ∧ qualification check_0b7bf317dc4a_45 e = .yes :=
  review_iff check_0b7bf317dc4a_45 e
example : tests check_0b7bf317dc4a_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第十八条（节选）　公安、司法行政、卫生健康等部门、单位应当对监管场所被监管人员和监管场所外的戒毒人员进行艾滋病检测，
首项明确行为的履行义务
-/
def check_e18947a3f914_18 : Rule :=
  ⟨"本条适用范围与共同条件", "公安、司法行政、卫生健康等部门、单位", "", "对监管场所被监管人员和监管场所外的戒毒人员进行艾滋病检测", .duty⟩
theorem rule_e18947a3f914_18 (e : Evidence) :
    review check_e18947a3f914_18 e = outcome check_e18947a3f914_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_e18947a3f914_18.context = .yes ∧ e.party check_e18947a3f914_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e18947a3f914_18.action = .yes ∧ qualification check_e18947a3f914_18 e = .yes :=
  review_iff check_e18947a3f914_18 e
example : tests check_e18947a3f914_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第三十八条（节选）　科技、卫生健康、药品监管等部门、单位应当组织开展艾滋病防治研究工作，
首项明确行为的履行义务
-/
def check_e18947a3f914_38 : Rule :=
  ⟨"本条适用范围与共同条件", "科技、卫生健康、药品监管等部门、单位", "", "组织开展艾滋病防治研究工作", .duty⟩
theorem rule_e18947a3f914_38 (e : Evidence) :
    review check_e18947a3f914_38 e = outcome check_e18947a3f914_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_e18947a3f914_38.context = .yes ∧ e.party check_e18947a3f914_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e18947a3f914_38.action = .yes ∧ qualification check_e18947a3f914_38 e = .yes :=
  review_iff check_e18947a3f914_38 e
example : tests check_e18947a3f914_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第三十九条（节选）　医疗卫生机构应当设立并对外公布服务投诉电话，
首项明确行为的履行义务
-/
def check_e18947a3f914_39 : Rule :=
  ⟨"本条适用范围与共同条件", "医疗卫生机构", "", "设立并对外公布服务投诉电话", .duty⟩
theorem rule_e18947a3f914_39 (e : Evidence) :
    review check_e18947a3f914_39 e = outcome check_e18947a3f914_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_e18947a3f914_39.context = .yes ∧ e.party check_e18947a3f914_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e18947a3f914_39.action = .yes ∧ qualification check_e18947a3f914_39 e = .yes :=
  review_iff check_e18947a3f914_39 e
example : tests check_e18947a3f914_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第四十三条（节选）　边境人民政府应当加强对入境外籍人员的管理，
首项明确行为的履行义务
-/
def check_e18947a3f914_43 : Rule :=
  ⟨"本条适用范围与共同条件", "边境人民政府", "", "加强对入境外籍人员的管理", .duty⟩
theorem rule_e18947a3f914_43 (e : Evidence) :
    review check_e18947a3f914_43 e = outcome check_e18947a3f914_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_e18947a3f914_43.context = .yes ∧ e.party check_e18947a3f914_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e18947a3f914_43.action = .yes ∧ qualification check_e18947a3f914_43 e = .yes :=
  review_iff check_e18947a3f914_43 e
example : tests check_e18947a3f914_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第四十六条（节选）　公安、药品监督管理、卫生健康、海关等部门应当按照各自职责加强监督检查，
首项明确行为的履行义务
-/
def check_517a249f2352_46 : Rule :=
  ⟨"本条适用范围与共同条件", "公安、药品监督管理、卫生健康、海关等部门", "", "按照各自职责加强监督检查", .duty⟩
theorem rule_517a249f2352_46 (e : Evidence) :
    review check_517a249f2352_46 e = outcome check_517a249f2352_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_517a249f2352_46.context = .yes ∧ e.party check_517a249f2352_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_517a249f2352_46.action = .yes ∧ qualification check_517a249f2352_46 e = .yes :=
  review_iff check_517a249f2352_46 e
example : tests check_517a249f2352_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第十五条（节选）　边境人民政府口岸管理部门在口岸、边境通道所在地，可以划定一定范围的限定区域，
首项明确行为的选择办理
-/
def check_7c834a18e29e_15 : Rule :=
  ⟨"边境人民政府口岸管理部门在口岸、边境通道所在地，", "本分句依上下文确定的适用主体", "", "划定一定范围的限定区域", .choice⟩
theorem rule_7c834a18e29e_15 (e : Evidence) :
    review check_7c834a18e29e_15 e = outcome check_7c834a18e29e_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c834a18e29e_15.context = .yes ∧ e.party check_7c834a18e29e_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c834a18e29e_15.action = .yes ∧ qualification check_7c834a18e29e_15 e = .yes :=
  review_iff check_7c834a18e29e_15 e
example : tests check_7c834a18e29e_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第十八条（节选）　边境县级人民政府应当设立边境突发事件专项应急指挥机构，
首项明确行为的履行义务
-/
def check_7c834a18e29e_18 : Rule :=
  ⟨"本条适用范围与共同条件", "边境县级人民政府", "", "设立边境突发事件专项应急指挥机构", .duty⟩
theorem rule_7c834a18e29e_18 (e : Evidence) :
    review check_7c834a18e29e_18 e = outcome check_7c834a18e29e_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c834a18e29e_18.context = .yes ∧ e.party check_7c834a18e29e_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c834a18e29e_18.action = .yes ∧ qualification check_7c834a18e29e_18 e = .yes :=
  review_iff check_7c834a18e29e_18 e
example : tests check_7c834a18e29e_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第三十一条（节选）　经批准占用道路从事非交通活动或者施工作业的，应当在批准的路段和时间内进行，
首项明确行为的履行义务
-/
def check_3448b42a8954_31 : Rule :=
  ⟨"经批准占用道路从事非交通活动或者施工作业的，", "本分句依上下文确定的适用主体", "", "在批准的路段和时间内进行", .duty⟩
theorem rule_3448b42a8954_31 (e : Evidence) :
    review check_3448b42a8954_31 e = outcome check_3448b42a8954_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_3448b42a8954_31.context = .yes ∧ e.party check_3448b42a8954_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3448b42a8954_31.action = .yes ∧ qualification check_3448b42a8954_31 e = .yes :=
  review_iff check_3448b42a8954_31 e
example : tests check_3448b42a8954_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第三十五条（节选）　客运站经营者应当建立出站客运车辆检查制度，
首项明确行为的履行义务
-/
def check_6110da471c08_35 : Rule :=
  ⟨"本条适用范围与共同条件", "客运站经营者", "", "建立出站客运车辆检查制度", .duty⟩
theorem rule_6110da471c08_35 (e : Evidence) :
    review check_6110da471c08_35 e = outcome check_6110da471c08_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_6110da471c08_35.context = .yes ∧ e.party check_6110da471c08_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6110da471c08_35.action = .yes ∧ qualification check_6110da471c08_35 e = .yes :=
  review_iff check_6110da471c08_35 e
example : tests check_6110da471c08_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文节选
第十五条（节选）　在陆生野生动物致害严重区域，县级以上人民政府应当加强陆生野生动物危害防控，
首项明确行为的履行义务
-/
def check_70c04c95a4c5_15 : Rule :=
  ⟨"在陆生野生动物致害严重区域", "县级以上人民政府", "", "加强陆生野生动物危害防控", .duty⟩
theorem rule_70c04c95a4c5_15 (e : Evidence) :
    review check_70c04c95a4c5_15 e = outcome check_70c04c95a4c5_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_70c04c95a4c5_15.context = .yes ∧ e.party check_70c04c95a4c5_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_70c04c95a4c5_15.action = .yes ∧ qualification check_70c04c95a4c5_15 e = .yes :=
  review_iff check_70c04c95a4c5_15 e
example : tests check_70c04c95a4c5_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第二十一条（节选）　公安机关应当会同有关部门建立学校、社区和家庭禁毒教育衔接机制，
首项明确行为的履行义务
-/
def check_ad2cf94bfbcd_21 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关", "", "会同有关部门建立学校、社区和家庭禁毒教育衔接机制", .duty⟩
theorem rule_ad2cf94bfbcd_21 (e : Evidence) :
    review check_ad2cf94bfbcd_21 e = outcome check_ad2cf94bfbcd_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad2cf94bfbcd_21.context = .yes ∧ e.party check_ad2cf94bfbcd_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad2cf94bfbcd_21.action = .yes ∧ qualification check_ad2cf94bfbcd_21 e = .yes :=
  review_iff check_ad2cf94bfbcd_21 e
example : tests check_ad2cf94bfbcd_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
