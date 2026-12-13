import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《四川省《中华人民共和国动物防疫法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128869a303e2b
原文节选
第二十八条（节选）　所在地县级人民政府根据规划公布指定通道并设置标识。
分句明示机构与承办事项
-/
def check_971ca9ff90e5_28 : Rule :=
  ⟨"所在地县级人民政府", "根据规划公布指定通道并设置标识", .responsible⟩
theorem rule_971ca9ff90e5_28 (e : Evidence) :
    review check_971ca9ff90e5_28 e = finding check_971ca9ff90e5_28.role true ↔ e.sameCase = true ∧
    e.identity check_971ca9ff90e5_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_971ca9ff90e5_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_971ca9ff90e5_28.office check_971ca9ff90e5_28.remit = .yes :=
  seen_iff check_971ca9ff90e5_28 e
example : tests check_971ca9ff90e5_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第九条（节选）　上级工会组织领导下级工会组织。
分句明示机构与承办事项
-/
def check_77dc3832dd4d_9 : Rule :=
  ⟨"上级工会", "组织领导下级工会组织", .responsible⟩
theorem rule_77dc3832dd4d_9 (e : Evidence) :
    review check_77dc3832dd4d_9 e = finding check_77dc3832dd4d_9.role true ↔ e.sameCase = true ∧
    e.identity check_77dc3832dd4d_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_77dc3832dd4d_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_77dc3832dd4d_9.office check_77dc3832dd4d_9.remit = .yes :=
  seen_iff check_77dc3832dd4d_9 e
example : tests check_77dc3832dd4d_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第七条（节选）　县级以上地方人民政府负责本辖区内道路交通安全协管员的经费保障，公安机关交通管理部门负责道路交通安全协管员的培训、考核和管理。
分句明示机构与承办事项
-/
def check_89eb25c392be_7 : Rule :=
  ⟨"县级以上地方人民政府", "负责本辖区内道路交通安全协管员的经费保障，公安机关交通管理部门负责道路交通安全协管员的培训、考核和管理", .responsible⟩
theorem rule_89eb25c392be_7 (e : Evidence) :
    review check_89eb25c392be_7 e = finding check_89eb25c392be_7.role true ↔ e.sameCase = true ∧
    e.identity check_89eb25c392be_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_89eb25c392be_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_89eb25c392be_7.office check_89eb25c392be_7.remit = .yes :=
  seen_iff check_89eb25c392be_7 e
example : tests check_89eb25c392be_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第十九条（节选）　县级以上地方人民政府野生动物保护主管部门根据野生动物及其栖息地调查、监测和评估情况，对种群数量明显超过环境容量的物种，按照国家规定实施种群调控。
分句明示机构与承办事项
-/
def check_03e2e02345c9_19 : Rule :=
  ⟨"县级以上地方人民政府野生动物保护主管部门", "根据野生动物及其栖息地调查、监测和评估情况，对种群数量明显超过环境容量的物种，按照国家规定实施种群调控", .responsible⟩
theorem rule_03e2e02345c9_19 (e : Evidence) :
    review check_03e2e02345c9_19 e = finding check_03e2e02345c9_19.role true ↔ e.sameCase = true ∧
    e.identity check_03e2e02345c9_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_03e2e02345c9_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_03e2e02345c9_19.office check_03e2e02345c9_19.remit = .yes :=
  seen_iff check_03e2e02345c9_19 e
example : tests check_03e2e02345c9_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第五条（节选）　县级以上人民政府管理专利工作的部门负责本行政区域内的专利保护工作。
分句明示机构与承办事项
-/
def check_f1f6318e690d_5 : Rule :=
  ⟨"县级以上人民政府管理专利工作的部门", "负责本行政区域内的专利保护工作", .responsible⟩
theorem rule_f1f6318e690d_5 (e : Evidence) :
    review check_f1f6318e690d_5 e = finding check_f1f6318e690d_5.role true ↔ e.sameCase = true ∧
    e.identity check_f1f6318e690d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f1f6318e690d_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f1f6318e690d_5.office check_f1f6318e690d_5.remit = .yes :=
  seen_iff check_f1f6318e690d_5 e
example : tests check_f1f6318e690d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第三条（节选）　全民健身活动遵循政府统筹、群众参与、社会支持、因地制宜和科学文明的原则。
分句明示机构与承办事项
-/
def check_b9927828a38e_3 : Rule :=
  ⟨"全民健身活动遵循政府", "统筹、群众参与、社会支持、因地制宜和科学文明的原则", .responsible⟩
theorem rule_b9927828a38e_3 (e : Evidence) :
    review check_b9927828a38e_3 e = finding check_b9927828a38e_3.role true ↔ e.sameCase = true ∧
    e.identity check_b9927828a38e_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b9927828a38e_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b9927828a38e_3.office check_b9927828a38e_3.remit = .yes :=
  seen_iff check_b9927828a38e_3 e
example : tests check_b9927828a38e_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第七十八条（节选）　县级以上地方人民政府中医药主管部门依据有关法律、法规规定，按照职能职责，对管辖范围内各类中医、中西医结合和民族医医疗机构进行审批、登记和监督管理。
分句明示机构与承办事项
-/
def check_c250768a7f1e_78 : Rule :=
  ⟨"县级以上地方人民政府中医药主管部门", "依据有关法律、法规规定，按照职能职责，对管辖范围内各类中医、中西医结合和民族医医疗机构进行审批、登记和监督管理", .responsible⟩
theorem rule_c250768a7f1e_78 (e : Evidence) :
    review check_c250768a7f1e_78 e = finding check_c250768a7f1e_78.role true ↔ e.sameCase = true ∧
    e.identity check_c250768a7f1e_78.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c250768a7f1e_78.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c250768a7f1e_78.office check_c250768a7f1e_78.remit = .yes :=
  seen_iff check_c250768a7f1e_78 e
example : tests check_c250768a7f1e_78 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第四条（节选）　县级以上地方人民政府领导本行政区域内的城乡环境综合治理工作，成立城乡环境综合治理办公室，组织协调本行政区域内城乡环境综合治理工作。
分句明示机构与承办事项
-/
def check_3b3cf57934b0_4 : Rule :=
  ⟨"县级以上地方人民政府", "领导本行政区域内的城乡环境综合治理工作，成立城乡环境综合治理办公室，组织协调本行政区域内城乡环境综合治理工作", .responsible⟩
theorem rule_3b3cf57934b0_4 (e : Evidence) :
    review check_3b3cf57934b0_4 e = finding check_3b3cf57934b0_4.role true ↔ e.sameCase = true ∧
    e.identity check_3b3cf57934b0_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3b3cf57934b0_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3b3cf57934b0_4.office check_3b3cf57934b0_4.remit = .yes :=
  seen_iff check_3b3cf57934b0_4 e
example : tests check_3b3cf57934b0_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第五十二条（节选）　县级以上地方人民政府相关部门按照职责要求对建设工程施工扬尘污染实施监督管理，将扬尘污染防治情况纳入建筑施工各方责任主体信用信息，并纳入资质等级、项目招投标管理。
分句明示机构与承办事项
-/
def check_f8489137bad8_52 : Rule :=
  ⟨"县级以上地方人民政府相关部门", "按照职责要求对建设工程施工扬尘污染实施监督管理，将扬尘污染防治情况纳入建筑施工各方责任主体信用信息，并纳入资质等级、项目招投标管理", .responsible⟩
theorem rule_f8489137bad8_52 (e : Evidence) :
    review check_f8489137bad8_52 e = finding check_f8489137bad8_52.role true ↔ e.sameCase = true ∧
    e.identity check_f8489137bad8_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f8489137bad8_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f8489137bad8_52.office check_f8489137bad8_52.remit = .yes :=
  seen_iff check_f8489137bad8_52 e
example : tests check_f8489137bad8_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第二十条（节选）　乡(镇)人民政府和森林经营单位建立的护林组织，在划定的保护责任区内组织巡护，制止破坏天然林资源的行为。
分句明示机构与承办事项
-/
def check_0b15e21c1158_20 : Rule :=
  ⟨"乡(镇)人民政府和森林经营单位", "建立的护林组织，在划定的保护责任区内组织巡护，制止破坏天然林资源的行为", .responsible⟩
theorem rule_0b15e21c1158_20 (e : Evidence) :
    review check_0b15e21c1158_20 e = finding check_0b15e21c1158_20.role true ↔ e.sameCase = true ∧
    e.identity check_0b15e21c1158_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0b15e21c1158_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0b15e21c1158_20.office check_0b15e21c1158_20.remit = .yes :=
  seen_iff check_0b15e21c1158_20 e
example : tests check_0b15e21c1158_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第十五条（节选）　县级以上地方人民政府及其教育、民政、卫生健康等部门和妇联等单位组织建立家庭教育指导服务专业队伍，加强对专业人员的培养，鼓励社会工作者、志愿者参与家庭教育指导服务工作，建立健全家庭教育培训制度。
分句明示机构与承办事项
-/
def check_d190300b76ac_15 : Rule :=
  ⟨"县级以上地方人民政府及其教育、民政、卫生健康等部门和妇联等单位组织", "建立家庭教育指导服务专业队伍，加强对专业人员的培养，鼓励社会工作者、志愿者参与家庭教育指导服务工作，建立健全家庭教育培训制度", .responsible⟩
theorem rule_d190300b76ac_15 (e : Evidence) :
    review check_d190300b76ac_15 e = finding check_d190300b76ac_15.role true ↔ e.sameCase = true ∧
    e.identity check_d190300b76ac_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d190300b76ac_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d190300b76ac_15.office check_d190300b76ac_15.remit = .yes :=
  seen_iff check_d190300b76ac_15 e
example : tests check_d190300b76ac_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第七条（节选）　工会组织依法维护工伤职工的合法权益，对用人单位的工伤保险工作实行监督。
分句明示机构与承办事项
-/
def check_0b3ea3538ae3_7 : Rule :=
  ⟨"工会组织", "依法维护工伤职工的合法权益，对用人单位的工伤保险工作实行监督", .responsible⟩
theorem rule_0b3ea3538ae3_7 (e : Evidence) :
    review check_0b3ea3538ae3_7 e = finding check_0b3ea3538ae3_7.role true ↔ e.sameCase = true ∧
    e.identity check_0b3ea3538ae3_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0b3ea3538ae3_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0b3ea3538ae3_7.office check_0b3ea3538ae3_7.remit = .yes :=
  seen_iff check_0b3ea3538ae3_7 e
example : tests check_0b3ea3538ae3_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第三十三条（节选）　建设工程质量监督机构依据法律、法规和技术标准、规范、规程，对工程勘察、设计、施工质量以及工程所用的建筑材料、设备、构配件、商品混凝土的质量进行监督检查。
分句明示机构与承办事项
-/
def check_c7d575a98049_33 : Rule :=
  ⟨"建设工程质量监督机构", "依据法律、法规和技术标准、规范、规程，对工程勘察、设计、施工质量以及工程所用的建筑材料、设备、构配件、商品混凝土的质量进行监督检查", .responsible⟩
theorem rule_c7d575a98049_33 (e : Evidence) :
    review check_c7d575a98049_33 e = finding check_c7d575a98049_33.role true ↔ e.sameCase = true ∧
    e.identity check_c7d575a98049_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c7d575a98049_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c7d575a98049_33.office check_c7d575a98049_33.remit = .yes :=
  seen_iff check_c7d575a98049_33 e
example : tests check_c7d575a98049_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b48dae05181
原文节选
第二十三条（节选）　县（市、区）人民政府征兵办公室根据上级赋予的征兵任务并结合本行政区域内预定征集的应征公民体质情况，确定送检人数。
分句明示机构与承办事项
-/
def check_426e0aff018a_23 : Rule :=
  ⟨"县（市、区）人民政府征兵办公室", "根据上级赋予的征兵任务并结合本行政区域内预定征集的应征公民体质情况，确定送检人数", .responsible⟩
theorem rule_426e0aff018a_23 (e : Evidence) :
    review check_426e0aff018a_23 e = finding check_426e0aff018a_23.role true ↔ e.sameCase = true ∧
    e.identity check_426e0aff018a_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_426e0aff018a_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_426e0aff018a_23.office check_426e0aff018a_23.remit = .yes :=
  seen_iff check_426e0aff018a_23 e
example : tests check_426e0aff018a_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文节选
第二十九条（节选）　县级以上地方人民政府对本级政务服务部门和下级人民政府政务服务工作进行监督，实行政务服务的绩效管理、目标考核和责任追究制度。
分句明示机构与承办事项
-/
def check_30b9508c6962_29 : Rule :=
  ⟨"县级以上地方人民政府", "对本级政务服务部门和下级人民政府政务服务工作进行监督，实行政务服务的绩效管理、目标考核和责任追究制度", .responsible⟩
theorem rule_30b9508c6962_29 (e : Evidence) :
    review check_30b9508c6962_29 e = finding check_30b9508c6962_29.role true ↔ e.sameCase = true ∧
    e.identity check_30b9508c6962_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_30b9508c6962_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_30b9508c6962_29.office check_30b9508c6962_29.remit = .yes :=
  seen_iff check_30b9508c6962_29 e
example : tests check_30b9508c6962_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第二十二条（节选）　县级以上地方人民政府卫生行政主管部门负责对村镇供水卫生情况定期进行监督检测。
分句明示机构与承办事项
-/
def check_1bf635de57c3_22 : Rule :=
  ⟨"县级以上地方人民政府卫生行政主管部门", "负责对村镇供水卫生情况定期进行监督检测", .responsible⟩
theorem rule_1bf635de57c3_22 (e : Evidence) :
    review check_1bf635de57c3_22 e = finding check_1bf635de57c3_22.role true ↔ e.sameCase = true ∧
    e.identity check_1bf635de57c3_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bf635de57c3_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bf635de57c3_22.office check_1bf635de57c3_22.remit = .yes :=
  seen_iff check_1bf635de57c3_22 e
example : tests check_1bf635de57c3_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第六条（节选）　县级以上地方人民政府林业行政主管部门负责本行政区域内森林防火的监督和管理工作，承担本级人民政府森林防火指挥机构的日常工作。
分句明示机构与承办事项
-/
def check_b96fa3783d71_6 : Rule :=
  ⟨"县级以上地方人民政府林业行政主管部门", "负责本行政区域内森林防火的监督和管理工作，承担本级人民政府森林防火指挥机构的日常工作", .responsible⟩
theorem rule_b96fa3783d71_6 (e : Evidence) :
    review check_b96fa3783d71_6 e = finding check_b96fa3783d71_6.role true ↔ e.sameCase = true ∧
    e.identity check_b96fa3783d71_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b96fa3783d71_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b96fa3783d71_6.office check_b96fa3783d71_6.remit = .yes :=
  seen_iff check_b96fa3783d71_6 e
example : tests check_b96fa3783d71_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第四条（节选）　地方各级人民政府负责本行政区域内的消防工作，将消防工作纳入国民经济和社会发展计划，保障消防工作与经济社会发展相适应。
分句明示机构与承办事项
-/
def check_f0d06874fe7c_4 : Rule :=
  ⟨"地方各级人民政府", "负责本行政区域内的消防工作，将消防工作纳入国民经济和社会发展计划，保障消防工作与经济社会发展相适应", .responsible⟩
theorem rule_f0d06874fe7c_4 (e : Evidence) :
    review check_f0d06874fe7c_4 e = finding check_f0d06874fe7c_4.role true ↔ e.sameCase = true ∧
    e.identity check_f0d06874fe7c_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f0d06874fe7c_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f0d06874fe7c_4.office check_f0d06874fe7c_4.remit = .yes :=
  seen_iff check_f0d06874fe7c_4 e
example : tests check_f0d06874fe7c_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d118355652b
原文节选
第五条（节选）　省国家安全机关负责指导、监督全省涉及国家安全事项的建设项目管理工作。
分句明示机构与承办事项
-/
def check_728a3ac85c09_5 : Rule :=
  ⟨"省国家安全机关", "负责指导、监督全省涉及国家安全事项的建设项目管理工作", .responsible⟩
theorem rule_728a3ac85c09_5 (e : Evidence) :
    review check_728a3ac85c09_5 e = finding check_728a3ac85c09_5.role true ↔ e.sameCase = true ∧
    e.identity check_728a3ac85c09_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_728a3ac85c09_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_728a3ac85c09_5.office check_728a3ac85c09_5.remit = .yes :=
  seen_iff check_728a3ac85c09_5 e
example : tests check_728a3ac85c09_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第十条（节选）　人民法院建立诉讼与非诉讼对接平台，依法开展纠纷化解引导、调解和司法确认等工作，对人民调解、行政调解以及其他调解进行业务指导。
分句明示机构与承办事项
-/
def check_626c251a338b_10 : Rule :=
  ⟨"人民法院", "建立诉讼与非诉讼对接平台，依法开展纠纷化解引导、调解和司法确认等工作，对人民调解、行政调解以及其他调解进行业务指导", .responsible⟩
theorem rule_626c251a338b_10 (e : Evidence) :
    review check_626c251a338b_10 e = finding check_626c251a338b_10.role true ↔ e.sameCase = true ∧
    e.identity check_626c251a338b_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_626c251a338b_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_626c251a338b_10.office check_626c251a338b_10.remit = .yes :=
  seen_iff check_626c251a338b_10 e
example : tests check_626c251a338b_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第三十四条（节选）　人民调解组织依法调解民间纠纷；
分句明示机构与承办事项
-/
def check_626c251a338b_34 : Rule :=
  ⟨"人民调解组织", "依法调解民间纠纷", .responsible⟩
theorem rule_626c251a338b_34 (e : Evidence) :
    review check_626c251a338b_34 e = finding check_626c251a338b_34.role true ↔ e.sameCase = true ∧
    e.identity check_626c251a338b_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_626c251a338b_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_626c251a338b_34.office check_626c251a338b_34.remit = .yes :=
  seen_iff check_626c251a338b_34 e
example : tests check_626c251a338b_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省群众义务消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288450803c7a
原文节选
第五条（节选）　全省机关、团体、企业、事业单位根据实际需要，设立义务消防队或义务消防员。
分句明示机构与承办事项
-/
def check_98b3c83a6de2_5 : Rule :=
  ⟨"全省机关、团体、企业、事业单位", "根据实际需要，设立义务消防队或义务消防员", .responsible⟩
theorem rule_98b3c83a6de2_5 (e : Evidence) :
    review check_98b3c83a6de2_5 e = finding check_98b3c83a6de2_5.role true ↔ e.sameCase = true ∧
    e.identity check_98b3c83a6de2_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_98b3c83a6de2_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_98b3c83a6de2_5.office check_98b3c83a6de2_5.remit = .yes :=
  seen_iff check_98b3c83a6de2_5 e
example : tests check_98b3c83a6de2_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第五条（节选）　职业教育实行政府统筹、分级管理、行业指导、校企合作、社会参与。
分句明示机构与承办事项
-/
def check_3198c03cb11b_5 : Rule :=
  ⟨"职业教育实行政府", "统筹、分级管理、行业指导、校企合作、社会参与", .responsible⟩
theorem rule_3198c03cb11b_5 (e : Evidence) :
    review check_3198c03cb11b_5 e = finding check_3198c03cb11b_5.role true ↔ e.sameCase = true ∧
    e.identity check_3198c03cb11b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3198c03cb11b_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3198c03cb11b_5.office check_3198c03cb11b_5.remit = .yes :=
  seen_iff check_3198c03cb11b_5 e
example : tests check_3198c03cb11b_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第四条（节选）　县级以上地方人民代表大会审查本级总预算草案和本级总预算执行情况的报告；
分句明示机构与承办事项
-/
def check_d224da2c6165_4 : Rule :=
  ⟨"县级以上地方人民代表大会", "审查本级总预算草案和本级总预算执行情况的报告", .responsible⟩
theorem rule_d224da2c6165_4 (e : Evidence) :
    review check_d224da2c6165_4 e = finding check_d224da2c6165_4.role true ↔ e.sameCase = true ∧
    e.identity check_d224da2c6165_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d224da2c6165_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d224da2c6165_4.office check_d224da2c6165_4.remit = .yes :=
  seen_iff check_d224da2c6165_4 e
example : tests check_d224da2c6165_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第四条（节选）　省人民政府公安机关负责全省高速公路交通安全和治安管理工作，所属交通管理部门按照职责和本条例规定，具体负责高速公路的交通秩序维护、交通安全违法行为查处、交通事故处理和交通安全宣传教育等工作。
分句明示机构与承办事项
-/
def check_e5669cdbddaf_4 : Rule :=
  ⟨"省人民政府公安机关", "负责全省高速公路交通安全和治安管理工作，所属交通管理部门按照职责和本条例规定，具体负责高速公路的交通秩序维护、交通安全违法行为查处、交通事故处理和交通安全宣传教育等工作", .responsible⟩
theorem rule_e5669cdbddaf_4 (e : Evidence) :
    review check_e5669cdbddaf_4 e = finding check_e5669cdbddaf_4.role true ↔ e.sameCase = true ∧
    e.identity check_e5669cdbddaf_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e5669cdbddaf_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e5669cdbddaf_4.office check_e5669cdbddaf_4.remit = .yes :=
  seen_iff check_e5669cdbddaf_4 e
example : tests check_e5669cdbddaf_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
