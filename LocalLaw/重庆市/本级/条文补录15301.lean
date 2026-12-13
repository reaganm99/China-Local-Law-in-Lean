import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《重庆市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd25238152ea
原文节选
第七条（节选）　专业技术人员接受继续教育，应当服从所在单位的安排，完成学习任务，按照约定承担继续教育费用，达到约定服务时限要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a0da3fb73045_7 : Rule :=
  ⟨"专业技术人员接受继续教育，", "本分句依上下文确定的适用主体", "", "服从所在单位的安排，完成学习任务，按照约定承担继续教育费用，达到约定服务时限要求", .duty⟩
theorem rule_a0da3fb73045_7 (e : Evidence) :
    review check_a0da3fb73045_7 e = outcome check_a0da3fb73045_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_a0da3fb73045_7.context = .yes ∧ e.party check_a0da3fb73045_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a0da3fb73045_7.action = .yes ∧ qualification check_a0da3fb73045_7 e = .yes :=
  review_iff check_a0da3fb73045_7 e
example : tests check_a0da3fb73045_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第三条（节选）　发展中医药事业应当遵循中医药自身规律，传承精华、守正创新，保持和发挥中医药特色和优势，促进中医药理论和实践的发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d630eb2dfddc_3 : Rule :=
  ⟨"发展中医药事业", "本分句依上下文确定的适用主体", "", "遵循中医药自身规律，传承精华、守正创新，保持和发挥中医药特色和优势，促进中医药理论和实践的发展", .duty⟩
theorem rule_d630eb2dfddc_3 (e : Evidence) :
    review check_d630eb2dfddc_3 e = outcome check_d630eb2dfddc_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_d630eb2dfddc_3.context = .yes ∧ e.party check_d630eb2dfddc_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d630eb2dfddc_3.action = .yes ∧ qualification check_d630eb2dfddc_3 e = .yes :=
  review_iff check_d630eb2dfddc_3 e
example : tests check_d630eb2dfddc_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第十三条（节选）　市、区县（自治县）人民政府应当支持中医医院牵头组建分区域、分层次的医疗联合体，推行分级诊疗制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d630eb2dfddc_13 : Rule :=
  ⟨"市、区县（自治县）人民政府", "市、区县（自治县）人民政府", "", "支持中医医院牵头组建分区域、分层次的医疗联合体，推行分级诊疗制度", .duty⟩
theorem rule_d630eb2dfddc_13 (e : Evidence) :
    review check_d630eb2dfddc_13 e = outcome check_d630eb2dfddc_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d630eb2dfddc_13.context = .yes ∧ e.party check_d630eb2dfddc_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d630eb2dfddc_13.action = .yes ∧ qualification check_d630eb2dfddc_13 e = .yes :=
  review_iff check_d630eb2dfddc_13 e
example : tests check_d630eb2dfddc_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第十六条（节选）　发生突发公共卫生事件时，市中医药主管部门应当研究制定防治方案，选派中医药人员参与医学救援；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d630eb2dfddc_16 : Rule :=
  ⟨"发生突发公共卫生事件时", "市中医药主管部门", "", "研究制定防治方案，选派中医药人员参与医学救援", .duty⟩
theorem rule_d630eb2dfddc_16 (e : Evidence) :
    review check_d630eb2dfddc_16 e = outcome check_d630eb2dfddc_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_d630eb2dfddc_16.context = .yes ∧ e.party check_d630eb2dfddc_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d630eb2dfddc_16.action = .yes ∧ qualification check_d630eb2dfddc_16 e = .yes :=
  review_iff check_d630eb2dfddc_16 e
example : tests check_d630eb2dfddc_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第二十九条（节选）　经济信息、农业农村、商务、药品监督管理、中医药等主管部门应当根据职责加强中药质量监管，健全种植养殖、生产、流通、使用全流程可追溯监管体系，保障质量安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d630eb2dfddc_29 : Rule :=
  ⟨"经济信息、农业农村、商务、药品监督管理、中医药等主管部门", "经济信息、农业农村、商务、药品监督管理、中医药等主管部门", "", "根据职责加强中药质量监管，健全种植养殖、生产、流通、使用全流程可追溯监管体系，保障质量安全", .duty⟩
theorem rule_d630eb2dfddc_29 (e : Evidence) :
    review check_d630eb2dfddc_29 e = outcome check_d630eb2dfddc_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_d630eb2dfddc_29.context = .yes ∧ e.party check_d630eb2dfddc_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d630eb2dfddc_29.action = .yes ∧ qualification check_d630eb2dfddc_29 e = .yes :=
  review_iff check_d630eb2dfddc_29 e
example : tests check_d630eb2dfddc_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第三十条（节选）　药品生产企业、经营企业、医疗机构应当按照药品管理的相关法律规定，建立并落实进货查验、购销、仓储、保管等相关制度，确保中药产品全程可追溯。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d630eb2dfddc_30 : Rule :=
  ⟨"药品生产企业、经营企业、医疗机构", "药品生产企业、经营企业、医疗机构", "", "按照药品管理的相关法律规定，建立并落实进货查验、购销、仓储、保管等相关制度，确保中药产品全程可追溯", .duty⟩
theorem rule_d630eb2dfddc_30 (e : Evidence) :
    review check_d630eb2dfddc_30 e = outcome check_d630eb2dfddc_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_d630eb2dfddc_30.context = .yes ∧ e.party check_d630eb2dfddc_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d630eb2dfddc_30.action = .yes ∧ qualification check_d630eb2dfddc_30 e = .yes :=
  review_iff check_d630eb2dfddc_30 e
example : tests check_d630eb2dfddc_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de0f8c1612a29
原文节选
第四十一条（节选）　市教育行政、市中医药主管等部门应当按照中医药事业发展的需要，完善中医药教育体系，重点发展中医药高等教育和职业教育，支持中医药重点院校和重点学科建设。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d630eb2dfddc_41 : Rule :=
  ⟨"市教育行政、市中医药主管等部门", "市教育行政、市中医药主管等部门", "", "按照中医药事业发展的需要，完善中医药教育体系，重点发展中医药高等教育和职业教育，支持中医药重点院校和重点学科建设", .duty⟩
theorem rule_d630eb2dfddc_41 (e : Evidence) :
    review check_d630eb2dfddc_41 e = outcome check_d630eb2dfddc_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_d630eb2dfddc_41.context = .yes ∧ e.party check_d630eb2dfddc_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d630eb2dfddc_41.action = .yes ∧ qualification check_d630eb2dfddc_41 e = .yes :=
  review_iff check_d630eb2dfddc_41 e
example : tests check_d630eb2dfddc_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第三十四条（节选）　各级人民政府应当推动乡村产业生态化，加快现有乡村企业绿色改造升级，严格产业环境准入；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50f12768379e_34 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "推动乡村产业生态化，加快现有乡村企业绿色改造升级，严格产业环境准入", .duty⟩
theorem rule_50f12768379e_34 (e : Evidence) :
    review check_50f12768379e_34 e = outcome check_50f12768379e_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_50f12768379e_34.context = .yes ∧ e.party check_50f12768379e_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50f12768379e_34.action = .yes ∧ qualification check_50f12768379e_34 e = .yes :=
  review_iff check_50f12768379e_34 e
example : tests check_50f12768379e_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第四十八条（节选）　各级人民政府应当采取措施增强脱贫地区内生发展动力，推动脱贫地区特色产业提质增效，建立防止返贫大数据监测平台，开展农村低收入人口动态监测预警和帮扶，保持主要帮扶政策总体稳定，加强扶贫项目资产后续管理，实现巩固拓展脱贫攻坚成果同乡村振兴有效衔接，确保不发生规模性返贫。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50f12768379e_48 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "采取措施增强脱贫地区内生发展动力，推动脱贫地区特色产业提质增效，建立防止返贫大数据监测平台，开展农村低收入人口动态监测预警和帮扶，保持主要帮扶政策总体稳定，加强扶贫项目资产后续管理，实现巩固拓展脱贫攻坚成果同乡村振兴有效衔接，确保不发生规模性返贫", .duty⟩
theorem rule_50f12768379e_48 (e : Evidence) :
    review check_50f12768379e_48 e = outcome check_50f12768379e_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_50f12768379e_48.context = .yes ∧ e.party check_50f12768379e_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50f12768379e_48.action = .yes ∧ qualification check_50f12768379e_48 e = .yes :=
  review_iff check_50f12768379e_48 e
example : tests check_50f12768379e_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第五十一条（节选）　各级人民政府应当优先发展乡村教育和医疗卫生事业，根据乡村人口分布及公共资源使用效益等因素合理布局、高质量建设乡村义务教育学校和医疗卫生机构；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_50f12768379e_51 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "优先", "发展乡村教育和医疗卫生事业，根据乡村人口分布及公共资源使用效益等因素合理布局、高质量建设乡村义务教育学校和医疗卫生机构", .duty⟩
theorem rule_50f12768379e_51 (e : Evidence) :
    review check_50f12768379e_51 e = outcome check_50f12768379e_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_50f12768379e_51.context = .yes ∧ e.party check_50f12768379e_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_50f12768379e_51.action = .yes ∧ qualification check_50f12768379e_51 e = .yes :=
  review_iff check_50f12768379e_51 e
example : tests check_50f12768379e_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第二十六条（节选）　根据产品质量监督检查的需要，质量技术监督部门、工商行政管理部门可以组织对产品质量进行检验。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0dd2d8b7571c_26 : Rule :=
  ⟨"根据产品质量监督检查的需要", "质量技术监督部门、工商行政管理部门", "", "组织对产品质量进行检验", .choice⟩
theorem rule_0dd2d8b7571c_26 (e : Evidence) :
    review check_0dd2d8b7571c_26 e = outcome check_0dd2d8b7571c_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_0dd2d8b7571c_26.context = .yes ∧ e.party check_0dd2d8b7571c_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0dd2d8b7571c_26.action = .yes ∧ qualification check_0dd2d8b7571c_26 e = .yes :=
  review_iff check_0dd2d8b7571c_26 e
example : tests check_0dd2d8b7571c_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de10e7acd2b0a
原文节选
第七条（节选）　各级人民政府以及卫生健康主管部门的工作人员在推行计划生育工作中应当依法办事，文明执法，维护公民的合法权益。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_300e74380f35_7 : Rule :=
  ⟨"各级人民政府以及卫生健康主管部门的工作人员在推行计划生育工作中", "本分句依上下文确定的适用主体", "依法", "办事，文明执法，维护公民的合法权益", .duty⟩
theorem rule_300e74380f35_7 (e : Evidence) :
    review check_300e74380f35_7 e = outcome check_300e74380f35_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_300e74380f35_7.context = .yes ∧ e.party check_300e74380f35_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_300e74380f35_7.action = .yes ∧ qualification check_300e74380f35_7 e = .yes :=
  review_iff check_300e74380f35_7 e
example : tests check_300e74380f35_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《重庆市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701669a1f56f90670
原文节选
第十条（节选）　市人大常委会讨论决定重大事项，应当同审议代表议案、办理代表建议、组织开展代表活动结合，邀请相关人大代表参加座谈会、听证会、论证会，充分听取人大代表的意见和建议。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2fd623423ffc_10 : Rule :=
  ⟨"市人大常委会讨论决定重大事项，", "本分句依上下文确定的适用主体", "", "同审议代表议案、办理代表建议、组织开展代表活动结合，邀请相关人大代表参加座谈会、听证会、论证会，充分听取人大代表的意见和建议", .duty⟩
theorem rule_2fd623423ffc_10 (e : Evidence) :
    review check_2fd623423ffc_10 e = outcome check_2fd623423ffc_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_2fd623423ffc_10.context = .yes ∧ e.party check_2fd623423ffc_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2fd623423ffc_10.action = .yes ∧ qualification check_2fd623423ffc_10 e = .yes :=
  review_iff check_2fd623423ffc_10 e
example : tests check_2fd623423ffc_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第六十六条（节选）　各级监察委员会、人民法院、人民检察院、公安机关对市场主体的法定代表人、高级管理人员以及实际控制人釆取限制人身自由的措施的，应当严格把握适用条件和必要性，严格区分违纪与违法、经济纠纷与经济犯罪的界限；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f5a18c8da102_66 : Rule :=
  ⟨"各级监察委员会、人民法院、人民检察院、公安机关对市场主体的法定代表人、高级管理人员以及实际控制人釆取限制人身自由的措施的，", "本分句依上下文确定的适用主体", "", "严格把握适用条件和必要性，严格区分违纪与违法、经济纠纷与经济犯罪的界限", .duty⟩
theorem rule_f5a18c8da102_66 (e : Evidence) :
    review check_f5a18c8da102_66 e = outcome check_f5a18c8da102_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5a18c8da102_66.context = .yes ∧ e.party check_f5a18c8da102_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5a18c8da102_66.action = .yes ∧ qualification check_f5a18c8da102_66 e = .yes :=
  review_iff check_f5a18c8da102_66 e
example : tests check_f5a18c8da102_66 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019399a4f2d92736
原文节选
第十三条（节选）　市、区县（自治县）供销合作社取得的财政扶持资金，可以依法以股权形式投入社有企业和基层供销合作社。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b6d4c568f101_13 : Rule :=
  ⟨"市、区县（自治县）供销合作社取得的财政扶持资金，", "本分句依上下文确定的适用主体", "依法", "以股权形式投入社有企业和基层供销合作社", .choice⟩
theorem rule_b6d4c568f101_13 (e : Evidence) :
    review check_b6d4c568f101_13 e = outcome check_b6d4c568f101_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_b6d4c568f101_13.context = .yes ∧ e.party check_b6d4c568f101_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b6d4c568f101_13.action = .yes ∧ qualification check_b6d4c568f101_13 e = .yes :=
  review_iff check_b6d4c568f101_13 e
example : tests check_b6d4c568f101_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .notChosen, .pending] := by rfl

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第四十四条（节选）　学校、医院、商圈、交通客运换乘场站和其他客流集中的公共场所周边道路有条件的，公安机关可以设置临停快走区域，标明临时停放时间，及时提醒和清理临停快走区域超时停放的机动车。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6771ebc2688f_44 : Rule :=
  ⟨"学校、医院、商圈、交通客运换乘场站和其他客流集中的公共场所周边道路有条件的", "公安机关", "", "设置临停快走区域，标明临时停放时间，及时提醒和清理临停快走区域超时停放的机动车", .choice⟩
theorem rule_6771ebc2688f_44 (e : Evidence) :
    review check_6771ebc2688f_44 e = outcome check_6771ebc2688f_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_6771ebc2688f_44.context = .yes ∧ e.party check_6771ebc2688f_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6771ebc2688f_44.action = .yes ∧ qualification check_6771ebc2688f_44 e = .yes :=
  review_iff check_6771ebc2688f_44 e
example : tests check_6771ebc2688f_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第六条（节选）　公共汽车客运经营企业（以下简称经营企业）应当依法经营、公平竞争、安全运营、规范服务，提升服务质量，自觉接受相关部门和社会公众的监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e8bbcef12b25_6 : Rule :=
  ⟨"公共汽车客运经营企业（以下简称经营企业）", "本分句依上下文确定的适用主体", "依法", "经营、公平竞争、安全运营、规范服务，提升服务质量，自觉接受相关部门和社会公众的监督", .duty⟩
theorem rule_e8bbcef12b25_6 (e : Evidence) :
    review check_e8bbcef12b25_6 e = outcome check_e8bbcef12b25_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8bbcef12b25_6.context = .yes ∧ e.party check_e8bbcef12b25_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8bbcef12b25_6.action = .yes ∧ qualification check_e8bbcef12b25_6 e = .yes :=
  review_iff check_e8bbcef12b25_6 e
example : tests check_e8bbcef12b25_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第十八条（节选）　公安机关交通管理部门应当会同交通主管部门通过划设高峰时段公共汽车限时专用车道、设置公共汽车优先通行信号系统和标识牌等方式，保证公共汽车优先通行，提高运行效率。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e8bbcef12b25_18 : Rule :=
  ⟨"公安机关交通管理部门", "公安机关交通管理部门", "", "会同交通主管部门通过划设高峰时段公共汽车限时专用车道、设置公共汽车优先通行信号系统和标识牌等方式，保证公共汽车优先通行，提高运行效率", .duty⟩
theorem rule_e8bbcef12b25_18 (e : Evidence) :
    review check_e8bbcef12b25_18 e = outcome check_e8bbcef12b25_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8bbcef12b25_18.context = .yes ∧ e.party check_e8bbcef12b25_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8bbcef12b25_18.action = .yes ∧ qualification check_e8bbcef12b25_18 e = .yes :=
  review_iff check_e8bbcef12b25_18 e
example : tests check_e8bbcef12b25_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第四十二条（节选）　培训和考核情况应当建档备查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e8bbcef12b25_42 : Rule :=
  ⟨"培训和考核情况", "本分句依上下文确定的适用主体", "", "建档备查", .duty⟩
theorem rule_e8bbcef12b25_42 (e : Evidence) :
    review check_e8bbcef12b25_42 e = outcome check_e8bbcef12b25_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_e8bbcef12b25_42.context = .yes ∧ e.party check_e8bbcef12b25_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e8bbcef12b25_42.action = .yes ∧ qualification check_e8bbcef12b25_42 e = .yes :=
  review_iff check_e8bbcef12b25_42 e
example : tests check_e8bbcef12b25_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第四十九条（节选）　公路管理机构可以根据公路突发事件等因素，会同公安机关交通管理部门对公路通行采取完全封闭、部分封闭、改道、绕行等措施，并及时向社会公告；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bd6e978d743a_49 : Rule :=
  ⟨"公路管理机构", "公路管理机构", "", "根据公路突发事件等因素，会同公安机关交通管理部门对公路通行采取完全封闭、部分封闭、改道、绕行等措施，并及时向社会公告", .choice⟩
theorem rule_bd6e978d743a_49 (e : Evidence) :
    review check_bd6e978d743a_49 e = outcome check_bd6e978d743a_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_bd6e978d743a_49.context = .yes ∧ e.party check_bd6e978d743a_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bd6e978d743a_49.action = .yes ∧ qualification check_bd6e978d743a_49 e = .yes :=
  review_iff check_bd6e978d743a_49 e
example : tests check_bd6e978d743a_49 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第五条（节选）　市、区县（自治县）人民政府应当加强对养犬管理工作的领导，建立养犬管理联席会议工作机制，协调解决养犬管理工作中的重大问题，将养犬管理工作经费纳入同级财政予以保障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94ba3c592b64_5 : Rule :=
  ⟨"市、区县（自治县）人民政府", "市、区县（自治县）人民政府", "", "加强对养犬管理工作的领导，建立养犬管理联席会议工作机制，协调解决养犬管理工作中的重大问题，将养犬管理工作经费纳入同级财政予以保障", .duty⟩
theorem rule_94ba3c592b64_5 (e : Evidence) :
    review check_94ba3c592b64_5 e = outcome check_94ba3c592b64_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_94ba3c592b64_5.context = .yes ∧ e.party check_94ba3c592b64_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94ba3c592b64_5.action = .yes ∧ qualification check_94ba3c592b64_5 e = .yes :=
  review_iff check_94ba3c592b64_5 e
example : tests check_94ba3c592b64_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第六条（节选）　民政、财政、规划自然资源、生态环境、住房城乡建设、市场监管等部门应当按照各自职责，开展养犬管理相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94ba3c592b64_6 : Rule :=
  ⟨"民政、财政、规划自然资源、生态环境、住房城乡建设、市场监管等部门", "民政、财政、规划自然资源、生态环境、住房城乡建设、市场监管等部门", "", "按照各自职责，开展养犬管理相关工作", .duty⟩
theorem rule_94ba3c592b64_6 (e : Evidence) :
    review check_94ba3c592b64_6 e = outcome check_94ba3c592b64_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_94ba3c592b64_6.context = .yes ∧ e.party check_94ba3c592b64_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94ba3c592b64_6.action = .yes ∧ qualification check_94ba3c592b64_6 e = .yes :=
  review_iff check_94ba3c592b64_6 e
example : tests check_94ba3c592b64_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第二十七条（节选）　农业农村部门应当公布动物无害化处理场所。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94ba3c592b64_27 : Rule :=
  ⟨"农业农村部门", "农业农村部门", "", "公布动物无害化处理场所", .duty⟩
theorem rule_94ba3c592b64_27 (e : Evidence) :
    review check_94ba3c592b64_27 e = outcome check_94ba3c592b64_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_94ba3c592b64_27.context = .yes ∧ e.party check_94ba3c592b64_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94ba3c592b64_27.action = .yes ∧ qualification check_94ba3c592b64_27 e = .yes :=
  review_iff check_94ba3c592b64_27 e
example : tests check_94ba3c592b64_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第二十九条（节选）　从事犬只经营活动应当依法办理市场主体登记手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_94ba3c592b64_29 : Rule :=
  ⟨"从事犬只经营活动", "从事犬只经营活动", "依法", "办理市场主体登记手续", .duty⟩
theorem rule_94ba3c592b64_29 (e : Evidence) :
    review check_94ba3c592b64_29 e = outcome check_94ba3c592b64_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_94ba3c592b64_29.context = .yes ∧ e.party check_94ba3c592b64_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94ba3c592b64_29.action = .yes ∧ qualification check_94ba3c592b64_29 e = .yes :=
  review_iff check_94ba3c592b64_29 e
example : tests check_94ba3c592b64_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《重庆市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6
原文节选
第二十五条（节选）　区县（自治县）交通运输主管部门应当加强对农村公路养护质量的监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ad3359e67892_25 : Rule :=
  ⟨"区县（自治县）交通运输主管部门", "区县（自治县）交通运输主管部门", "", "加强对农村公路养护质量的监督管理", .duty⟩
theorem rule_ad3359e67892_25 (e : Evidence) :
    review check_ad3359e67892_25 e = outcome check_ad3359e67892_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad3359e67892_25.context = .yes ∧ e.party check_ad3359e67892_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad3359e67892_25.action = .yes ∧ qualification check_ad3359e67892_25 e = .yes :=
  review_iff check_ad3359e67892_25 e
example : tests check_ad3359e67892_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市农村初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9
原文节选
第八条（节选）　各级人民政府应当按照财政支出增长的比例，增加对农村医疗卫生事业的投入。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d6e6436cdffa_8 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "按照财政支出增长的比例，增加对农村医疗卫生事业的投入", .duty⟩
theorem rule_d6e6436cdffa_8 (e : Evidence) :
    review check_d6e6436cdffa_8 e = outcome check_d6e6436cdffa_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6e6436cdffa_8.context = .yes ∧ e.party check_d6e6436cdffa_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6e6436cdffa_8.action = .yes ∧ qualification check_d6e6436cdffa_8 e = .yes :=
  review_iff check_d6e6436cdffa_8 e
example : tests check_d6e6436cdffa_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市农村初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9
原文节选
第十二条（节选）　农村医疗卫生机构应当在农村开展婚前保健和孕产期知识宣传教育，推行科学接生，普及住院分娩；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d6e6436cdffa_12 : Rule :=
  ⟨"农村医疗卫生机构", "农村医疗卫生机构", "", "在农村开展婚前保健和孕产期知识宣传教育，推行科学接生，普及住院分娩", .duty⟩
theorem rule_d6e6436cdffa_12 (e : Evidence) :
    review check_d6e6436cdffa_12 e = outcome check_d6e6436cdffa_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6e6436cdffa_12.context = .yes ∧ e.party check_d6e6436cdffa_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6e6436cdffa_12.action = .yes ∧ qualification check_d6e6436cdffa_12 e = .yes :=
  review_iff check_d6e6436cdffa_12 e
example : tests check_d6e6436cdffa_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市农村初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9
原文节选
第十八条（节选）　农村医疗卫生技术人员应当具备相应的任职资格，遵守职业道德，努力提高自身的管理水平和技术水平，做好本职工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d6e6436cdffa_18 : Rule :=
  ⟨"农村医疗卫生技术人员", "农村医疗卫生技术人员", "", "具备相应的任职资格，遵守职业道德，努力提高自身的管理水平和技术水平，做好本职工作", .duty⟩
theorem rule_d6e6436cdffa_18 (e : Evidence) :
    review check_d6e6436cdffa_18 e = outcome check_d6e6436cdffa_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_d6e6436cdffa_18.context = .yes ∧ e.party check_d6e6436cdffa_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d6e6436cdffa_18.action = .yes ∧ qualification check_d6e6436cdffa_18 e = .yes :=
  review_iff check_d6e6436cdffa_18 e
example : tests check_d6e6436cdffa_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4ac2e73e0669
原文节选
第十五条（节选）　农业农村、公安、文化旅游、卫生健康、市场监管、林业、海关等部门和单位应当按照各自职责，做好对动物展示、演出和比赛以及互动体验服务的相关监管工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_366746c519ba_15 : Rule :=
  ⟨"农业农村、公安、文化旅游、卫生健康、市场监管、林业、海关等部门和单位", "农业农村、公安、文化旅游、卫生健康、市场监管、林业、海关等部门和单位", "", "按照各自职责，做好对动物展示、演出和比赛以及互动体验服务的相关监管工作", .duty⟩
theorem rule_366746c519ba_15 (e : Evidence) :
    review check_366746c519ba_15 e = outcome check_366746c519ba_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_366746c519ba_15.context = .yes ∧ e.party check_366746c519ba_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_366746c519ba_15.action = .yes ∧ qualification check_366746c519ba_15 e = .yes :=
  review_iff check_366746c519ba_15 e
example : tests check_366746c519ba_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4ac2e73e0669
原文节选
第二十一条（节选）　乡镇人民政府、街道办事处和村民委员会、居民委员会应当协助做好相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_366746c519ba_21 : Rule :=
  ⟨"乡镇人民政府、街道办事处和村民委员会、居民委员会", "乡镇人民政府、街道办事处和村民委员会、居民委员会", "", "协助做好相关工作", .duty⟩
theorem rule_366746c519ba_21 (e : Evidence) :
    review check_366746c519ba_21 e = outcome check_366746c519ba_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_366746c519ba_21.context = .yes ∧ e.party check_366746c519ba_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_366746c519ba_21.action = .yes ∧ qualification check_366746c519ba_21 e = .yes :=
  review_iff check_366746c519ba_21 e
example : tests check_366746c519ba_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第二十八条（节选）　暂缓校验期内，不设床位的医疗机构不得开展诊疗活动；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7f757487f8e1_28 : Rule :=
  ⟨"暂缓校验期内", "不设床位的医疗机构", "", "开展诊疗活动", .ban⟩
theorem rule_7f757487f8e1_28 (e : Evidence) :
    review check_7f757487f8e1_28 e = outcome check_7f757487f8e1_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f757487f8e1_28.context = .yes ∧ e.party check_7f757487f8e1_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f757487f8e1_28.action = .yes ∧ qualification check_7f757487f8e1_28 e = .yes :=
  review_iff check_7f757487f8e1_28 e
example : tests check_7f757487f8e1_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第二十九条（节选）　医疗机构歇业，应当向原许可机关办理注销手续或者向原备案机关备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7f757487f8e1_29 : Rule :=
  ⟨"医疗机构歇业，", "本分句依上下文确定的适用主体", "", "向原许可机关办理注销手续或者向原备案机关备案", .duty⟩
theorem rule_7f757487f8e1_29 (e : Evidence) :
    review check_7f757487f8e1_29 e = outcome check_7f757487f8e1_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f757487f8e1_29.context = .yes ∧ e.party check_7f757487f8e1_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f757487f8e1_29.action = .yes ∧ qualification check_7f757487f8e1_29 e = .yes :=
  review_iff check_7f757487f8e1_29 e
example : tests check_7f757487f8e1_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第三十七条（节选）　医疗机构组织卫生技术人员在本机构以外的场所开展义诊活动，应当按照国家规定向活动所在地区县（自治县）卫生健康主管部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7f757487f8e1_37 : Rule :=
  ⟨"医疗机构组织卫生技术人员在本机构以外的场所开展义诊活动，", "本分句依上下文确定的适用主体", "", "按照国家规定向活动所在地区县（自治县）卫生健康主管部门备案", .duty⟩
theorem rule_7f757487f8e1_37 (e : Evidence) :
    review check_7f757487f8e1_37 e = outcome check_7f757487f8e1_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f757487f8e1_37.context = .yes ∧ e.party check_7f757487f8e1_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f757487f8e1_37.action = .yes ∧ qualification check_7f757487f8e1_37 e = .yes :=
  review_iff check_7f757487f8e1_37 e
example : tests check_7f757487f8e1_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第十三条（节选）　申报市级历史文化名城的，在其申报的保护范围内还应当有两个以上历史文化街区或者传统风貌区。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ddf2fb5a196c_13 : Rule :=
  ⟨"申报市级历史文化名城的，在其申报的保护范围内还", "本分句依上下文确定的适用主体", "", "有两个以上历史文化街区或者传统风貌区", .duty⟩
theorem rule_ddf2fb5a196c_13 (e : Evidence) :
    review check_ddf2fb5a196c_13 e = outcome check_ddf2fb5a196c_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_ddf2fb5a196c_13.context = .yes ∧ e.party check_ddf2fb5a196c_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ddf2fb5a196c_13.action = .yes ∧ qualification check_ddf2fb5a196c_13 e = .yes :=
  review_iff check_ddf2fb5a196c_13 e
example : tests check_ddf2fb5a196c_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第二十二条（节选）　历史文化名城、名镇、名村、街区，传统风貌区和历史建筑的保护规划，应当自保护名录公布之日起一年内编制完成。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ddf2fb5a196c_22 : Rule :=
  ⟨"历史文化名城、名镇、名村、街区，传统风貌区和历史建筑的保护规划，", "本分句依上下文确定的适用主体", "", "自保护名录公布之日起一年内编制完成", .duty⟩
theorem rule_ddf2fb5a196c_22 (e : Evidence) :
    review check_ddf2fb5a196c_22 e = outcome check_ddf2fb5a196c_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_ddf2fb5a196c_22.context = .yes ∧ e.party check_ddf2fb5a196c_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ddf2fb5a196c_22.action = .yes ∧ qualification check_ddf2fb5a196c_22 e = .yes :=
  review_iff check_ddf2fb5a196c_22 e
example : tests check_ddf2fb5a196c_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第十二条（节选）　市司法行政部门应当建立健全专家评审制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7ec003e486ca_12 : Rule :=
  ⟨"市司法行政部门", "市司法行政部门", "", "建立健全专家评审制度", .duty⟩
theorem rule_7ec003e486ca_12 (e : Evidence) :
    review check_7ec003e486ca_12 e = outcome check_7ec003e486ca_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ec003e486ca_12.context = .yes ∧ e.party check_7ec003e486ca_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ec003e486ca_12.action = .yes ∧ qualification check_7ec003e486ca_12 e = .yes :=
  review_iff check_7ec003e486ca_12 e
example : tests check_7ec003e486ca_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第四条（节选）　人大常委会开展备案审查工作，应当坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠，保证党中央决策部署贯彻落实，保障宪法、法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一，促进制定机关提高规范性文件质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_db50c4654fe3_4 : Rule :=
  ⟨"人大常委会开展备案审查工作，", "本分句依上下文确定的适用主体", "", "坚持以习近平新时代中国特色社会主义思想为指导，贯彻习近平法治思想，坚持党的领导、人民当家作主、依法治国有机统一，坚持有件必备、有备必审、有错必纠，保证党中央决策部署贯彻落实，保障宪法、法律实施，保护公民、法人和其他组织的合法权益，维护国家法制统一，促进制定机关提高规范性文件质量", .duty⟩
theorem rule_db50c4654fe3_4 (e : Evidence) :
    review check_db50c4654fe3_4 e = outcome check_db50c4654fe3_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_db50c4654fe3_4.context = .yes ∧ e.party check_db50c4654fe3_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db50c4654fe3_4.action = .yes ∧ qualification check_db50c4654fe3_4 e = .yes :=
  review_iff check_db50c4654fe3_4 e
example : tests check_db50c4654fe3_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第五十六条（节选）　制定机关应当在每年一月底前将上一年度制定、修改和废止文件的发文目录报送接受规范性文件备案的人大常委会。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_db50c4654fe3_56 : Rule :=
  ⟨"制定机关", "制定机关", "", "在每年一月底前将上一年度制定、修改和废止文件的发文目录报送接受规范性文件备案的人大常委会", .duty⟩
theorem rule_db50c4654fe3_56 (e : Evidence) :
    review check_db50c4654fe3_56 e = outcome check_db50c4654fe3_56.mode true ↔ e.sameEvent = true ∧
    e.applies check_db50c4654fe3_56.context = .yes ∧ e.party check_db50c4654fe3_56.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db50c4654fe3_56.action = .yes ∧ qualification check_db50c4654fe3_56 e = .yes :=
  review_iff check_db50c4654fe3_56 e
example : tests check_db50c4654fe3_56 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197436207ed163f
原文节选
第三条（节选）　哲学社会科学发展促进工作应当坚持中国共产党的全面领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，全面贯彻习近平文化思想，坚定拥护“两个确立”、坚决做到“两个维护”；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c7dc6621b01a_3 : Rule :=
  ⟨"哲学社会科学发展促进工作", "哲学社会科学发展促进工作", "", "坚持中国共产党的全面领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，全面贯彻习近平文化思想，坚定拥护“两个确立”、坚决做到“两个维护”", .duty⟩
theorem rule_c7dc6621b01a_3 (e : Evidence) :
    review check_c7dc6621b01a_3 e = outcome check_c7dc6621b01a_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_c7dc6621b01a_3.context = .yes ∧ e.party check_c7dc6621b01a_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c7dc6621b01a_3.action = .yes ∧ qualification check_c7dc6621b01a_3 e = .yes :=
  review_iff check_c7dc6621b01a_3 e
example : tests check_c7dc6621b01a_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第十六条（节选）　国家教育考试试卷应当在政府保密工作部门确定的具有国家考试试卷印制资质的印制单位印制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dcc49163d979_16 : Rule :=
  ⟨"国家教育考试试卷", "本分句依上下文确定的适用主体", "", "在政府保密工作部门确定的具有国家考试试卷印制资质的印制单位印制", .duty⟩
theorem rule_dcc49163d979_16 (e : Evidence) :
    review check_dcc49163d979_16 e = outcome check_dcc49163d979_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_dcc49163d979_16.context = .yes ∧ e.party check_dcc49163d979_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dcc49163d979_16.action = .yes ∧ qualification check_dcc49163d979_16 e = .yes :=
  review_iff check_dcc49163d979_16 e
example : tests check_dcc49163d979_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第三十三条（节选）　市教育考试机构在试卷印制工作开始之前应当与试卷印制单位签订试卷安全保密合同，明确双方的权利和义务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dcc49163d979_33 : Rule :=
  ⟨"市教育考试机构在试卷印制工作开始之前", "本分句依上下文确定的适用主体", "", "与试卷印制单位签订试卷安全保密合同，明确双方的权利和义务", .duty⟩
theorem rule_dcc49163d979_33 (e : Evidence) :
    review check_dcc49163d979_33 e = outcome check_dcc49163d979_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_dcc49163d979_33.context = .yes ∧ e.party check_dcc49163d979_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dcc49163d979_33.action = .yes ∧ qualification check_dcc49163d979_33 e = .yes :=
  review_iff check_dcc49163d979_33 e
example : tests check_dcc49163d979_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第三十四条（节选）　市和区县（自治县）教育考试机构应当按照国家规定的方式运送试卷，公安部门应派人参与相关安全保卫工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dcc49163d979_34 : Rule :=
  ⟨"市和区县（自治县）教育考试机构", "市和区县（自治县）教育考试机构", "", "按照国家规定的方式运送试卷，公安部门应派人参与相关安全保卫工作", .duty⟩
theorem rule_dcc49163d979_34 (e : Evidence) :
    review check_dcc49163d979_34 e = outcome check_dcc49163d979_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_dcc49163d979_34.context = .yes ∧ e.party check_dcc49163d979_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dcc49163d979_34.action = .yes ∧ qualification check_dcc49163d979_34 e = .yes :=
  review_iff check_dcc49163d979_34 e
example : tests check_dcc49163d979_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市国家教育考试条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd2018da5022
原文节选
第三十七条（节选）　评卷场应当做好有密级要求的考试评分参考等材料和考试成绩等数据的安全保密工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dcc49163d979_37 : Rule :=
  ⟨"评卷场", "本分句依上下文确定的适用主体", "", "做好有密级要求的考试评分参考等材料和考试成绩等数据的安全保密工作", .duty⟩
theorem rule_dcc49163d979_37 (e : Evidence) :
    review check_dcc49163d979_37 e = outcome check_dcc49163d979_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_dcc49163d979_37.context = .yes ∧ e.party check_dcc49163d979_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dcc49163d979_37.action = .yes ∧ qualification check_dcc49163d979_37 e = .yes :=
  review_iff check_dcc49163d979_37 e
example : tests check_dcc49163d979_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第十四条（节选）　申请土地房屋登记，应当由有关当事人共同申请。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_093e81c0475a_14 : Rule :=
  ⟨"申请土地房屋登记，", "本分句依上下文确定的适用主体", "", "由有关当事人共同申请", .duty⟩
theorem rule_093e81c0475a_14 (e : Evidence) :
    review check_093e81c0475a_14 e = outcome check_093e81c0475a_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_093e81c0475a_14.context = .yes ∧ e.party check_093e81c0475a_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_093e81c0475a_14.action = .yes ∧ qualification check_093e81c0475a_14 e = .yes :=
  review_iff check_093e81c0475a_14 e
example : tests check_093e81c0475a_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第七十六条（节选）　公安、规划自然资源、市场监管、税务、海关等有权机关依法限制土地房屋权利或者没收的，应当书面通知登记机构停止办理相关登记，登记机构在不动产登记簿上记载。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_093e81c0475a_76 : Rule :=
  ⟨"公安、规划自然资源、市场监管、税务、海关等有权机关依法限制土地房屋权利或者没收的，", "本分句依上下文确定的适用主体", "", "书面通知登记机构停止办理相关登记，登记机构在不动产登记簿上记载", .duty⟩
theorem rule_093e81c0475a_76 (e : Evidence) :
    review check_093e81c0475a_76 e = outcome check_093e81c0475a_76.mode true ↔ e.sameEvent = true ∧
    e.applies check_093e81c0475a_76.context = .yes ∧ e.party check_093e81c0475a_76.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_093e81c0475a_76.action = .yes ∧ qualification check_093e81c0475a_76 e = .yes :=
  review_iff check_093e81c0475a_76 e
example : tests check_093e81c0475a_76 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第二十一条（节选）　经依法批准占用的，应当按照规定程序补划，保证永久基本农田总量不减少、质量不降低。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_22e4e7aa1373_21 : Rule :=
  ⟨"经依法批准占用的，", "本分句依上下文确定的适用主体", "", "按照规定程序补划，保证永久基本农田总量不减少、质量不降低", .duty⟩
theorem rule_22e4e7aa1373_21 (e : Evidence) :
    review check_22e4e7aa1373_21 e = outcome check_22e4e7aa1373_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_22e4e7aa1373_21.context = .yes ∧ e.party check_22e4e7aa1373_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22e4e7aa1373_21.action = .yes ∧ qualification check_22e4e7aa1373_21 e = .yes :=
  review_iff check_22e4e7aa1373_21 e
example : tests check_22e4e7aa1373_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第二十三条（节选）　任何单位和个人不得擅自向社会发布地质灾害预报。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f7dc296989df_23 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "擅自", "向社会发布地质灾害预报", .ban⟩
theorem rule_f7dc296989df_23 (e : Evidence) :
    review check_f7dc296989df_23 e = outcome check_f7dc296989df_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7dc296989df_23.context = .yes ∧ e.party check_f7dc296989df_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7dc296989df_23.action = .yes ∧ qualification check_f7dc296989df_23 e = .yes :=
  review_iff check_f7dc296989df_23 e
example : tests check_f7dc296989df_23 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第二十四条（节选）　城市总体规划还应当对更长远的发展作出预测性安排。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_be7bfb6ca5d0_24 : Rule :=
  ⟨"城市总体规划还", "本分句依上下文确定的适用主体", "", "对更长远的发展作出预测性安排", .duty⟩
theorem rule_be7bfb6ca5d0_24 (e : Evidence) :
    review check_be7bfb6ca5d0_24 e = outcome check_be7bfb6ca5d0_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_be7bfb6ca5d0_24.context = .yes ∧ e.party check_be7bfb6ca5d0_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be7bfb6ca5d0_24.action = .yes ∧ qualification check_be7bfb6ca5d0_24 e = .yes :=
  review_iff check_be7bfb6ca5d0_24 e
example : tests check_be7bfb6ca5d0_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第十四条（节选）　城市供水企业生产运营前应当取得卫生健康部门颁发的卫生许可证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_53c41b5a7915_14 : Rule :=
  ⟨"城市供水企业生产运营前", "本分句依上下文确定的适用主体", "", "取得卫生健康部门颁发的卫生许可证", .duty⟩
theorem rule_53c41b5a7915_14 (e : Evidence) :
    review check_53c41b5a7915_14 e = outcome check_53c41b5a7915_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_53c41b5a7915_14.context = .yes ∧ e.party check_53c41b5a7915_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53c41b5a7915_14.action = .yes ∧ qualification check_53c41b5a7915_14 e = .yes :=
  review_iff check_53c41b5a7915_14 e
example : tests check_53c41b5a7915_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff80818182a9c7af0182b029ea5c21fb
原文节选
第四十八条（节选）　严重危害城市供水安全，造成或者可能造成较大面积停水的，城市供水节水主管部门应当责令停止侵害，并依法采取应急措施，排除险情，所发生的费用由责任人承担。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_53c41b5a7915_48 : Rule :=
  ⟨"严重危害城市供水安全，造成或者可能造成较大面积停水的", "城市供水节水主管部门", "", "责令停止侵害，并依法采取应急措施，排除险情，所发生的费用由责任人承担", .duty⟩
theorem rule_53c41b5a7915_48 (e : Evidence) :
    review check_53c41b5a7915_48 e = outcome check_53c41b5a7915_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_53c41b5a7915_48.context = .yes ∧ e.party check_53c41b5a7915_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_53c41b5a7915_48.action = .yes ∧ qualification check_53c41b5a7915_48 e = .yes :=
  review_iff check_53c41b5a7915_48 e
example : tests check_53c41b5a7915_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文节选
第十四条（节选）　房地产开发用地应当以出让方式取得。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3f74a22250d8_14 : Rule :=
  ⟨"房地产开发用地", "本分句依上下文确定的适用主体", "", "以出让方式取得", .duty⟩
theorem rule_3f74a22250d8_14 (e : Evidence) :
    review check_3f74a22250d8_14 e = outcome check_3f74a22250d8_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f74a22250d8_14.context = .yes ∧ e.party check_3f74a22250d8_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f74a22250d8_14.action = .yes ∧ qualification check_3f74a22250d8_14 e = .yes :=
  review_iff check_3f74a22250d8_14 e
example : tests check_3f74a22250d8_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第三十八条（节选）　综合管廊应当设置安全控制区，安全控制区范围按照国家有关标准执行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7b5d1b11c9b6_38 : Rule :=
  ⟨"综合管廊", "本分句依上下文确定的适用主体", "", "设置安全控制区，安全控制区范围按照国家有关标准执行", .duty⟩
theorem rule_7b5d1b11c9b6_38 (e : Evidence) :
    review check_7b5d1b11c9b6_38 e = outcome check_7b5d1b11c9b6_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b5d1b11c9b6_38.context = .yes ∧ e.party check_7b5d1b11c9b6_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b5d1b11c9b6_38.action = .yes ∧ qualification check_7b5d1b11c9b6_38 e = .yes :=
  review_iff check_7b5d1b11c9b6_38 e
example : tests check_7b5d1b11c9b6_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第四十三条（节选）　市、区县（自治县）人民政府以及有关部门和管线权属、管理或者使用单位等应当依托城市数字管线等应用系统，加强在工程规划、施工建设、运营维护、应急防灾、公共服务等方面的应用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7b5d1b11c9b6_43 : Rule :=
  ⟨"市、区县（自治县）人民政府以及有关部门和管线权属、管理或者使用单位等", "本分句依上下文确定的适用主体", "", "依托城市数字管线等应用系统，加强在工程规划、施工建设、运营维护、应急防灾、公共服务等方面的应用", .duty⟩
theorem rule_7b5d1b11c9b6_43 (e : Evidence) :
    review check_7b5d1b11c9b6_43 e = outcome check_7b5d1b11c9b6_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b5d1b11c9b6_43.context = .yes ∧ e.party check_7b5d1b11c9b6_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b5d1b11c9b6_43.action = .yes ∧ qualification check_7b5d1b11c9b6_43 e = .yes :=
  review_iff check_7b5d1b11c9b6_43 e
example : tests check_7b5d1b11c9b6_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第二十一条（节选）　基层法律服务工作者对在执业活动中知悉的委托人和其他人不愿泄露的情况和信息，应当予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6ddbca4bca15_21 : Rule :=
  ⟨"基层法律服务工作者对在执业活动中知悉的委托人和其他人不愿泄露的情况和信息，", "本分句依上下文确定的适用主体", "", "予以保密", .duty⟩
theorem rule_6ddbca4bca15_21 (e : Evidence) :
    review check_6ddbca4bca15_21 e = outcome check_6ddbca4bca15_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_6ddbca4bca15_21.context = .yes ∧ e.party check_6ddbca4bca15_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6ddbca4bca15_21.action = .yes ∧ qualification check_6ddbca4bca15_21 e = .yes :=
  review_iff check_6ddbca4bca15_21 e
example : tests check_6ddbca4bca15_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第二十八条（节选）　市、区县（自治县）人民政府应当采取措施，调整能源结构，推广清洁能源的生产使用和资源循环利用，控制大气污染物排放。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01c5111672d9_28 : Rule :=
  ⟨"市、区县（自治县）人民政府", "市、区县（自治县）人民政府", "", "采取措施，调整能源结构，推广清洁能源的生产使用和资源循环利用，控制大气污染物排放", .duty⟩
theorem rule_01c5111672d9_28 (e : Evidence) :
    review check_01c5111672d9_28 e = outcome check_01c5111672d9_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_01c5111672d9_28.context = .yes ∧ e.party check_01c5111672d9_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01c5111672d9_28.action = .yes ∧ qualification check_01c5111672d9_28 e = .yes :=
  review_iff check_01c5111672d9_28 e
example : tests check_01c5111672d9_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第三十八条（节选）　在用机动车所有人应当按照有关规定，定期将其机动车交由机动车排放检验机构进行检验。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01c5111672d9_38 : Rule :=
  ⟨"在用机动车所有人", "在用机动车所有人", "", "按照有关规定，定期将其机动车交由机动车排放检验机构进行检验", .duty⟩
theorem rule_01c5111672d9_38 (e : Evidence) :
    review check_01c5111672d9_38 e = outcome check_01c5111672d9_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_01c5111672d9_38.context = .yes ∧ e.party check_01c5111672d9_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01c5111672d9_38.action = .yes ∧ qualification check_01c5111672d9_38 e = .yes :=
  review_iff check_01c5111672d9_38 e
example : tests check_01c5111672d9_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第五十一条（节选）　施工作业时产生的废浆，应当用密闭罐车外运。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_01c5111672d9_51 : Rule :=
  ⟨"施工作业时产生的废浆，", "本分句依上下文确定的适用主体", "", "用密闭罐车外运", .duty⟩
theorem rule_01c5111672d9_51 (e : Evidence) :
    review check_01c5111672d9_51 e = outcome check_01c5111672d9_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_01c5111672d9_51.context = .yes ∧ e.party check_01c5111672d9_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01c5111672d9_51.action = .yes ∧ qualification check_01c5111672d9_51 e = .yes :=
  review_iff check_01c5111672d9_51 e
example : tests check_01c5111672d9_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文节选
第十条（节选）　大足石刻建设控制地带内进行建设工程，不得破坏大足石刻的安全、环境、历史风貌。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b84bd87824c1_10 : Rule :=
  ⟨"大足石刻建设控制地带内进行建设工程，", "本分句依上下文确定的适用主体", "", "破坏大足石刻的安全、环境、历史风貌", .ban⟩
theorem rule_b84bd87824c1_10 (e : Evidence) :
    review check_b84bd87824c1_10 e = outcome check_b84bd87824c1_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_b84bd87824c1_10.context = .yes ∧ e.party check_b84bd87824c1_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b84bd87824c1_10.action = .yes ∧ qualification check_b84bd87824c1_10 e = .yes :=
  review_iff check_b84bd87824c1_10 e
example : tests check_b84bd87824c1_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第十六条（节选）　生产经营单位应当建立健全全员安全生产责任制，明确各岗位的责任人员、责任范围和考核标准等，加强对全员安全生产责任制落实情况的监督检查、考核奖惩。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a76a38920ba6_16 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "建立健全全员安全生产责任制，明确各岗位的责任人员、责任范围和考核标准等，加强对全员安全生产责任制落实情况的监督检查、考核奖惩", .duty⟩
theorem rule_a76a38920ba6_16 (e : Evidence) :
    review check_a76a38920ba6_16 e = outcome check_a76a38920ba6_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a76a38920ba6_16.context = .yes ∧ e.party check_a76a38920ba6_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a76a38920ba6_16.action = .yes ∧ qualification check_a76a38920ba6_16 e = .yes :=
  review_iff check_a76a38920ba6_16 e
example : tests check_a76a38920ba6_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第三十条（节选）　学校、科研院所、医疗卫生机构等使用危险物品的，应当建立健全危险物品安全管理制度，开展安全风险辨识评估，加强安全风险管控和事故隐患排查，严格危险物品使用管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a76a38920ba6_30 : Rule :=
  ⟨"学校、科研院所、医疗卫生机构等使用危险物品的，", "本分句依上下文确定的适用主体", "", "建立健全危险物品安全管理制度，开展安全风险辨识评估，加强安全风险管控和事故隐患排查，严格危险物品使用管理", .duty⟩
theorem rule_a76a38920ba6_30 (e : Evidence) :
    review check_a76a38920ba6_30 e = outcome check_a76a38920ba6_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_a76a38920ba6_30.context = .yes ∧ e.party check_a76a38920ba6_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a76a38920ba6_30.action = .yes ∧ qualification check_a76a38920ba6_30 e = .yes :=
  review_iff check_a76a38920ba6_30 e
example : tests check_a76a38920ba6_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第十条（节选）　本市各级国家机关、各政党、部队、社会团体、企业事业单位、基层群众自治组织等，应当为代表执行代表职务提供保障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a75e051f3c19_10 : Rule :=
  ⟨"本市各级国家机关、各政党、部队、社会团体、企业事业单位、基层群众自治组织等，", "本分句依上下文确定的适用主体", "", "为代表执行代表职务提供保障", .duty⟩
theorem rule_a75e051f3c19_10 (e : Evidence) :
    review check_a75e051f3c19_10 e = outcome check_a75e051f3c19_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_a75e051f3c19_10.context = .yes ∧ e.party check_a75e051f3c19_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a75e051f3c19_10.action = .yes ∧ qualification check_a75e051f3c19_10 e = .yes :=
  review_iff check_a75e051f3c19_10 e
example : tests check_a75e051f3c19_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第三十四条（节选）　代表持证视察时，遇有与代表本人及其近亲属有关的案件或者与代表本人及其近亲属有利害关系的其他事项，应当回避。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a75e051f3c19_34 : Rule :=
  ⟨"代表持证视察时，遇有与代表本人及其近亲属有关的案件或者与代表本人及其近亲属有利害关系的其他事项，", "本分句依上下文确定的适用主体", "", "回避", .duty⟩
theorem rule_a75e051f3c19_34 (e : Evidence) :
    review check_a75e051f3c19_34 e = outcome check_a75e051f3c19_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_a75e051f3c19_34.context = .yes ∧ e.party check_a75e051f3c19_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a75e051f3c19_34.action = .yes ∧ qualification check_a75e051f3c19_34 e = .yes :=
  review_iff check_a75e051f3c19_34 e
example : tests check_a75e051f3c19_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第六条（节选）　在归侨人数较多地区的区县（自治县）人民代表大会，应当有适当名额的归侨代表。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2a1150c521ab_6 : Rule :=
  ⟨"在归侨人数较多地区的区县（自治县）人民代表大会，", "本分句依上下文确定的适用主体", "", "有适当名额的归侨代表", .duty⟩
theorem rule_2a1150c521ab_6 (e : Evidence) :
    review check_2a1150c521ab_6 e = outcome check_2a1150c521ab_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a1150c521ab_6.context = .yes ∧ e.party check_2a1150c521ab_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a1150c521ab_6.action = .yes ∧ qualification check_2a1150c521ab_6 e = .yes :=
  review_iff check_2a1150c521ab_6 e
example : tests check_2a1150c521ab_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第十七条（节选）　在县、自治县的人民代表大会中，人口特少的乡、民族乡、镇，至少应当有代表一人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2a1150c521ab_17 : Rule :=
  ⟨"在县、自治县的人民代表大会中，人口特少的乡、民族乡、镇，至少", "本分句依上下文确定的适用主体", "", "有代表一人", .duty⟩
theorem rule_2a1150c521ab_17 (e : Evidence) :
    review check_2a1150c521ab_17 e = outcome check_2a1150c521ab_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a1150c521ab_17.context = .yes ∧ e.party check_2a1150c521ab_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a1150c521ab_17.action = .yes ∧ qualification check_2a1150c521ab_17 e = .yes :=
  review_iff check_2a1150c521ab_17 e
example : tests check_2a1150c521ab_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca23d366a07e5
原文节选
第三十四条（节选）　集体经济组织对农村土地承包相关事项作出表决时，除现场会议表决外，在实名投票的前提下，可以采用信息化技术手段进行表决。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_209bd84f4ce5_34 : Rule :=
  ⟨"集体经济组织对农村土地承包相关事项作出表决时，除现场会议表决外，在实名投票的前提下，", "本分句依上下文确定的适用主体", "", "采用信息化技术手段进行表决", .choice⟩
theorem rule_209bd84f4ce5_34 (e : Evidence) :
    review check_209bd84f4ce5_34 e = outcome check_209bd84f4ce5_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_209bd84f4ce5_34.context = .yes ∧ e.party check_209bd84f4ce5_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_209bd84f4ce5_34.action = .yes ∧ qualification check_209bd84f4ce5_34 e = .yes :=
  review_iff check_209bd84f4ce5_34 e
example : tests check_209bd84f4ce5_34 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ba5826b5657d
原文节选
第二十七条（节选）　农民专业合作社应当依法建立健全农产品生产记录、检测以及包装、附加标识、产地准出、质量追溯等质量安全管理制度，保证农产品质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e7d876fb22de_27 : Rule :=
  ⟨"农民专业合作社", "本分句依上下文确定的适用主体", "依法", "建立健全农产品生产记录、检测以及包装、附加标识、产地准出、质量追溯等质量安全管理制度，保证农产品质量", .duty⟩
theorem rule_e7d876fb22de_27 (e : Evidence) :
    review check_e7d876fb22de_27 e = outcome check_e7d876fb22de_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7d876fb22de_27.context = .yes ∧ e.party check_e7d876fb22de_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7d876fb22de_27.action = .yes ∧ qualification check_e7d876fb22de_27 e = .yes :=
  review_iff check_e7d876fb22de_27 e
example : tests check_e7d876fb22de_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第二条（节选）　人大常委会行使监督职权，应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国特色社会主义道路，确保宪法和法律、法规全面有效实施，确保行政机关、监察机关、审判机关、检察机关依法正确行使职权。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5da8a2c44507_2 : Rule :=
  ⟨"人大常委会行使监督职权，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国特色社会主义道路，确保宪法和法律、法规全面有效实施，确保行政机关、监察机关、审判机关、检察机关依法正确行使职权", .duty⟩
theorem rule_5da8a2c44507_2 (e : Evidence) :
    review check_5da8a2c44507_2 e = outcome check_5da8a2c44507_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_5da8a2c44507_2.context = .yes ∧ e.party check_5da8a2c44507_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5da8a2c44507_2.action = .yes ∧ qualification check_5da8a2c44507_2 e = .yes :=
  review_iff check_5da8a2c44507_2 e
example : tests check_5da8a2c44507_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第十三条（节选）　赔偿义务机关办理赔偿案件，可以与赔偿请求人在自愿、合法的基础上就赔偿方式、赔偿项目和赔偿数额等依照国家赔偿法的规定进行协商。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c9128369c006_13 : Rule :=
  ⟨"赔偿义务机关办理赔偿案件，", "本分句依上下文确定的适用主体", "", "与赔偿请求人在自愿、合法的基础上就赔偿方式、赔偿项目和赔偿数额等依照国家赔偿法的规定进行协商", .choice⟩
theorem rule_c9128369c006_13 (e : Evidence) :
    review check_c9128369c006_13 e = outcome check_c9128369c006_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9128369c006_13.context = .yes ∧ e.party check_c9128369c006_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9128369c006_13.action = .yes ∧ qualification check_c9128369c006_13 e = .yes :=
  review_iff check_c9128369c006_13 e
example : tests check_c9128369c006_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第五十九条（节选）　对赔偿义务机关工作人员或者受委托的组织或者个人追偿国家赔偿金，由赔偿义务机关决定追偿的数额，可以采取一次全额追偿或者分次追偿的方式。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c9128369c006_59 : Rule :=
  ⟨"对赔偿义务机关工作人员或者受委托的组织或者个人追偿国家赔偿金，由赔偿义务机关决定追偿的数额，", "本分句依上下文确定的适用主体", "", "采取一次全额追偿或者分次追偿的方式", .choice⟩
theorem rule_c9128369c006_59 (e : Evidence) :
    review check_c9128369c006_59 e = outcome check_c9128369c006_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_c9128369c006_59.context = .yes ∧ e.party check_c9128369c006_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c9128369c006_59.action = .yes ∧ qualification check_c9128369c006_59 e = .yes :=
  review_iff check_c9128369c006_59 e
example : tests check_c9128369c006_59 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第三条（节选）　乡、民族乡、镇人民政府可以依照法律、法规的规定委托村民委员会办理有关行政管理事务，并对委托的事务依法承担责任。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ec5f7c1f0bbc_3 : Rule :=
  ⟨"乡、民族乡、镇人民政府", "乡、民族乡、镇人民政府", "", "依照法律、法规的规定委托村民委员会办理有关行政管理事务，并对委托的事务依法承担责任", .choice⟩
theorem rule_ec5f7c1f0bbc_3 (e : Evidence) :
    review check_ec5f7c1f0bbc_3 e = outcome check_ec5f7c1f0bbc_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec5f7c1f0bbc_3.context = .yes ∧ e.party check_ec5f7c1f0bbc_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec5f7c1f0bbc_3.action = .yes ∧ qualification check_ec5f7c1f0bbc_3 e = .yes :=
  review_iff check_ec5f7c1f0bbc_3 e
example : tests check_ec5f7c1f0bbc_3 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第七条（节选）　医疗保健机构应当在边远、贫困、少数民族地区开展巡回婚前保健服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e957d3c4857e_7 : Rule :=
  ⟨"医疗保健机构", "医疗保健机构", "", "在边远、贫困、少数民族地区开展巡回婚前保健服务", .duty⟩
theorem rule_e957d3c4857e_7 (e : Evidence) :
    review check_e957d3c4857e_7 e = outcome check_e957d3c4857e_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e957d3c4857e_7.context = .yes ∧ e.party check_e957d3c4857e_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e957d3c4857e_7.action = .yes ∧ qualification check_e957d3c4857e_7 e = .yes :=
  review_iff check_e957d3c4857e_7 e
example : tests check_e957d3c4857e_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第十四条（节选）　准备结婚的男女双方，应当持居民身份证、户籍证明或者其他有效身份证明，到县级以上卫生行政部门许可的医疗保健机构进行婚前医学检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e957d3c4857e_14 : Rule :=
  ⟨"准备结婚的男女双方，", "本分句依上下文确定的适用主体", "", "持居民身份证、户籍证明或者其他有效身份证明，到县级以上卫生行政部门许可的医疗保健机构进行婚前医学检查", .duty⟩
theorem rule_e957d3c4857e_14 (e : Evidence) :
    review check_e957d3c4857e_14 e = outcome check_e957d3c4857e_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_e957d3c4857e_14.context = .yes ∧ e.party check_e957d3c4857e_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e957d3c4857e_14.action = .yes ∧ qualification check_e957d3c4857e_14 e = .yes :=
  review_iff check_e957d3c4857e_14 e
example : tests check_e957d3c4857e_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第四十一条（节选）　从事母婴保健工作的人员应当严格遵守职业道德，为当事人保守秘密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e957d3c4857e_41 : Rule :=
  ⟨"从事母婴保健工作的人员", "从事母婴保健工作的人员", "", "严格遵守职业道德，为当事人保守秘密", .duty⟩
theorem rule_e957d3c4857e_41 (e : Evidence) :
    review check_e957d3c4857e_41 e = outcome check_e957d3c4857e_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_e957d3c4857e_41.context = .yes ∧ e.party check_e957d3c4857e_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e957d3c4857e_41.action = .yes ∧ qualification check_e957d3c4857e_41 e = .yes :=
  review_iff check_e957d3c4857e_41 e
example : tests check_e957d3c4857e_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第十一条（节选）　生产水产苗种（含观赏类水生动物，下同）的，必须经市或区县（自治县）人民政府渔业行政主管部门审查批准，发给生产许可证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d8770e9b5b00_11 : Rule :=
  ⟨"生产水产苗种（含观赏类水生动物，下同）的，", "本分句依上下文确定的适用主体", "", "经市或区县（自治县）人民政府渔业行政主管部门审查批准，发给生产许可证", .duty⟩
theorem rule_d8770e9b5b00_11 (e : Evidence) :
    review check_d8770e9b5b00_11 e = outcome check_d8770e9b5b00_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8770e9b5b00_11.context = .yes ∧ e.party check_d8770e9b5b00_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8770e9b5b00_11.action = .yes ∧ qualification check_d8770e9b5b00_11 e = .yes :=
  review_iff check_d8770e9b5b00_11 e
example : tests check_d8770e9b5b00_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第六条（节选）　市、区县（自治县）红十字会在自然灾害、事故灾难、公共卫生事件等突发事件中，应当根据政府发布的响应级别及时启动应急响应机制，依法组织参与宣传、救援、救护、救助、募捐等相关工作，做到高效运转、公开透明。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_19c49ad7ff09_6 : Rule :=
  ⟨"市、区县（自治县）红十字会在自然灾害、事故灾难、公共卫生事件等突发事件中，", "本分句依上下文确定的适用主体", "", "根据政府发布的响应级别及时启动应急响应机制，依法组织参与宣传、救援、救护、救助、募捐等相关工作，做到高效运转、公开透明", .duty⟩
theorem rule_19c49ad7ff09_6 (e : Evidence) :
    review check_19c49ad7ff09_6 e = outcome check_19c49ad7ff09_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_19c49ad7ff09_6.context = .yes ∧ e.party check_19c49ad7ff09_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19c49ad7ff09_6.action = .yes ∧ qualification check_19c49ad7ff09_6 e = .yes :=
  review_iff check_19c49ad7ff09_6 e
example : tests check_19c49ad7ff09_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第八条（节选）　市、区县（自治县）红十字会应当重点面向易受损害群体开展健康服务、大病医疗救助、扶贫助学帮困等人道救助。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_19c49ad7ff09_8 : Rule :=
  ⟨"市、区县（自治县）红十字会", "本分句依上下文确定的适用主体", "", "重点面向易受损害群体开展健康服务、大病医疗救助、扶贫助学帮困等人道救助", .duty⟩
theorem rule_19c49ad7ff09_8 (e : Evidence) :
    review check_19c49ad7ff09_8 e = outcome check_19c49ad7ff09_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_19c49ad7ff09_8.context = .yes ∧ e.party check_19c49ad7ff09_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19c49ad7ff09_8.action = .yes ∧ qualification check_19c49ad7ff09_8 e = .yes :=
  review_iff check_19c49ad7ff09_8 e
example : tests check_19c49ad7ff09_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744764a84b063e
原文节选
第二十三条（节选）　市、区县（自治县）红十字会应当加强信息化建设，建立健全信息公开制度，及时、准确向社会公布接受捐赠的财产及其使用等情况，接受社会监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_19c49ad7ff09_23 : Rule :=
  ⟨"市、区县（自治县）红十字会", "本分句依上下文确定的适用主体", "", "加强信息化建设，建立健全信息公开制度，及时、准确向社会公布接受捐赠的财产及其使用等情况，接受社会监督", .duty⟩
theorem rule_19c49ad7ff09_23 (e : Evidence) :
    review check_19c49ad7ff09_23 e = outcome check_19c49ad7ff09_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_19c49ad7ff09_23.context = .yes ∧ e.party check_19c49ad7ff09_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_19c49ad7ff09_23.action = .yes ∧ qualification check_19c49ad7ff09_23 e = .yes :=
  review_iff check_19c49ad7ff09_23 e
example : tests check_19c49ad7ff09_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286608f124db
原文节选
第十四条（节选）　对依法举行的集会，公安机关应当根据实际需要，派出人民警察维持秩序，保障集会的顺利进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bdcd4dad9c90_14 : Rule :=
  ⟨"对依法举行的集会", "公安机关", "", "根据实际需要，派出人民警察维持秩序，保障集会的顺利进行", .duty⟩
theorem rule_bdcd4dad9c90_14 (e : Evidence) :
    review check_bdcd4dad9c90_14 e = outcome check_bdcd4dad9c90_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdcd4dad9c90_14.context = .yes ∧ e.party check_bdcd4dad9c90_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdcd4dad9c90_14.action = .yes ∧ qualification check_bdcd4dad9c90_14 e = .yes :=
  review_iff check_bdcd4dad9c90_14 e
example : tests check_bdcd4dad9c90_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第六条（节选）　审计机关和审计人员办理审计事项，应当客观公正、实事求是、廉洁奉公、保守秘密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81c1be8200d1_6 : Rule :=
  ⟨"审计机关和审计人员办理审计事项，", "本分句依上下文确定的适用主体", "", "客观公正、实事求是、廉洁奉公、保守秘密", .duty⟩
theorem rule_81c1be8200d1_6 (e : Evidence) :
    review check_81c1be8200d1_6 e = outcome check_81c1be8200d1_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_81c1be8200d1_6.context = .yes ∧ e.party check_81c1be8200d1_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81c1be8200d1_6.action = .yes ∧ qualification check_81c1be8200d1_6 e = .yes :=
  review_iff check_81c1be8200d1_6 e
example : tests check_81c1be8200d1_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第二十一条（节选）　登记失业人员、退役军人、农村自主创业农民等符合国家规定条件的个人，可以通过区县（自治县）公共就业服务机构向相关金融机构申请创业担保贷款，按照规定由财政给予贴息。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e3ea40d64a96_21 : Rule :=
  ⟨"登记失业人员、退役军人、农村自主创业农民等符合国家规定条件的个人，", "本分句依上下文确定的适用主体", "", "通过区县（自治县）公共就业服务机构向相关金融机构申请创业担保贷款，按照规定由财政给予贴息", .choice⟩
theorem rule_e3ea40d64a96_21 (e : Evidence) :
    review check_e3ea40d64a96_21 e = outcome check_e3ea40d64a96_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3ea40d64a96_21.context = .yes ∧ e.party check_e3ea40d64a96_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3ea40d64a96_21.action = .yes ∧ qualification check_e3ea40d64a96_21 e = .yes :=
  review_iff check_e3ea40d64a96_21 e
example : tests check_e3ea40d64a96_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第三十三条（节选）　劳动者在能够满足生产工作需要，具有同等工作能力水平下，不得因民族、种族、性别、年龄、宗教信仰等不同而受歧视。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e3ea40d64a96_33 : Rule :=
  ⟨"劳动者在能够满足生产工作需要，具有同等工作能力水平下，", "本分句依上下文确定的适用主体", "", "因民族、种族、性别、年龄、宗教信仰等不同而受歧视", .ban⟩
theorem rule_e3ea40d64a96_33 (e : Evidence) :
    review check_e3ea40d64a96_33 e = outcome check_e3ea40d64a96_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3ea40d64a96_33.context = .yes ∧ e.party check_e3ea40d64a96_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3ea40d64a96_33.action = .yes ∧ qualification check_e3ea40d64a96_33 e = .yes :=
  review_iff check_e3ea40d64a96_33 e
example : tests check_e3ea40d64a96_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《重庆市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac81da71244
原文节选
第四十四条（节选）　用人单位、社区公益性劳动组织招用就业困难人员，与其签订一年以上期限劳动合同或劳务协议，并缴纳社会保险费的，可以向所在地区县（自治县）人力资源和社会保障行政部门申请基本养老、基本医疗、失业保险费补贴；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e3ea40d64a96_44 : Rule :=
  ⟨"用人单位、社区公益性劳动组织招用就业困难人员，与其签订一年以上期限劳动合同或劳务协议，并缴纳社会保险费的，", "本分句依上下文确定的适用主体", "", "向所在地区县（自治县）人力资源和社会保障行政部门申请基本养老、基本医疗、失业保险费补贴", .choice⟩
theorem rule_e3ea40d64a96_44 (e : Evidence) :
    review check_e3ea40d64a96_44 e = outcome check_e3ea40d64a96_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3ea40d64a96_44.context = .yes ∧ e.party check_e3ea40d64a96_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3ea40d64a96_44.action = .yes ∧ qualification check_e3ea40d64a96_44 e = .yes :=
  review_iff check_e3ea40d64a96_44 e
example : tests check_e3ea40d64a96_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文节选
第三条（节选）　川剧保护传承应当坚持中国共产党的领导，坚持以人民为中心，坚持以社会主义核心价值观为引领，坚持守正创新，坚持政府主导、部门负责、社会参与的原则，贯彻保护为主、抢救第一、合理利用、传承发展的方针。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4efb20da22f9_3 : Rule :=
  ⟨"川剧保护传承", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导，坚持以人民为中心，坚持以社会主义核心价值观为引领，坚持守正创新，坚持政府主导、部门负责、社会参与的原则，贯彻保护为主、抢救第一、合理利用、传承发展的方针", .duty⟩
theorem rule_4efb20da22f9_3 (e : Evidence) :
    review check_4efb20da22f9_3 e = outcome check_4efb20da22f9_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_4efb20da22f9_3.context = .yes ∧ e.party check_4efb20da22f9_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4efb20da22f9_3.action = .yes ∧ qualification check_4efb20da22f9_3 e = .yes :=
  review_iff check_4efb20da22f9_3 e
example : tests check_4efb20da22f9_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文节选
第十二条（节选）　市、区县（自治县）人民政府及其文化和旅游、教育、人力社保等部门应当加强川剧人才培养教育，制定川剧人才规划和培训计划，完善人才培养、引进、管理、使用制度，培养川剧创作、表演中青年领军人才。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4efb20da22f9_12 : Rule :=
  ⟨"市、区县（自治县）人民政府及其文化和旅游、教育、人力社保等部门", "市、区县（自治县）人民政府及其文化和旅游、教育、人力社保等部门", "", "加强川剧人才培养教育，制定川剧人才规划和培训计划，完善人才培养、引进、管理、使用制度，培养川剧创作、表演中青年领军人才", .duty⟩
theorem rule_4efb20da22f9_12 (e : Evidence) :
    review check_4efb20da22f9_12 e = outcome check_4efb20da22f9_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_4efb20da22f9_12.context = .yes ∧ e.party check_4efb20da22f9_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4efb20da22f9_12.action = .yes ∧ qualification check_4efb20da22f9_12 e = .yes :=
  review_iff check_4efb20da22f9_12 e
example : tests check_4efb20da22f9_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第六十九条（节选）　生活垃圾、粪便处理设施的经营单位或者管理者，可以委托有环境卫生监测资质的单位，定期对垃圾、粪便处理质量和设施维护进行监测，保障其安全运行。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d3be3925d68_69 : Rule :=
  ⟨"生活垃圾、粪便处理设施的经营单位或者管理者，", "本分句依上下文确定的适用主体", "", "委托有环境卫生监测资质的单位，定期对垃圾、粪便处理质量和设施维护进行监测，保障其安全运行", .choice⟩
theorem rule_2d3be3925d68_69 (e : Evidence) :
    review check_2d3be3925d68_69 e = outcome check_2d3be3925d68_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d3be3925d68_69.context = .yes ∧ e.party check_2d3be3925d68_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d3be3925d68_69.action = .yes ∧ qualification check_2d3be3925d68_69 e = .yes :=
  review_iff check_2d3be3925d68_69 e
example : tests check_2d3be3925d68_69 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第十五条（节选）　设在城市道路范围内的消防、公共交通、园林绿化、油气加注、供水、供电、供气、通信、有线电视等各类井盖、箱罐、杆柱、管线，应当符合养护规范，保证公共安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c13323a40263_15 : Rule :=
  ⟨"设在城市道路范围内的消防、公共交通、园林绿化、油气加注、供水、供电、供气、通信、有线电视等各类井盖、箱罐、杆柱、管线，", "本分句依上下文确定的适用主体", "", "符合养护规范，保证公共安全", .duty⟩
theorem rule_c13323a40263_15 (e : Evidence) :
    review check_c13323a40263_15 e = outcome check_c13323a40263_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_c13323a40263_15.context = .yes ∧ e.party check_c13323a40263_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c13323a40263_15.action = .yes ∧ qualification check_c13323a40263_15 e = .yes :=
  review_iff check_c13323a40263_15 e
example : tests check_c13323a40263_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第三十九条（节选）　机动车在跨江大桥上行驶，应当服从公安机关交通管理部门的指挥和大桥管理单位的管理，保证跨江大桥安全和车辆正常通行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c13323a40263_39 : Rule :=
  ⟨"机动车在跨江大桥上行驶，", "本分句依上下文确定的适用主体", "", "服从公安机关交通管理部门的指挥和大桥管理单位的管理，保证跨江大桥安全和车辆正常通行", .duty⟩
theorem rule_c13323a40263_39 (e : Evidence) :
    review check_c13323a40263_39 e = outcome check_c13323a40263_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_c13323a40263_39.context = .yes ∧ e.party check_c13323a40263_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c13323a40263_39.action = .yes ∧ qualification check_c13323a40263_39 e = .yes :=
  review_iff check_c13323a40263_39 e
example : tests check_c13323a40263_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第二十条（节选）　建筑企业承包的建设工程，应当自行组织完成。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9502480e74c6_20 : Rule :=
  ⟨"建筑企业承包的建设工程，", "本分句依上下文确定的适用主体", "", "自行组织完成", .duty⟩
theorem rule_9502480e74c6_20 (e : Evidence) :
    review check_9502480e74c6_20 e = outcome check_9502480e74c6_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_9502480e74c6_20.context = .yes ∧ e.party check_9502480e74c6_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9502480e74c6_20.action = .yes ∧ qualification check_9502480e74c6_20 e = .yes :=
  review_iff check_9502480e74c6_20 e
example : tests check_9502480e74c6_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第三十二条（节选）　开发区应当结合产业基础、资源禀赋和区位条件，重点发展智能网联新能源汽车、新一代电子信息制造、先进材料、智能装备及智能制造、食品及农产品加工、生物医药等产业。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_319d75fe0530_32 : Rule :=
  ⟨"开发区", "本分句依上下文确定的适用主体", "", "结合产业基础、资源禀赋和区位条件，重点发展智能网联新能源汽车、新一代电子信息制造、先进材料、智能装备及智能制造、食品及农产品加工、生物医药等产业", .duty⟩
theorem rule_319d75fe0530_32 (e : Evidence) :
    review check_319d75fe0530_32 e = outcome check_319d75fe0530_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_319d75fe0530_32.context = .yes ∧ e.party check_319d75fe0530_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_319d75fe0530_32.action = .yes ∧ qualification check_319d75fe0530_32 e = .yes :=
  review_iff check_319d75fe0530_32 e
example : tests check_319d75fe0530_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第三十七条（节选）　开发区应当构建以企业为主体、市场为导向、产学研用融合的技术创新体系，加大高新技术企业、专精特新企业等培育力度，鼓励企业与高等院校、科研机构合作，提升企业市场竞争力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_319d75fe0530_37 : Rule :=
  ⟨"开发区", "本分句依上下文确定的适用主体", "", "构建以企业为主体、市场为导向、产学研用融合的技术创新体系，加大高新技术企业、专精特新企业等培育力度，鼓励企业与高等院校、科研机构合作，提升企业市场竞争力", .duty⟩
theorem rule_319d75fe0530_37 (e : Evidence) :
    review check_319d75fe0530_37 e = outcome check_319d75fe0530_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_319d75fe0530_37.context = .yes ∧ e.party check_319d75fe0530_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_319d75fe0530_37.action = .yes ∧ qualification check_319d75fe0530_37 e = .yes :=
  review_iff check_319d75fe0530_37 e
example : tests check_319d75fe0530_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市惩治拐卖妇女儿童条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313
原文节选
第八条（节选）　对打击、防范、检举、制止拐卖妇女、儿童违法犯罪和解救被拐卖的妇女、儿童有功的单位和个人，各级人民政府及有关部门应当予以表彰或奖励。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf225a005086_8 : Rule :=
  ⟨"对打击、防范、检举、制止拐卖妇女、儿童违法犯罪和解救被拐卖的妇女、儿童有功的单位和个人", "各级人民政府及有关部门", "", "予以表彰或奖励", .duty⟩
theorem rule_bf225a005086_8 (e : Evidence) :
    review check_bf225a005086_8 e = outcome check_bf225a005086_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf225a005086_8.context = .yes ∧ e.party check_bf225a005086_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf225a005086_8.action = .yes ∧ qualification check_bf225a005086_8 e = .yes :=
  review_iff check_bf225a005086_8 e
example : tests check_bf225a005086_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市惩治拐卖妇女儿童条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313
原文节选
第十九条（节选）　当地人民政府或公安机关应当为举报人保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bf225a005086_19 : Rule :=
  ⟨"当地人民政府或公安机关", "当地人民政府或公安机关", "", "为举报人保密", .duty⟩
theorem rule_bf225a005086_19 (e : Evidence) :
    review check_bf225a005086_19 e = outcome check_bf225a005086_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf225a005086_19.context = .yes ∧ e.party check_bf225a005086_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf225a005086_19.action = .yes ∧ qualification check_bf225a005086_19 e = .yes :=
  review_iff check_bf225a005086_19 e
example : tests check_bf225a005086_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第五十四条（节选）　本市推进招标投标项目全过程公开管理，除涉及国家秘密或者商业秘密外，应当依法公开项目招标、投标、开标、评标、中标等信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_52e643524797_54 : Rule :=
  ⟨"本市推进招标投标项目全过程公开管理，除涉及国家秘密或者商业秘密外，", "本分句依上下文确定的适用主体", "依法公开", "项目招标、投标、开标、评标、中标等信息", .duty⟩
theorem rule_52e643524797_54 (e : Evidence) :
    review check_52e643524797_54 e = outcome check_52e643524797_54.mode true ↔ e.sameEvent = true ∧
    e.applies check_52e643524797_54.context = .yes ∧ e.party check_52e643524797_54.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52e643524797_54.action = .yes ∧ qualification check_52e643524797_54 e = .yes :=
  review_iff check_52e643524797_54 e
example : tests check_52e643524797_54 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《重庆市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff47068af51fc
原文节选
第七条（节选）　市人民政府应当统筹各类科技创新平台基地和重大科技基础设施规划布局，完善建设、发展支持机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_502b691b0830_7 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "统筹各类科技创新平台基地和重大科技基础设施规划布局，完善建设、发展支持机制", .duty⟩
theorem rule_502b691b0830_7 (e : Evidence) :
    review check_502b691b0830_7 e = outcome check_502b691b0830_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_502b691b0830_7.context = .yes ∧ e.party check_502b691b0830_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_502b691b0830_7.action = .yes ∧ qualification check_502b691b0830_7 e = .yes :=
  review_iff check_502b691b0830_7 e
example : tests check_502b691b0830_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff47068af51fc
原文节选
第二十四条（节选）　市、区县（自治县）人民政府及其有关部门应当为组织和个人开展国际科技交流合作提供及时便利的出入境服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_502b691b0830_24 : Rule :=
  ⟨"市、区县（自治县）人民政府及其有关部门", "市、区县（自治县）人民政府及其有关部门", "", "为组织和个人开展国际科技交流合作提供及时便利的出入境服务", .duty⟩
theorem rule_502b691b0830_24 (e : Evidence) :
    review check_502b691b0830_24 e = outcome check_502b691b0830_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_502b691b0830_24.context = .yes ∧ e.party check_502b691b0830_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_502b691b0830_24.action = .yes ∧ qualification check_502b691b0830_24 e = .yes :=
  review_iff check_502b691b0830_24 e
example : tests check_502b691b0830_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第四十三条（节选）　市、区县（自治县）人民政府及有关部门应当加强数字人才建设，健全人才培养、引进、使用、评价和激励机制，加强数字经济领域关键核心技术人才培养，将数字经济领域引进的高层次、高技能以及紧缺人才纳入人才支持政策范围，按照规定为其在职称评定、住房、落户、医疗等方面提供支持。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_99ba332f51f2_43 : Rule :=
  ⟨"市、区县（自治县）人民政府及有关部门", "市、区县（自治县）人民政府及有关部门", "", "加强数字人才建设，健全人才培养、引进、使用、评价和激励机制，加强数字经济领域关键核心技术人才培养，将数字经济领域引进的高层次、高技能以及紧缺人才纳入人才支持政策范围，按照规定为其在职称评定、住房、落户、医疗等方面提供支持", .duty⟩
theorem rule_99ba332f51f2_43 (e : Evidence) :
    review check_99ba332f51f2_43 e = outcome check_99ba332f51f2_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_99ba332f51f2_43.context = .yes ∧ e.party check_99ba332f51f2_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99ba332f51f2_43.action = .yes ∧ qualification check_99ba332f51f2_43 e = .yes :=
  review_iff check_99ba332f51f2_43 e
example : tests check_99ba332f51f2_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第三十二条（节选）　旅游者应当自觉遵守国家和本市有关安全规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9de6045d20c_32 : Rule :=
  ⟨"旅游者", "本分句依上下文确定的适用主体", "", "自觉遵守国家和本市有关安全规定", .duty⟩
theorem rule_f9de6045d20c_32 (e : Evidence) :
    review check_f9de6045d20c_32 e = outcome check_f9de6045d20c_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9de6045d20c_32.context = .yes ∧ e.party check_f9de6045d20c_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9de6045d20c_32.action = .yes ∧ qualification check_f9de6045d20c_32 e = .yes :=
  review_iff check_f9de6045d20c_32 e
example : tests check_f9de6045d20c_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第十一条（节选）　市、区县（自治县）人民政府应当建立市场主导、产学研用深度融合的关键核心技术攻关机制，支持企业、高等学校、科研机构等开展车规级芯片、自动驾驶算法、智能座舱、车路云一体化等领域关键核心技术攻关和复杂环境感知、智能决策控制、智能人机交互等基础前瞻技术研发，提升智能网联汽车产业技术创新能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9b47cd5a9146_11 : Rule :=
  ⟨"市、区县（自治县）人民政府", "市、区县（自治县）人民政府", "", "建立市场主导、产学研用深度融合的关键核心技术攻关机制，支持企业、高等学校、科研机构等开展车规级芯片、自动驾驶算法、智能座舱、车路云一体化等领域关键核心技术攻关和复杂环境感知、智能决策控制、智能人机交互等基础前瞻技术研发，提升智能网联汽车产业技术创新能力", .duty⟩
theorem rule_9b47cd5a9146_11 (e : Evidence) :
    review check_9b47cd5a9146_11 e = outcome check_9b47cd5a9146_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b47cd5a9146_11.context = .yes ∧ e.party check_9b47cd5a9146_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b47cd5a9146_11.action = .yes ∧ qualification check_9b47cd5a9146_11 e = .yes :=
  review_iff check_9b47cd5a9146_11 e
example : tests check_9b47cd5a9146_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第三条（节选）　各级国家机关、社会组织在处理与未成年人权益有关的事务时，应当根据未成年人的年龄等状况，了解和听取未成年人的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3319b6f498f7_3 : Rule :=
  ⟨"各级国家机关、社会组织在处理与未成年人权益有关的事务时，", "本分句依上下文确定的适用主体", "", "根据未成年人的年龄等状况，了解和听取未成年人的意见", .duty⟩
theorem rule_3319b6f498f7_3 (e : Evidence) :
    review check_3319b6f498f7_3 e = outcome check_3319b6f498f7_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_3319b6f498f7_3.context = .yes ∧ e.party check_3319b6f498f7_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3319b6f498f7_3.action = .yes ∧ qualification check_3319b6f498f7_3 e = .yes :=
  review_iff check_3319b6f498f7_3 e
example : tests check_3319b6f498f7_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第四条（节选）　国家、社会、学校和家庭应当引导、教育和帮助未成年人增强自我保护的意识和能力，掌握基本的生存和应对意外事件的常识，了解与自身权益相关的法律、法规，抵制不良行为、违法犯罪行为的引诱。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3319b6f498f7_4 : Rule :=
  ⟨"国家、社会、学校和家庭", "本分句依上下文确定的适用主体", "", "引导、教育和帮助未成年人增强自我保护的意识和能力，掌握基本的生存和应对意外事件的常识，了解与自身权益相关的法律、法规，抵制不良行为、违法犯罪行为的引诱", .duty⟩
theorem rule_3319b6f498f7_4 (e : Evidence) :
    review check_3319b6f498f7_4 e = outcome check_3319b6f498f7_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_3319b6f498f7_4.context = .yes ∧ e.party check_3319b6f498f7_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3319b6f498f7_4.action = .yes ∧ qualification check_3319b6f498f7_4 e = .yes :=
  review_iff check_3319b6f498f7_4 e
example : tests check_3319b6f498f7_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
