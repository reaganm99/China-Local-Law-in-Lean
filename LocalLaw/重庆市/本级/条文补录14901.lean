import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《重庆市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647f8d0e71540
原文节选
第二十九条（节选）　车站、机场、学校、医院等单位应当采取合理措施，协助公安机关维护周边道路交通秩序。
明示主体的整句履行义务
-/
def check_6771ebc2688f_29 : Rule :=
  ⟨"车站、机场、学校、医院等单位", "车站、机场、学校、医院等单位", "", "采取合理措施，协助公安机关维护周边道路交通秩序", .duty⟩
theorem rule_6771ebc2688f_29 (e : Evidence) :
    review check_6771ebc2688f_29 e = outcome check_6771ebc2688f_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_6771ebc2688f_29.context = .yes ∧ e.party check_6771ebc2688f_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6771ebc2688f_29.action = .yes ∧ qualification check_6771ebc2688f_29 e = .yes :=
  review_iff check_6771ebc2688f_29 e
example : tests check_6771ebc2688f_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175549c5e5021f4
原文节选
第七条（节选）　国家机关、企业事业单位、社会团体和其他社会组织应当将公共场所控制吸烟工作纳入本单位日常管理，制止违反本条例的吸烟行为。
明示主体的整句履行义务
-/
def check_7f803890da3c_7 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体和其他社会组织", "国家机关、企业事业单位、社会团体和其他社会组织", "", "将公共场所控制吸烟工作纳入本单位日常管理，制止违反本条例的吸烟行为", .duty⟩
theorem rule_7f803890da3c_7 (e : Evidence) :
    review check_7f803890da3c_7 e = outcome check_7f803890da3c_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f803890da3c_7.context = .yes ∧ e.party check_7f803890da3c_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f803890da3c_7.action = .yes ∧ qualification check_7f803890da3c_7 e = .yes :=
  review_iff check_7f803890da3c_7 e
example : tests check_7f803890da3c_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第五条（节选）　市、区县（自治县）人民政府应当科学规划、合理布局，按照公平、公开、公正原则，鼓励社会资本举办医疗机构，引导社会资本直接投向资源稀缺及满足多元需求服务领域，优先支持举办非营利性医疗机构。
明示主体的整句履行义务
-/
def check_7f757487f8e1_5 : Rule :=
  ⟨"市、区县（自治县）人民政府", "市、区县（自治县）人民政府", "", "科学规划、合理布局，按照公平、公开、公正原则，鼓励社会资本举办医疗机构，引导社会资本直接投向资源稀缺及满足多元需求服务领域，优先支持举办非营利性医疗机构", .duty⟩
theorem rule_7f757487f8e1_5 (e : Evidence) :
    review check_7f757487f8e1_5 e = outcome check_7f757487f8e1_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f757487f8e1_5.context = .yes ∧ e.party check_7f757487f8e1_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f757487f8e1_5.action = .yes ∧ qualification check_7f757487f8e1_5 e = .yes :=
  review_iff check_7f757487f8e1_5 e
example : tests check_7f757487f8e1_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第九条（节选）　市、区县（自治县）卫生健康主管部门应当于每年三月底之前公布上一年度医疗机构设置规划的实施情况。
明示主体的整句履行义务
-/
def check_7f757487f8e1_9 : Rule :=
  ⟨"市、区县（自治县）卫生健康主管部门", "市、区县（自治县）卫生健康主管部门", "", "于每年三月底之前公布上一年度医疗机构设置规划的实施情况", .duty⟩
theorem rule_7f757487f8e1_9 (e : Evidence) :
    review check_7f757487f8e1_9 e = outcome check_7f757487f8e1_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f757487f8e1_9.context = .yes ∧ e.party check_7f757487f8e1_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f757487f8e1_9.action = .yes ∧ qualification check_7f757487f8e1_9 e = .yes :=
  review_iff check_7f757487f8e1_9 e
example : tests check_7f757487f8e1_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d50795f050f
原文节选
第五十条（节选）　市、区县（自治县）卫生健康主管部门应当按照有关医疗机构评审办法和标准，对医疗机构的执业活动进行综合评价，促进医疗机构提高技术水平、服务质量和管理能力。
明示主体的整句履行义务
-/
def check_7f757487f8e1_50 : Rule :=
  ⟨"市、区县（自治县）卫生健康主管部门", "市、区县（自治县）卫生健康主管部门", "", "按照有关医疗机构评审办法和标准，对医疗机构的执业活动进行综合评价，促进医疗机构提高技术水平、服务质量和管理能力", .duty⟩
theorem rule_7f757487f8e1_50 (e : Evidence) :
    review check_7f757487f8e1_50 e = outcome check_7f757487f8e1_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f757487f8e1_50.context = .yes ∧ e.party check_7f757487f8e1_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f757487f8e1_50.action = .yes ∧ qualification check_7f757487f8e1_50 e = .yes :=
  review_iff check_7f757487f8e1_50 e
example : tests check_7f757487f8e1_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第四十八条（节选）　市发展改革、财政、城乡建设、民政、国土房管、城乡规划、文物、移民、民族宗教、国资、旅游、环境保护、消防等部门和单位应当根据国家有关规定和本市实际情况，制定和完善与历史文化名城、名镇、名村、街区，传统风貌区，历史建筑和传统风貌建筑保护相关的资金筹集、房屋修缮、土地管理、历史资源利用、消防设计等方面的配套政策或者技术标准。
明示主体的整句履行义务
-/
def check_ddf2fb5a196c_48 : Rule :=
  ⟨"市发展改革、财政、城乡建设、民政、国土房管、城乡规划、文物、移民、民族宗教、国资、旅游、环境保护、消防等部门和单位", "市发展改革、财政、城乡建设、民政、国土房管、城乡规划、文物、移民、民族宗教、国资、旅游、环境保护、消防等部门和单位", "", "根据国家有关规定和本市实际情况，制定和完善与历史文化名城、名镇、名村、街区，传统风貌区，历史建筑和传统风貌建筑保护相关的资金筹集、房屋修缮、土地管理、历史资源利用、消防设计等方面的配套政策或者技术标准", .duty⟩
theorem rule_ddf2fb5a196c_48 (e : Evidence) :
    review check_ddf2fb5a196c_48 e = outcome check_ddf2fb5a196c_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_ddf2fb5a196c_48.context = .yes ∧ e.party check_ddf2fb5a196c_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ddf2fb5a196c_48.action = .yes ∧ qualification check_ddf2fb5a196c_48 e = .yes :=
  review_iff check_ddf2fb5a196c_48 e
example : tests check_ddf2fb5a196c_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第四十二条（节选）　管线建设单位和管线权属、管理单位应当结合管线建设和管线更新改造，按照国家标准和有关规定同步安装智能感知设备，对运行情况实行动态感知和监测，相关数据接入本行业专业信息系统。
明示主体的整句履行义务
-/
def check_7b5d1b11c9b6_42 : Rule :=
  ⟨"管线建设单位和管线权属、管理单位", "管线建设单位和管线权属、管理单位", "", "结合管线建设和管线更新改造，按照国家标准和有关规定同步安装智能感知设备，对运行情况实行动态感知和监测，相关数据接入本行业专业信息系统", .duty⟩
theorem rule_7b5d1b11c9b6_42 (e : Evidence) :
    review check_7b5d1b11c9b6_42 e = outcome check_7b5d1b11c9b6_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_7b5d1b11c9b6_42.context = .yes ∧ e.party check_7b5d1b11c9b6_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7b5d1b11c9b6_42.action = .yes ∧ qualification check_7b5d1b11c9b6_42 e = .yes :=
  review_iff check_7b5d1b11c9b6_42 e
example : tests check_7b5d1b11c9b6_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第六十六条（节选）　负有安全生产监督管理职责的部门可以依照《中华人民共和国行政处罚法》的规定，在其法定权限内书面委托符合法定条件的组织实施行政处罚。
明示主体的整句选择办理
-/
def check_a76a38920ba6_66 : Rule :=
  ⟨"负有安全生产监督管理职责的部门", "负有安全生产监督管理职责的部门", "", "依照《中华人民共和国行政处罚法》的规定，在其法定权限内书面委托符合法定条件的组织实施行政处罚", .choice⟩
theorem rule_a76a38920ba6_66 (e : Evidence) :
    review check_a76a38920ba6_66 e = outcome check_a76a38920ba6_66.mode true ↔ e.sameEvent = true ∧
    e.applies check_a76a38920ba6_66.context = .yes ∧ e.party check_a76a38920ba6_66.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a76a38920ba6_66.action = .yes ∧ qualification check_a76a38920ba6_66 e = .yes :=
  review_iff check_a76a38920ba6_66 e
example : tests check_a76a38920ba6_66 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第四十一条（节选）　市级平安建设统筹协调机构以及公安、司法行政、应急管理、消防救援、网信等部门应当推进犯罪预防、矛盾纠纷排查化解、安全生产和防灾减灾救灾、安全监管、网络舆情等重点领域基于数字平安综合场景的应用建设，增强风险隐患的预测、预警、预防能力。
明示主体的整句履行义务
-/
def check_0efdf1de99bd_41 : Rule :=
  ⟨"市级平安建设统筹协调机构以及公安、司法行政、应急管理、消防救援、网信等部门", "市级平安建设统筹协调机构以及公安、司法行政、应急管理、消防救援、网信等部门", "", "推进犯罪预防、矛盾纠纷排查化解、安全生产和防灾减灾救灾、安全监管、网络舆情等重点领域基于数字平安综合场景的应用建设，增强风险隐患的预测、预警、预防能力", .duty⟩
theorem rule_0efdf1de99bd_41 (e : Evidence) :
    review check_0efdf1de99bd_41 e = outcome check_0efdf1de99bd_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_0efdf1de99bd_41.context = .yes ∧ e.party check_0efdf1de99bd_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0efdf1de99bd_41.action = .yes ∧ qualification check_0efdf1de99bd_41 e = .yes :=
  review_iff check_0efdf1de99bd_41 e
example : tests check_0efdf1de99bd_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市惩治拐卖妇女儿童条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128752c7b3313
原文节选
第五条（节选）　公安机关、检察机关、审判机关、司法行政机关必须严格履行各自的法定职责，依法惩治拐卖妇女、儿童的违法犯罪行为，保护被拐卖的妇女、儿童的人身权利。
明示主体的整句履行义务
-/
def check_bf225a005086_5 : Rule :=
  ⟨"公安机关、检察机关、审判机关、司法行政机关", "公安机关、检察机关、审判机关、司法行政机关", "", "严格履行各自的法定职责，依法惩治拐卖妇女、儿童的违法犯罪行为，保护被拐卖的妇女、儿童的人身权利", .duty⟩
theorem rule_bf225a005086_5 (e : Evidence) :
    review check_bf225a005086_5 e = outcome check_bf225a005086_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf225a005086_5.context = .yes ∧ e.party check_bf225a005086_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf225a005086_5.action = .yes ∧ qualification check_bf225a005086_5 e = .yes :=
  review_iff check_bf225a005086_5 e
example : tests check_bf225a005086_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第四十一条（节选）　市、区县（自治县）人民政府及有关部门应当提升超大城市现代化治理水平，加强一体化智能化公共数据平台、数字化城市运行和治理中心建设，健全感知预警、决策处置、监督评价、复盘改进等工作体系，推进重点领域数字化应用建设和使用，实现城市运行态势监测、公共资源配置、宏观决策、统一指挥调度和事件分拨处置数字化。
明示主体的整句履行义务
-/
def check_99ba332f51f2_41 : Rule :=
  ⟨"市、区县（自治县）人民政府及有关部门", "市、区县（自治县）人民政府及有关部门", "", "提升超大城市现代化治理水平，加强一体化智能化公共数据平台、数字化城市运行和治理中心建设，健全感知预警、决策处置、监督评价、复盘改进等工作体系，推进重点领域数字化应用建设和使用，实现城市运行态势监测、公共资源配置、宏观决策、统一指挥调度和事件分拨处置数字化", .duty⟩
theorem rule_99ba332f51f2_41 (e : Evidence) :
    review check_99ba332f51f2_41 e = outcome check_99ba332f51f2_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_99ba332f51f2_41.context = .yes ∧ e.party check_99ba332f51f2_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99ba332f51f2_41.action = .yes ∧ qualification check_99ba332f51f2_41 e = .yes :=
  review_iff check_99ba332f51f2_41 e
example : tests check_99ba332f51f2_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第三十三条（节选）　水上交通安全事故船舶、浮动设施的所有人或者经营人应当在事故发生后二十四小时内向事故发生地海事管理机构提交事故报告书和有关资料。
明示主体的整句履行义务
-/
def check_9ab1719119f5_33 : Rule :=
  ⟨"水上交通安全事故船舶、浮动设施的所有人或者经营人", "水上交通安全事故船舶、浮动设施的所有人或者经营人", "", "在事故发生后二十四小时内向事故发生地海事管理机构提交事故报告书和有关资料", .duty⟩
theorem rule_9ab1719119f5_33 (e : Evidence) :
    review check_9ab1719119f5_33 e = outcome check_9ab1719119f5_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ab1719119f5_33.context = .yes ∧ e.party check_9ab1719119f5_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ab1719119f5_33.action = .yes ∧ qualification check_9ab1719119f5_33 e = .yes :=
  review_iff check_9ab1719119f5_33 e
example : tests check_9ab1719119f5_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第三条（节选）　市、区县（自治县）人民政府应当加强对本行政区域内水域治安管理工作的领导，及时研究解决水域治安管理重大问题，督促和指导有关部门、单位开展水域治安综合治理，将水域治安管理工作所需经费纳入本级财政预算。
明示主体的整句履行义务
-/
def check_52985f94780a_3 : Rule :=
  ⟨"市、区县（自治县）人民政府", "市、区县（自治县）人民政府", "", "加强对本行政区域内水域治安管理工作的领导，及时研究解决水域治安管理重大问题，督促和指导有关部门、单位开展水域治安综合治理，将水域治安管理工作所需经费纳入本级财政预算", .duty⟩
theorem rule_52985f94780a_3 (e : Evidence) :
    review check_52985f94780a_3 e = outcome check_52985f94780a_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_52985f94780a_3.context = .yes ∧ e.party check_52985f94780a_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52985f94780a_3.action = .yes ∧ qualification check_52985f94780a_3 e = .yes :=
  review_iff check_52985f94780a_3 e
example : tests check_52985f94780a_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市水域治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcd012b83157
原文节选
第十七条（节选）　市、区县（自治县）人民政府应当依托科技和信息化手段，健全完善水域智能设施设备，提高水域治安管理信息化水平。
明示主体的整句履行义务
-/
def check_52985f94780a_17 : Rule :=
  ⟨"市、区县（自治县）人民政府", "市、区县（自治县）人民政府", "", "依托科技和信息化手段，健全完善水域智能设施设备，提高水域治安管理信息化水平", .duty⟩
theorem rule_52985f94780a_17 (e : Evidence) :
    review check_52985f94780a_17 e = outcome check_52985f94780a_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_52985f94780a_17.context = .yes ∧ e.party check_52985f94780a_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_52985f94780a_17.action = .yes ∧ qualification check_52985f94780a_17 e = .yes :=
  review_iff check_52985f94780a_17 e
example : tests check_52985f94780a_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b20616af124e
原文节选
第八条（节选）　市、区县（自治县）司法行政部门应当会同人民法院、人民检察院、公安机关以及政府其他有关部门、群团组织、事业单位、社会组织，建立联席会议制度，研究解决有关法律援助制度建设、特殊困难人员法律援助服务等问题。
明示主体的整句履行义务
-/
def check_f6e3715d753a_8 : Rule :=
  ⟨"市、区县（自治县）司法行政部门", "市、区县（自治县）司法行政部门", "", "会同人民法院、人民检察院、公安机关以及政府其他有关部门、群团组织、事业单位、社会组织，建立联席会议制度，研究解决有关法律援助制度建设、特殊困难人员法律援助服务等问题", .duty⟩
theorem rule_f6e3715d753a_8 (e : Evidence) :
    review check_f6e3715d753a_8 e = outcome check_f6e3715d753a_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_f6e3715d753a_8.context = .yes ∧ e.party check_f6e3715d753a_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f6e3715d753a_8.action = .yes ∧ qualification check_f6e3715d753a_8 e = .yes :=
  review_iff check_f6e3715d753a_8 e
example : tests check_f6e3715d753a_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第五十二条（节选）　单位可以根据需要，建立志愿消防队或者微型消防站。
明示主体的整句选择办理
-/
def check_e044c29a15fc_52 : Rule :=
  ⟨"单位", "单位", "", "根据需要，建立志愿消防队或者微型消防站", .choice⟩
theorem rule_e044c29a15fc_52 (e : Evidence) :
    review check_e044c29a15fc_52 e = outcome check_e044c29a15fc_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_e044c29a15fc_52.context = .yes ∧ e.party check_e044c29a15fc_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e044c29a15fc_52.action = .yes ∧ qualification check_e044c29a15fc_52 e = .yes :=
  review_iff check_e044c29a15fc_52 e
example : tests check_e044c29a15fc_52 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《重庆市电动自行车充换电设施安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960fa3e55e3807
原文节选
第八条（节选）　市住房城乡建设部门应当会同消防救援、规划自然资源、城市管理等部门，制定电动自行车充换电设施建设技术规范并向社会公布，指导电动自行车充换电设施的设置。
明示主体的整句履行义务
-/
def check_f728c9b64678_8 : Rule :=
  ⟨"市住房城乡建设部门", "市住房城乡建设部门", "", "会同消防救援、规划自然资源、城市管理等部门，制定电动自行车充换电设施建设技术规范并向社会公布，指导电动自行车充换电设施的设置", .duty⟩
theorem rule_f728c9b64678_8 (e : Evidence) :
    review check_f728c9b64678_8 e = outcome check_f728c9b64678_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_f728c9b64678_8.context = .yes ∧ e.party check_f728c9b64678_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f728c9b64678_8.action = .yes ∧ qualification check_f728c9b64678_8 e = .yes :=
  review_iff check_f728c9b64678_8 e
example : tests check_f728c9b64678_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751ed49d5ad5
原文节选
第三十条（节选）　市、区县（自治县）农业农村、林业主管部门应当加强种子执法，强化与市场监管、公安等部门的信息共享、线索通报、办案协作，依法打击生产经营假、劣种子和非法转基因种子等违法行为，维护种子使用者、生产经营者的合法权益。
明示主体的整句履行义务
-/
def check_a6e075c21a58_30 : Rule :=
  ⟨"市、区县（自治县）农业农村、林业主管部门", "市、区县（自治县）农业农村、林业主管部门", "", "加强种子执法，强化与市场监管、公安等部门的信息共享、线索通报、办案协作，依法打击生产经营假、劣种子和非法转基因种子等违法行为，维护种子使用者、生产经营者的合法权益", .duty⟩
theorem rule_a6e075c21a58_30 (e : Evidence) :
    review check_a6e075c21a58_30 e = outcome check_a6e075c21a58_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6e075c21a58_30.context = .yes ∧ e.party check_a6e075c21a58_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6e075c21a58_30.action = .yes ∧ qualification check_a6e075c21a58_30 e = .yes :=
  review_iff check_a6e075c21a58_30 e
example : tests check_a6e075c21a58_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818435d58f0
原文节选
第二十三条（节选）　国土资源、环境保护、医疗卫生、人口和计划生育、移民、气象、地震、文物、旅游、安全、司法等机关、事业单位应当结合各自的工作开展科普活动。
明示主体的整句履行义务
-/
def check_2d5068a3b091_23 : Rule :=
  ⟨"国土资源、环境保护、医疗卫生、人口和计划生育、移民、气象、地震、文物、旅游、安全、司法等机关、事业单位", "国土资源、环境保护、医疗卫生、人口和计划生育、移民、气象、地震、文物、旅游、安全、司法等机关、事业单位", "", "结合各自的工作开展科普活动", .duty⟩
theorem rule_2d5068a3b091_23 (e : Evidence) :
    review check_2d5068a3b091_23 e = outcome check_2d5068a3b091_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d5068a3b091_23.context = .yes ∧ e.party check_2d5068a3b091_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d5068a3b091_23.action = .yes ∧ qualification check_2d5068a3b091_23 e = .yes :=
  review_iff check_2d5068a3b091_23 e
example : tests check_2d5068a3b091_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第三十三条（节选）　公安、交通运输、应急管理等部门应当按照国家和本市规定，对执行抢险救灾任务的车辆做好免费优先通行服务保障工作。
明示主体的整句履行义务
-/
def check_423c1931157d_33 : Rule :=
  ⟨"公安、交通运输、应急管理等部门", "公安、交通运输、应急管理等部门", "", "按照国家和本市规定，对执行抢险救灾任务的车辆做好免费优先通行服务保障工作", .duty⟩
theorem rule_423c1931157d_33 (e : Evidence) :
    review check_423c1931157d_33 e = outcome check_423c1931157d_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_423c1931157d_33.context = .yes ∧ e.party check_423c1931157d_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_423c1931157d_33.action = .yes ∧ qualification check_423c1931157d_33 e = .yes :=
  review_iff check_423c1931157d_33 e
example : tests check_423c1931157d_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ce6725550a38
原文节选
第三十二条（节选）　市公安机关应当依法设置实施强制医疗、临时的保护性约束措施的专门场所，或者会同市检察院、市高法院、市卫生健康委等依托相关精神卫生医疗机构作为实施强制医疗、临时的保护性约束措施的专门场所。
明示主体的整句履行义务
-/
def check_a2c7177e9fd0_32 : Rule :=
  ⟨"市公安机关", "市公安机关", "", "依法设置实施强制医疗、临时的保护性约束措施的专门场所，或者会同市检察院、市高法院、市卫生健康委等依托相关精神卫生医疗机构作为实施强制医疗、临时的保护性约束措施的专门场所", .duty⟩
theorem rule_a2c7177e9fd0_32 (e : Evidence) :
    review check_a2c7177e9fd0_32 e = outcome check_a2c7177e9fd0_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_a2c7177e9fd0_32.context = .yes ∧ e.party check_a2c7177e9fd0_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a2c7177e9fd0_32.action = .yes ∧ qualification check_a2c7177e9fd0_32 e = .yes :=
  review_iff check_a2c7177e9fd0_32 e
example : tests check_a2c7177e9fd0_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第九条（节选）　应急管理、水利、规划自然资源、住房城乡建设、林业、地震等部门应当对下一级人民政府的应急预案编制工作给予指导。
明示主体的整句履行义务
-/
def check_7204e72cd1df_9 : Rule :=
  ⟨"应急管理、水利、规划自然资源、住房城乡建设、林业、地震等部门", "应急管理、水利、规划自然资源、住房城乡建设、林业、地震等部门", "", "对下一级人民政府的应急预案编制工作给予指导", .duty⟩
theorem rule_7204e72cd1df_9 (e : Evidence) :
    review check_7204e72cd1df_9 e = outcome check_7204e72cd1df_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_7204e72cd1df_9.context = .yes ∧ e.party check_7204e72cd1df_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7204e72cd1df_9.action = .yes ∧ qualification check_7204e72cd1df_9 e = .yes :=
  review_iff check_7204e72cd1df_9 e
example : tests check_7204e72cd1df_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第三十九条（节选）　市、区县（自治县）交通主管部门应当与毗邻省、市（自治州）、县（自治县）交通主管部门建立航道突发事件应急协调联动机制，出现拥堵和应急情况时统筹采取措施，保障船舶安全有序通行。
明示主体的整句履行义务
-/
def check_01b1d183b832_39 : Rule :=
  ⟨"市、区县（自治县）交通主管部门", "市、区县（自治县）交通主管部门", "", "与毗邻省、市（自治州）、县（自治县）交通主管部门建立航道突发事件应急协调联动机制，出现拥堵和应急情况时统筹采取措施，保障船舶安全有序通行", .duty⟩
theorem rule_01b1d183b832_39 (e : Evidence) :
    review check_01b1d183b832_39 e = outcome check_01b1d183b832_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_01b1d183b832_39.context = .yes ∧ e.party check_01b1d183b832_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01b1d183b832_39.action = .yes ∧ qualification check_01b1d183b832_39 e = .yes :=
  review_iff check_01b1d183b832_39 e
example : tests check_01b1d183b832_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第四十一条（节选）　铁路沿线区县（自治县）人民政府应当根据需要启动应急协调机制，组织铁路安全监管、应急管理、公安、城市管理等部门和公共交通、环境卫生等单位，共同做好综合治理、交通疏解、突发事件应急处置等工作，保障铁路运输安全畅通。
明示主体的整句履行义务
-/
def check_a86ce9b2de09_41 : Rule :=
  ⟨"铁路沿线区县（自治县）人民政府", "铁路沿线区县（自治县）人民政府", "", "根据需要启动应急协调机制，组织铁路安全监管、应急管理、公安、城市管理等部门和公共交通、环境卫生等单位，共同做好综合治理、交通疏解、突发事件应急处置等工作，保障铁路运输安全畅通", .duty⟩
theorem rule_a86ce9b2de09_41 (e : Evidence) :
    review check_a86ce9b2de09_41 e = outcome check_a86ce9b2de09_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_a86ce9b2de09_41.context = .yes ∧ e.party check_a86ce9b2de09_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a86ce9b2de09_41.action = .yes ∧ qualification check_a86ce9b2de09_41 e = .yes :=
  review_iff check_a86ce9b2de09_41 e
example : tests check_a86ce9b2de09_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市防汛抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3ad8247fbb
原文节选
第四十一条（节选）　市、区县（自治县）人民政府防汛抗旱指挥机构应当组建和管理防汛抗旱抢险服务队伍，建立防汛抗旱抢险救灾专家库，组织开展防汛抗旱培训和应急演练。
明示主体的整句履行义务
-/
def check_fc6ab9ce9327_41 : Rule :=
  ⟨"市、区县（自治县）人民政府防汛抗旱指挥机构", "市、区县（自治县）人民政府防汛抗旱指挥机构", "", "组建和管理防汛抗旱抢险服务队伍，建立防汛抗旱抢险救灾专家库，组织开展防汛抗旱培训和应急演练", .duty⟩
theorem rule_fc6ab9ce9327_41 (e : Evidence) :
    review check_fc6ab9ce9327_41 e = outcome check_fc6ab9ce9327_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_fc6ab9ce9327_41.context = .yes ∧ e.party check_fc6ab9ce9327_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fc6ab9ce9327_41.action = .yes ∧ qualification check_fc6ab9ce9327_41 e = .yes :=
  review_iff check_fc6ab9ce9327_41 e
example : tests check_fc6ab9ce9327_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第三十九条（节选）　教育、公安、司法行政、人力资源和社会保障等有关部门应当会同专门学校建立离校未成年人帮教对接机制，与共产主义青年团和妇女联合会等人民团体、社会组织进行对接，为有需要的离校未成年人提供社会帮教。
明示主体的整句履行义务
-/
def check_da9d7d22325c_39 : Rule :=
  ⟨"教育、公安、司法行政、人力资源和社会保障等有关部门", "教育、公安、司法行政、人力资源和社会保障等有关部门", "", "会同专门学校建立离校未成年人帮教对接机制，与共产主义青年团和妇女联合会等人民团体、社会组织进行对接，为有需要的离校未成年人提供社会帮教", .duty⟩
theorem rule_da9d7d22325c_39 (e : Evidence) :
    review check_da9d7d22325c_39 e = outcome check_da9d7d22325c_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_da9d7d22325c_39.context = .yes ∧ e.party check_da9d7d22325c_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da9d7d22325c_39.action = .yes ∧ qualification check_da9d7d22325c_39 e = .yes :=
  review_iff check_da9d7d22325c_39 e
example : tests check_da9d7d22325c_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
