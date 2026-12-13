import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第十六条（节选）　对延安革命遗址的修缮、重建情况以及相关环境的改变，应当做出文字记录，绘出图纸，列入档案。
适用语境与履行义务
-/
def check_da67c7d32c61_16 : Rule :=
  ⟨"对延安革命遗址的修缮、重建情况以及相关环境的改变", "对延安革命遗址的修缮、重建情况以及相关环境的改变", "", "做出文字记录，绘出图纸，列入档案", .duty⟩
theorem rule_da67c7d32c61_16 (e : Evidence) :
    review check_da67c7d32c61_16 e = outcome check_da67c7d32c61_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_da67c7d32c61_16.context = .yes ∧ e.party check_da67c7d32c61_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da67c7d32c61_16.action = .yes ∧ qualification check_da67c7d32c61_16 e = .yes :=
  review_iff check_da67c7d32c61_16 e
example : tests check_da67c7d32c61_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第二十条（节选）　城镇周边的村庄应当依托城镇和产业发展进行改建，实现基础设施、公共设施与城镇共享，扩大城镇规模，增强城镇的辐射力和拉动力。
适用语境与履行义务
-/
def check_8cf4d2f42fa4_20 : Rule :=
  ⟨"城镇周边的村庄", "城镇周边的村庄", "", "依托城镇和产业发展进行改建，实现基础设施、公共设施与城镇共享，扩大城镇规模，增强城镇的辐射力和拉动力", .duty⟩
theorem rule_8cf4d2f42fa4_20 (e : Evidence) :
    review check_8cf4d2f42fa4_20 e = outcome check_8cf4d2f42fa4_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_8cf4d2f42fa4_20.context = .yes ∧ e.party check_8cf4d2f42fa4_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8cf4d2f42fa4_20.action = .yes ∧ qualification check_8cf4d2f42fa4_20 e = .yes :=
  review_iff check_8cf4d2f42fa4_20 e
example : tests check_8cf4d2f42fa4_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第十五条（节选）　实行计件工资制的,劳动者在完成计件定额任务后,用人单位安排加班的,应当根据本条例第十四条的规定,分别按照不低于计件单价的百分之一百五十、百分之二百、百分之三百支付加班工资。
适用语境与履行义务
-/
def check_0abbfd823baa_15 : Rule :=
  ⟨"实行计件工资制的,劳动者在完成计件定额任务后,用人单位安排加班的,", "实行计件工资制的,劳动者在完成计件定额任务后,用人单位安排加班的,", "", "根据本条例第十四条的规定,分别按照不低于计件单价的百分之一百五十、百分之二百、百分之三百支付加班工资", .duty⟩
theorem rule_0abbfd823baa_15 (e : Evidence) :
    review check_0abbfd823baa_15 e = outcome check_0abbfd823baa_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0abbfd823baa_15.context = .yes ∧ e.party check_0abbfd823baa_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0abbfd823baa_15.action = .yes ∧ qualification check_0abbfd823baa_15 e = .yes :=
  review_iff check_0abbfd823baa_15 e
example : tests check_0abbfd823baa_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第二十三条（节选）　劳动者被人民法院判处管制、缓刑的,用人单位未与其解除劳动合同,且劳动者提供了正常劳动的,用人单位应当按照劳动合同约定的工资标准支付劳动者工资。
适用语境与履行义务
-/
def check_0abbfd823baa_23 : Rule :=
  ⟨"劳动者被人民法院判处管制、缓刑的,用人单位未与其解除劳动合同,且劳动者提供了正常劳动的,用人单位", "劳动者被人民法院判处管制、缓刑的,用人单位未与其解除劳动合同,且劳动者提供了正常劳动的,用人单位", "", "按照劳动合同约定的工资标准支付劳动者工资", .duty⟩
theorem rule_0abbfd823baa_23 (e : Evidence) :
    review check_0abbfd823baa_23 e = outcome check_0abbfd823baa_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_0abbfd823baa_23.context = .yes ∧ e.party check_0abbfd823baa_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0abbfd823baa_23.action = .yes ∧ qualification check_0abbfd823baa_23 e = .yes :=
  review_iff check_0abbfd823baa_23 e
example : tests check_0abbfd823baa_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第二十条（节选）　〔代表构成〕职工代表中，企业董事会成员、执行董事、中高级管理人员总数不得超过代表总名额的20%。
适用语境与禁止行为
-/
def check_e69b71c6de7d_20 : Rule :=
  ⟨"〔代表构成〕职工代表中", "企业董事会成员、执行董事、中高级管理人员总数", "", "超过代表总名额的20%", .ban⟩
theorem rule_e69b71c6de7d_20 (e : Evidence) :
    review check_e69b71c6de7d_20 e = outcome check_e69b71c6de7d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_e69b71c6de7d_20.context = .yes ∧ e.party check_e69b71c6de7d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e69b71c6de7d_20.action = .yes ∧ qualification check_e69b71c6de7d_20 e = .yes :=
  review_iff check_e69b71c6de7d_20 e
example : tests check_e69b71c6de7d_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文节选
第五条（节选）　职工个人与企业订立的劳动合同中有关劳动条件和劳动报酬的标准不得低于集体合同的规定。
适用语境与禁止行为
-/
def check_2ad3164c83ee_5 : Rule :=
  ⟨"职工个人与企业订立的劳动合同中有关劳动条件和劳动报酬的标准", "职工个人与企业订立的劳动合同中有关劳动条件和劳动报酬的标准", "", "低于集体合同的规定", .ban⟩
theorem rule_2ad3164c83ee_5 (e : Evidence) :
    review check_2ad3164c83ee_5 e = outcome check_2ad3164c83ee_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ad3164c83ee_5.context = .yes ∧ e.party check_2ad3164c83ee_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ad3164c83ee_5.action = .yes ∧ qualification check_2ad3164c83ee_5 e = .yes :=
  review_iff check_2ad3164c83ee_5 e
example : tests check_2ad3164c83ee_5 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文节选
第十三条（节选）　参加集体协商的双方应当向对方提供协商所需的有关情况和资料。
适用语境与履行义务
-/
def check_2ad3164c83ee_13 : Rule :=
  ⟨"参加集体协商的双方", "参加集体协商的双方", "", "向对方提供协商所需的有关情况和资料", .duty⟩
theorem rule_2ad3164c83ee_13 (e : Evidence) :
    review check_2ad3164c83ee_13 e = outcome check_2ad3164c83ee_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_2ad3164c83ee_13.context = .yes ∧ e.party check_2ad3164c83ee_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2ad3164c83ee_13.action = .yes ∧ qualification check_2ad3164c83ee_13 e = .yes :=
  review_iff check_2ad3164c83ee_13 e
example : tests check_2ad3164c83ee_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第三条（节选）　本省应当抓住用好共建“一带一路”、新时代推进西部大开发形成新格局、黄河流域生态保护和高质量发展等重大战略机遇，融入以加快建设现代化经济体系，加快构建国内大循环为主体、国内国际双循环相互促进的新发展格局，持续优化营商环境，打造内陆改革开放高地。
适用语境与履行义务
-/
def check_7d5f79c19065_3 : Rule :=
  ⟨"本省", "本省", "", "抓住用好共建“一带一路”、新时代推进西部大开发形成新格局、黄河流域生态保护和高质量发展等重大战略机遇，融入以加快建设现代化经济体系，加快构建国内大循环为主体、国内国际双循环相互促进的新发展格局，持续优化营商环境，打造内陆改革开放高地", .duty⟩
theorem rule_7d5f79c19065_3 (e : Evidence) :
    review check_7d5f79c19065_3 e = outcome check_7d5f79c19065_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d5f79c19065_3.context = .yes ∧ e.party check_7d5f79c19065_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d5f79c19065_3.action = .yes ∧ qualification check_7d5f79c19065_3 e = .yes :=
  review_iff check_7d5f79c19065_3 e
example : tests check_7d5f79c19065_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第十八条（节选）　出租汽车经营许可证件和车辆营运证件被依法吊销或者经营权期限届满被注销的，经营者应当终止营运活动。
适用语境与履行义务
-/
def check_10a1aa0ae19d_18 : Rule :=
  ⟨"出租汽车经营许可证件和车辆营运证件被依法吊销或者经营权期限届满被注销的", "经营者", "", "终止营运活动", .duty⟩
theorem rule_10a1aa0ae19d_18 (e : Evidence) :
    review check_10a1aa0ae19d_18 e = outcome check_10a1aa0ae19d_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_10a1aa0ae19d_18.context = .yes ∧ e.party check_10a1aa0ae19d_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_10a1aa0ae19d_18.action = .yes ∧ qualification check_10a1aa0ae19d_18 e = .yes :=
  review_iff check_10a1aa0ae19d_18 e
example : tests check_10a1aa0ae19d_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a773446fb1f37
原文节选
第三条（节选）　哲学社会科学发展促进工作应当坚持中国共产党的全面领导，以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，全面贯彻习近平文化思想，坚持为人民服务、为社会主义服务，坚持百花齐放、百家争鸣，坚持创造性转化、创新性发展，坚持马克思主义基本原理同中国具体实际相结合、同中华优秀传统文化相结合，培根铸魂、守正创新，加快构建中国哲学社会科学自主知识体系。
适用语境与履行义务
-/
def check_e73d1826ba70_3 : Rule :=
  ⟨"哲学社会科学发展促进工作", "哲学社会科学发展促进工作", "", "坚持中国共产党的全面领导，以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，全面贯彻习近平文化思想，坚持为人民服务、为社会主义服务，坚持百花齐放、百家争鸣，坚持创造性转化、创新性发展，坚持马克思主义基本原理同中国具体实际相结合、同中华优秀传统文化相结合，培根铸魂、守正创新，加快构建中国哲学社会科学自主知识体系", .duty⟩
theorem rule_e73d1826ba70_3 (e : Evidence) :
    review check_e73d1826ba70_3 e = outcome check_e73d1826ba70_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e73d1826ba70_3.context = .yes ∧ e.party check_e73d1826ba70_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e73d1826ba70_3.action = .yes ∧ qualification check_e73d1826ba70_3 e = .yes :=
  review_iff check_e73d1826ba70_3 e
example : tests check_e73d1826ba70_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第三十八条（节选）　地方金融监督管理部门根据需要可以聘请会计师事务所、律师事务所等专业机构协助开展检查。
适用语境与选择办理
-/
def check_7c3dff007c0a_38 : Rule :=
  ⟨"地方金融监督管理部门根据需要", "地方金融监督管理部门根据需要", "", "聘请会计师事务所、律师事务所等专业机构协助开展检查", .choice⟩
theorem rule_7c3dff007c0a_38 (e : Evidence) :
    review check_7c3dff007c0a_38 e = outcome check_7c3dff007c0a_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_7c3dff007c0a_38.context = .yes ∧ e.party check_7c3dff007c0a_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7c3dff007c0a_38.action = .yes ∧ qualification check_7c3dff007c0a_38 e = .yes :=
  review_iff check_7c3dff007c0a_38 e
example : tests check_7c3dff007c0a_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第十七条（节选）　城乡供水水质应当符合国家《生活饮用水卫生标准》。
适用语境与履行义务
-/
def check_d676c5667999_17 : Rule :=
  ⟨"城乡供水水质", "城乡供水水质", "", "符合国家《生活饮用水卫生标准》", .duty⟩
theorem rule_d676c5667999_17 (e : Evidence) :
    review check_d676c5667999_17 e = outcome check_d676c5667999_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_d676c5667999_17.context = .yes ∧ e.party check_d676c5667999_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d676c5667999_17.action = .yes ∧ qualification check_d676c5667999_17 e = .yes :=
  review_iff check_d676c5667999_17 e
example : tests check_d676c5667999_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第六十四条（节选）　市、县（区）可以根据本条例，结合本行政区域城市的实际，规定市容环境卫生的具体标准和管理办法。
适用语境与选择办理
-/
def check_2e08932e9c88_64 : Rule :=
  ⟨"市、县（区）", "市、县（区）", "", "根据本条例，结合本行政区域城市的实际，规定市容环境卫生的具体标准和管理办法", .choice⟩
theorem rule_2e08932e9c88_64 (e : Evidence) :
    review check_2e08932e9c88_64 e = outcome check_2e08932e9c88_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_2e08932e9c88_64.context = .yes ∧ e.party check_2e08932e9c88_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2e08932e9c88_64.action = .yes ∧ qualification check_2e08932e9c88_64 e = .yes :=
  review_iff check_2e08932e9c88_64 e
example : tests check_2e08932e9c88_64 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第十六条（节选）　排污许可证应当依法载明排放污染物的名称、种类、浓度、排放量、排放方式、治理措施、监测要求等内容。
适用语境与履行义务
-/
def check_580eaeaf8397_16 : Rule :=
  ⟨"排污许可证", "排污许可证", "", "依法载明排放污染物的名称、种类、浓度、排放量、排放方式、治理措施、监测要求等内容", .duty⟩
theorem rule_580eaeaf8397_16 (e : Evidence) :
    review check_580eaeaf8397_16 e = outcome check_580eaeaf8397_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_580eaeaf8397_16.context = .yes ∧ e.party check_580eaeaf8397_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_580eaeaf8397_16.action = .yes ∧ qualification check_580eaeaf8397_16 e = .yes :=
  review_iff check_580eaeaf8397_16 e
example : tests check_580eaeaf8397_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第二十一条（节选）　一般区域的天然林可以依法进行抚育和更新性质的采伐，采取自然恢复为主、自然恢复与人工修复相结合的保护措施，恢复天然植被，提高林草质量。
适用语境与选择办理
-/
def check_06f6b2a2872b_21 : Rule :=
  ⟨"一般区域的天然林", "一般区域的天然林", "", "依法进行抚育和更新性质的采伐，采取自然恢复为主、自然恢复与人工修复相结合的保护措施，恢复天然植被，提高林草质量", .choice⟩
theorem rule_06f6b2a2872b_21 (e : Evidence) :
    review check_06f6b2a2872b_21 e = outcome check_06f6b2a2872b_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_06f6b2a2872b_21.context = .yes ∧ e.party check_06f6b2a2872b_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06f6b2a2872b_21.action = .yes ∧ qualification check_06f6b2a2872b_21 e = .yes :=
  review_iff check_06f6b2a2872b_21 e
example : tests check_06f6b2a2872b_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第四十四条（节选）　对破坏天然林资源的违法行为，应当依法将违法行为信息归集至全国信用信息共享平台，实施联合惩戒。
适用语境与履行义务
-/
def check_06f6b2a2872b_44 : Rule :=
  ⟨"对破坏天然林资源的违法行为", "对破坏天然林资源的违法行为", "", "依法将违法行为信息归集至全国信用信息共享平台，实施联合惩戒", .duty⟩
theorem rule_06f6b2a2872b_44 (e : Evidence) :
    review check_06f6b2a2872b_44 e = outcome check_06f6b2a2872b_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_06f6b2a2872b_44.context = .yes ∧ e.party check_06f6b2a2872b_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06f6b2a2872b_44.action = .yes ∧ qualification check_06f6b2a2872b_44 e = .yes :=
  review_iff check_06f6b2a2872b_44 e
example : tests check_06f6b2a2872b_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第三十三条（节选）　经认定的中小企业技术创新项目、为大企业产品配套的技术改造项目，可以按照有关规定享受贷款贴息或者奖补等扶持政策。
适用语境与选择办理
-/
def check_4bdb5d66fb2b_33 : Rule :=
  ⟨"经认定的中小企业技术创新项目、为大企业产品配套的技术改造项目", "经认定的中小企业技术创新项目、为大企业产品配套的技术改造项目", "", "按照有关规定享受贷款贴息或者奖补等扶持政策", .choice⟩
theorem rule_4bdb5d66fb2b_33 (e : Evidence) :
    review check_4bdb5d66fb2b_33 e = outcome check_4bdb5d66fb2b_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bdb5d66fb2b_33.context = .yes ∧ e.party check_4bdb5d66fb2b_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bdb5d66fb2b_33.action = .yes ∧ qualification check_4bdb5d66fb2b_33 e = .yes :=
  review_iff check_4bdb5d66fb2b_33 e
example : tests check_4bdb5d66fb2b_33 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文节选
第二十六条（节选）　承包经营权人、利害关系人有权查阅、复制农村土地承包登记资料或者经营权证登记簿。
适用语境与行使权利
-/
def check_f9e96bf302b1_26 : Rule :=
  ⟨"承包经营权人、利害关系人", "承包经营权人、利害关系人", "", "查阅、复制农村土地承包登记资料或者经营权证登记簿", .right⟩
theorem rule_f9e96bf302b1_26 (e : Evidence) :
    review check_f9e96bf302b1_26 e = outcome check_f9e96bf302b1_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9e96bf302b1_26.context = .yes ∧ e.party check_f9e96bf302b1_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9e96bf302b1_26.action = .yes ∧ qualification check_f9e96bf302b1_26 e = .yes :=
  review_iff check_f9e96bf302b1_26 e
example : tests check_f9e96bf302b1_26 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第三十三条（节选）　拟被征收土地的所有权人、使用权人应当在征地补偿安置公告载明的期限内，持不动产权属证明材料向设区的市、县（市、区）人民政府指定的部门、机构或者乡（镇）人民政府、街道办事处办理补偿登记。
适用语境与履行义务
-/
def check_1882bff3fd14_33 : Rule :=
  ⟨"拟被征收土地的所有权人、使用权人", "拟被征收土地的所有权人、使用权人", "", "在征地补偿安置公告载明的期限内，持不动产权属证明材料向设区的市、县（市、区）人民政府指定的部门、机构或者乡（镇）人民政府、街道办事处办理补偿登记", .duty⟩
theorem rule_1882bff3fd14_33 (e : Evidence) :
    review check_1882bff3fd14_33 e = outcome check_1882bff3fd14_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_1882bff3fd14_33.context = .yes ∧ e.party check_1882bff3fd14_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1882bff3fd14_33.action = .yes ∧ qualification check_1882bff3fd14_33 e = .yes :=
  review_iff check_1882bff3fd14_33 e
example : tests check_1882bff3fd14_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd2238d66f74
原文节选
第十条（节选）　落实妇女发展状况统计调查制度，完善性别统计监测指标体系，定期开展妇女发展状况和权益保障统计调查、分析，相关部门应当予以配合。
适用语境与履行义务
-/
def check_14f4b20b85f3_10 : Rule :=
  ⟨"落实妇女发展状况统计调查制度，完善性别统计监测指标体系，定期开展妇女发展状况和权益保障统计调查、分析", "相关部门", "", "予以配合", .duty⟩
theorem rule_14f4b20b85f3_10 (e : Evidence) :
    review check_14f4b20b85f3_10 e = outcome check_14f4b20b85f3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_14f4b20b85f3_10.context = .yes ∧ e.party check_14f4b20b85f3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_14f4b20b85f3_10.action = .yes ∧ qualification check_14f4b20b85f3_10 e = .yes :=
  review_iff check_14f4b20b85f3_10 e
example : tests check_14f4b20b85f3_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第二十一条（节选）　企业、事业单位、社会组织违反职工代表大会制度和其他民主管理制度，工会有权要求纠正，保障职工依法行使民主管理的权利。
适用语境与行使权利
-/
def check_1e5dcf0eaa52_21 : Rule :=
  ⟨"企业、事业单位、社会组织违反职工代表大会制度和其他民主管理制度", "工会", "", "要求纠正，保障职工依法行使民主管理的权利", .right⟩
theorem rule_1e5dcf0eaa52_21 (e : Evidence) :
    review check_1e5dcf0eaa52_21 e = outcome check_1e5dcf0eaa52_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_1e5dcf0eaa52_21.context = .yes ∧ e.party check_1e5dcf0eaa52_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1e5dcf0eaa52_21.action = .yes ∧ qualification check_1e5dcf0eaa52_21 e = .yes :=
  review_iff check_1e5dcf0eaa52_21 e
example : tests check_1e5dcf0eaa52_21 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第五十条（节选）　有关部门应当密切协作，加强信息互通共享，根据实际开展联合执法、专项检查等行动，优化未成年人成长环境。
适用语境与履行义务
-/
def check_22c5cd8c48b6_50 : Rule :=
  ⟨"有关部门", "有关部门", "", "密切协作，加强信息互通共享，根据实际开展联合执法、专项检查等行动，优化未成年人成长环境", .duty⟩
theorem rule_22c5cd8c48b6_50 (e : Evidence) :
    review check_22c5cd8c48b6_50 e = outcome check_22c5cd8c48b6_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_22c5cd8c48b6_50.context = .yes ∧ e.party check_22c5cd8c48b6_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22c5cd8c48b6_50.action = .yes ∧ qualification check_22c5cd8c48b6_50 e = .yes :=
  review_iff check_22c5cd8c48b6_50 e
example : tests check_22c5cd8c48b6_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第七条（节选）　村民委员会成员可以兼任下属委员会的成员。
适用语境与选择办理
-/
def check_30bb1f1dd100_7 : Rule :=
  ⟨"村民委员会成员", "村民委员会成员", "", "兼任下属委员会的成员", .choice⟩
theorem rule_30bb1f1dd100_7 (e : Evidence) :
    review check_30bb1f1dd100_7 e = outcome check_30bb1f1dd100_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_30bb1f1dd100_7.context = .yes ∧ e.party check_30bb1f1dd100_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30bb1f1dd100_7.action = .yes ∧ qualification check_30bb1f1dd100_7 e = .yes :=
  review_iff check_30bb1f1dd100_7 e
example : tests check_30bb1f1dd100_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文节选
第十二条（节选）　养殖证应当载明养殖类别、期限、水域或者滩涂周边的四至。
适用语境与履行义务
-/
def check_94e5dbdee1f6_12 : Rule :=
  ⟨"养殖证", "养殖证", "", "载明养殖类别、期限、水域或者滩涂周边的四至", .duty⟩
theorem rule_94e5dbdee1f6_12 (e : Evidence) :
    review check_94e5dbdee1f6_12 e = outcome check_94e5dbdee1f6_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_94e5dbdee1f6_12.context = .yes ∧ e.party check_94e5dbdee1f6_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94e5dbdee1f6_12.action = .yes ∧ qualification check_94e5dbdee1f6_12 e = .yes :=
  review_iff check_94e5dbdee1f6_12 e
example : tests check_94e5dbdee1f6_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第九条（节选）　设区的市、县（市、区）人民政府根据需要可以组织志愿献血预备队，公民自愿报名参加。
适用语境与选择办理
-/
def check_ab29e1352fde_9 : Rule :=
  ⟨"设区的市、县（市、区）人民政府根据需要", "设区的市、县（市、区）人民政府根据需要", "", "组织志愿献血预备队，公民自愿报名参加", .choice⟩
theorem rule_ab29e1352fde_9 (e : Evidence) :
    review check_ab29e1352fde_9 e = outcome check_ab29e1352fde_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab29e1352fde_9.context = .yes ∧ e.party check_ab29e1352fde_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab29e1352fde_9.action = .yes ∧ qualification check_ab29e1352fde_9 e = .yes :=
  review_iff check_ab29e1352fde_9 e
example : tests check_ab29e1352fde_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第十二条（节选）　血站应当按照核准的项目、范围，开展采供血业务。
适用语境与履行义务
-/
def check_ab29e1352fde_12 : Rule :=
  ⟨"血站", "血站", "", "按照核准的项目、范围，开展采供血业务", .duty⟩
theorem rule_ab29e1352fde_12 (e : Evidence) :
    review check_ab29e1352fde_12 e = outcome check_ab29e1352fde_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_ab29e1352fde_12.context = .yes ∧ e.party check_ab29e1352fde_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ab29e1352fde_12.action = .yes ∧ qualification check_ab29e1352fde_12 e = .yes :=
  review_iff check_ab29e1352fde_12 e
example : tests check_ab29e1352fde_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第十四条（节选）　县级以上红十字会应当加强对向其备案的红十字会基层组织的指导。
适用语境与履行义务
-/
def check_16098ed68b90_14 : Rule :=
  ⟨"县级以上红十字会", "县级以上红十字会", "", "加强对向其备案的红十字会基层组织的指导", .duty⟩
theorem rule_16098ed68b90_14 (e : Evidence) :
    review check_16098ed68b90_14 e = outcome check_16098ed68b90_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_16098ed68b90_14.context = .yes ∧ e.party check_16098ed68b90_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16098ed68b90_14.action = .yes ∧ qualification check_16098ed68b90_14 e = .yes :=
  review_iff check_16098ed68b90_14 e
example : tests check_16098ed68b90_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第四十条（节选）　红十字会可以按照国家规定的程序和条件，向财政主管部门、税务部门申请、确认，取得非营利组织免税资格和公益性捐赠税前扣除资格。
适用语境与选择办理
-/
def check_16098ed68b90_40 : Rule :=
  ⟨"红十字会", "红十字会", "", "按照国家规定的程序和条件，向财政主管部门、税务部门申请、确认，取得非营利组织免税资格和公益性捐赠税前扣除资格", .choice⟩
theorem rule_16098ed68b90_40 (e : Evidence) :
    review check_16098ed68b90_40 e = outcome check_16098ed68b90_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_16098ed68b90_40.context = .yes ∧ e.party check_16098ed68b90_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16098ed68b90_40.action = .yes ∧ qualification check_16098ed68b90_40 e = .yes :=
  review_iff check_16098ed68b90_40 e
example : tests check_16098ed68b90_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第二十五条（节选）　进行交通影响评价可以邀请有关单位、专家和社会公众参加。
适用语境与选择办理
-/
def check_d4eb0b0ee6bd_25 : Rule :=
  ⟨"进行交通影响评价", "进行交通影响评价", "", "邀请有关单位、专家和社会公众参加", .choice⟩
theorem rule_d4eb0b0ee6bd_25 (e : Evidence) :
    review check_d4eb0b0ee6bd_25 e = outcome check_d4eb0b0ee6bd_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4eb0b0ee6bd_25.context = .yes ∧ e.party check_d4eb0b0ee6bd_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4eb0b0ee6bd_25.action = .yes ∧ qualification check_d4eb0b0ee6bd_25 e = .yes :=
  review_iff check_d4eb0b0ee6bd_25 e
example : tests check_d4eb0b0ee6bd_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第九十五条（节选）　当事人提供相应的合法证明或者补办相应手续的，应当及时退还机动车。
限定方式与履行义务
-/
def check_d4eb0b0ee6bd_95 : Rule :=
  ⟨"当事人提供相应的合法证明或者补办相应手续的", "当事人提供相应的合法证明或者补办相应手续的", "及时", "退还机动车", .duty⟩
theorem rule_d4eb0b0ee6bd_95 (e : Evidence) :
    review check_d4eb0b0ee6bd_95 e = outcome check_d4eb0b0ee6bd_95.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4eb0b0ee6bd_95.context = .yes ∧ e.party check_d4eb0b0ee6bd_95.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4eb0b0ee6bd_95.action = .yes ∧ qualification check_d4eb0b0ee6bd_95 e = .yes :=
  review_iff check_d4eb0b0ee6bd_95 e
example : tests check_d4eb0b0ee6bd_95 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第二十七条（节选）　各级防汛指挥机构、水行政主管部门或者水文机构按照规定权限负责向社会发布水文情报预报和汛情公告，其他部门和单位不得发布。
适用语境与禁止行为
-/
def check_0fe6b905fee2_27 : Rule :=
  ⟨"各级防汛指挥机构、水行政主管部门或者水文机构按照规定权限负责向社会发布水文情报预报和汛情公告", "其他部门和单位", "", "发布", .ban⟩
theorem rule_0fe6b905fee2_27 (e : Evidence) :
    review check_0fe6b905fee2_27 e = outcome check_0fe6b905fee2_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_0fe6b905fee2_27.context = .yes ∧ e.party check_0fe6b905fee2_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0fe6b905fee2_27.action = .yes ∧ qualification check_0fe6b905fee2_27 e = .yes :=
  review_iff check_0fe6b905fee2_27 e
example : tests check_0fe6b905fee2_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第九条（节选）　任何单位和个人对违反建设工程质量和安全生产管理的行为，有权向住房城乡建设行政主管部门或者建设工程质量安全监督机构举报。
适用语境与行使权利
-/
def check_942a65b11222_9 : Rule :=
  ⟨"任何单位和个人对违反建设工程质量和安全生产管理的行为", "任何单位和个人对违反建设工程质量和安全生产管理的行为", "", "向住房城乡建设行政主管部门或者建设工程质量安全监督机构举报", .right⟩
theorem rule_942a65b11222_9 (e : Evidence) :
    review check_942a65b11222_9 e = outcome check_942a65b11222_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_942a65b11222_9.context = .yes ∧ e.party check_942a65b11222_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_942a65b11222_9.action = .yes ∧ qualification check_942a65b11222_9 e = .yes :=
  review_iff check_942a65b11222_9 e
example : tests check_942a65b11222_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第七条（节选）　相关部门应当信息共享、业务协同，根据需要在征兵工作期间派驻工作人员集中办公。
适用语境与履行义务
-/
def check_bdb3d05b3392_7 : Rule :=
  ⟨"相关部门", "相关部门", "", "信息共享、业务协同，根据需要在征兵工作期间派驻工作人员集中办公", .duty⟩
theorem rule_bdb3d05b3392_7 (e : Evidence) :
    review check_bdb3d05b3392_7 e = outcome check_bdb3d05b3392_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdb3d05b3392_7.context = .yes ∧ e.party check_bdb3d05b3392_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdb3d05b3392_7.action = .yes ∧ qualification check_bdb3d05b3392_7 e = .yes :=
  review_iff check_bdb3d05b3392_7 e
example : tests check_bdb3d05b3392_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第十六条（节选）　征兵体格检查开始前，县级以上人民政府征兵办公室应当组织成员单位进行征兵业务培训和廉洁征兵教育。
适用语境与履行义务
-/
def check_bdb3d05b3392_16 : Rule :=
  ⟨"征兵体格检查开始前", "县级以上人民政府征兵办公室", "", "组织成员单位进行征兵业务培训和廉洁征兵教育", .duty⟩
theorem rule_bdb3d05b3392_16 (e : Evidence) :
    review check_bdb3d05b3392_16 e = outcome check_bdb3d05b3392_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdb3d05b3392_16.context = .yes ∧ e.party check_bdb3d05b3392_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdb3d05b3392_16.action = .yes ∧ qualification check_bdb3d05b3392_16 e = .yes :=
  review_iff check_bdb3d05b3392_16 e
example : tests check_bdb3d05b3392_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第三条（节选）　律师应当拥护中国共产党的领导、拥护社会主义法治，弘扬社会主义核心价值观，遵守宪法和法律，恪守职业道德和执业纪律，参与社会主义法治建设，维护当事人的合法权益，维护法律正确实施，维护社会公平正义。
适用语境与履行义务
-/
def check_90dd1051502b_3 : Rule :=
  ⟨"律师", "律师", "", "拥护中国共产党的领导、拥护社会主义法治，弘扬社会主义核心价值观，遵守宪法和法律，恪守职业道德和执业纪律，参与社会主义法治建设，维护当事人的合法权益，维护法律正确实施，维护社会公平正义", .duty⟩
theorem rule_90dd1051502b_3 (e : Evidence) :
    review check_90dd1051502b_3 e = outcome check_90dd1051502b_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_90dd1051502b_3.context = .yes ∧ e.party check_90dd1051502b_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_90dd1051502b_3.action = .yes ∧ qualification check_90dd1051502b_3 e = .yes :=
  review_iff check_90dd1051502b_3 e
example : tests check_90dd1051502b_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第三十二条（节选）　森林公园的交通运输工具、游乐设施设备等，经营者应当配备专业人员，定期检查、保养、维护相关设施设备，确保安全运行。
适用语境与履行义务
-/
def check_47c4715ba7f8_32 : Rule :=
  ⟨"森林公园的交通运输工具、游乐设施设备等", "经营者", "", "配备专业人员，定期检查、保养、维护相关设施设备，确保安全运行", .duty⟩
theorem rule_47c4715ba7f8_32 (e : Evidence) :
    review check_47c4715ba7f8_32 e = outcome check_47c4715ba7f8_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_47c4715ba7f8_32.context = .yes ∧ e.party check_47c4715ba7f8_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_47c4715ba7f8_32.action = .yes ∧ qualification check_47c4715ba7f8_32 e = .yes :=
  review_iff check_47c4715ba7f8_32 e
example : tests check_47c4715ba7f8_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第三十二条（节选）　新建国家机关办公建筑和大型公共建筑应当安装与省、设区的市建筑能耗监测系统联网的用能分项计量装置，对用能数据进行采集、监测。
适用语境与履行义务
-/
def check_60dc079f50f2_32 : Rule :=
  ⟨"新建国家机关办公建筑和大型公共建筑", "新建国家机关办公建筑和大型公共建筑", "", "安装与省、设区的市建筑能耗监测系统联网的用能分项计量装置，对用能数据进行采集、监测", .duty⟩
theorem rule_60dc079f50f2_32 (e : Evidence) :
    review check_60dc079f50f2_32 e = outcome check_60dc079f50f2_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_60dc079f50f2_32.context = .yes ∧ e.party check_60dc079f50f2_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60dc079f50f2_32.action = .yes ∧ qualification check_60dc079f50f2_32 e = .yes :=
  review_iff check_60dc079f50f2_32 e
example : tests check_60dc079f50f2_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第四十一条（节选）　水土保持重点工程和编制水土保持方案报告书的生产建设项目，生产建设单位应当自行或者委托相应资质的单位开展水土保持监测工作，并将监测情况定期报水行政主管部门。
适用语境与履行义务
-/
def check_882d21ad74e2_41 : Rule :=
  ⟨"水土保持重点工程和编制水土保持方案报告书的生产建设项目", "生产建设单位", "", "自行或者委托相应资质的单位开展水土保持监测工作，并将监测情况定期报水行政主管部门", .duty⟩
theorem rule_882d21ad74e2_41 (e : Evidence) :
    review check_882d21ad74e2_41 e = outcome check_882d21ad74e2_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_882d21ad74e2_41.context = .yes ∧ e.party check_882d21ad74e2_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_882d21ad74e2_41.action = .yes ∧ qualification check_882d21ad74e2_41 e = .yes :=
  review_iff check_882d21ad74e2_41 e
example : tests check_882d21ad74e2_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第二十三条（节选）　编制重要规划、进行重点项目建设和水资源管理等使用的水文监测资料应当完整、可靠、一致。
适用语境与履行义务
-/
def check_8b6c80f213af_23 : Rule :=
  ⟨"编制重要规划、进行重点项目建设和水资源管理等使用的水文监测资料", "编制重要规划、进行重点项目建设和水资源管理等使用的水文监测资料", "", "完整、可靠、一致", .duty⟩
theorem rule_8b6c80f213af_23 (e : Evidence) :
    review check_8b6c80f213af_23 e = outcome check_8b6c80f213af_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b6c80f213af_23.context = .yes ∧ e.party check_8b6c80f213af_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b6c80f213af_23.action = .yes ∧ qualification check_8b6c80f213af_23 e = .yes :=
  review_iff check_8b6c80f213af_23 e
example : tests check_8b6c80f213af_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174342c3c287a3c
原文节选
第三十三条（节选）　互联网地图服务提供者应当使用经依法审核批准的地图，建立地图数据安全管理制度，采取安全保障措施，加强对互联网地图新增内容的核校，提高服务质量。
适用语境与履行义务
-/
def check_e5abfe534a05_33 : Rule :=
  ⟨"互联网地图服务提供者", "互联网地图服务提供者", "", "使用经依法审核批准的地图，建立地图数据安全管理制度，采取安全保障措施，加强对互联网地图新增内容的核校，提高服务质量", .duty⟩
theorem rule_e5abfe534a05_33 (e : Evidence) :
    review check_e5abfe534a05_33 e = outcome check_e5abfe534a05_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5abfe534a05_33.context = .yes ∧ e.party check_e5abfe534a05_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5abfe534a05_33.action = .yes ∧ qualification check_e5abfe534a05_33 e = .yes :=
  review_iff check_e5abfe534a05_33 e
example : tests check_e5abfe534a05_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第九十六条（节选）　渭河流域文化建设应当融入“一带一路”沿线国家和地区的人文合作与文化交流，构建渭河流域文化国际性交流合作平台，提高渭河流域文化的国际影响力。
适用语境与履行义务
-/
def check_872bf1468634_96 : Rule :=
  ⟨"渭河流域文化建设", "渭河流域文化建设", "", "融入“一带一路”沿线国家和地区的人文合作与文化交流，构建渭河流域文化国际性交流合作平台，提高渭河流域文化的国际影响力", .duty⟩
theorem rule_872bf1468634_96 (e : Evidence) :
    review check_872bf1468634_96 e = outcome check_872bf1468634_96.mode true ↔ e.sameEvent = true ∧
    e.applies check_872bf1468634_96.context = .yes ∧ e.party check_872bf1468634_96.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_872bf1468634_96.action = .yes ∧ qualification check_872bf1468634_96 e = .yes :=
  review_iff check_872bf1468634_96 e
example : tests check_872bf1468634_96 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第十条（节选）　人民法院、人民检察院应当结合办案开展法制宣传，依法及时处理纠纷，防止矛盾激化。
适用语境与履行义务
-/
def check_ef23a25d815c_10 : Rule :=
  ⟨"人民法院、人民检察院", "人民法院、人民检察院", "", "结合办案开展法制宣传，依法及时处理纠纷，防止矛盾激化", .duty⟩
theorem rule_ef23a25d815c_10 (e : Evidence) :
    review check_ef23a25d815c_10 e = outcome check_ef23a25d815c_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_ef23a25d815c_10.context = .yes ∧ e.party check_ef23a25d815c_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ef23a25d815c_10.action = .yes ∧ qualification check_ef23a25d815c_10 e = .yes :=
  review_iff check_ef23a25d815c_10 e
example : tests check_ef23a25d815c_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第二十五条（节选）　科技馆（中心）、青少年宫（活动中心）应当利用现有场地和设施，组织开展科技交流、科普展览和专业技能培训活动。
适用语境与履行义务
-/
def check_e3264b2340ff_25 : Rule :=
  ⟨"科技馆（中心）、青少年宫（活动中心）", "科技馆（中心）、青少年宫（活动中心）", "", "利用现有场地和设施，组织开展科技交流、科普展览和专业技能培训活动", .duty⟩
theorem rule_e3264b2340ff_25 (e : Evidence) :
    review check_e3264b2340ff_25 e = outcome check_e3264b2340ff_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3264b2340ff_25.context = .yes ∧ e.party check_e3264b2340ff_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3264b2340ff_25.action = .yes ∧ qualification check_e3264b2340ff_25 e = .yes :=
  review_iff check_e3264b2340ff_25 e
example : tests check_e3264b2340ff_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第三十五条（节选）　科普组织、科普工作者在城镇或者农村集市赠送科普图书、资料，开展科普咨询，无偿提供科普服务，有关部门应当免收相关管理费用。
适用语境与履行义务
-/
def check_e3264b2340ff_35 : Rule :=
  ⟨"科普组织、科普工作者在城镇或者农村集市赠送科普图书、资料，开展科普咨询，无偿提供科普服务", "有关部门", "", "免收相关管理费用", .duty⟩
theorem rule_e3264b2340ff_35 (e : Evidence) :
    review check_e3264b2340ff_35 e = outcome check_e3264b2340ff_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_e3264b2340ff_35.context = .yes ∧ e.party check_e3264b2340ff_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e3264b2340ff_35.action = .yes ∧ qualification check_e3264b2340ff_35 e = .yes :=
  review_iff check_e3264b2340ff_35 e
example : tests check_e3264b2340ff_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第三十四条（节选）　宾馆、饭店、旅店等提供住宿服务的经营场所，其经营者应当在经营场所放置安全套或者设置安全套自动售套机。
适用语境与履行义务
-/
def check_cd25b39cb4e5_34 : Rule :=
  ⟨"宾馆、饭店、旅店等提供住宿服务的经营场所", "其经营者", "", "在经营场所放置安全套或者设置安全套自动售套机", .duty⟩
theorem rule_cd25b39cb4e5_34 (e : Evidence) :
    review check_cd25b39cb4e5_34 e = outcome check_cd25b39cb4e5_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd25b39cb4e5_34.context = .yes ∧ e.party check_cd25b39cb4e5_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd25b39cb4e5_34.action = .yes ∧ qualification check_cd25b39cb4e5_34 e = .yes :=
  review_iff check_cd25b39cb4e5_34 e
example : tests check_cd25b39cb4e5_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第六条（节选）　邮政企业、快递企业应当提高服务质量，建立健全邮件、快件寄递安全保障体系，为用户提供迅速、准确、安全、方便的服务。
适用语境与履行义务
-/
def check_1dd78c77459d_6 : Rule :=
  ⟨"邮政企业、快递企业", "邮政企业、快递企业", "", "提高服务质量，建立健全邮件、快件寄递安全保障体系，为用户提供迅速、准确、安全、方便的服务", .duty⟩
theorem rule_1dd78c77459d_6 (e : Evidence) :
    review check_1dd78c77459d_6 e = outcome check_1dd78c77459d_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_1dd78c77459d_6.context = .yes ∧ e.party check_1dd78c77459d_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1dd78c77459d_6.action = .yes ∧ qualification check_1dd78c77459d_6 e = .yes :=
  review_iff check_1dd78c77459d_6 e
example : tests check_1dd78c77459d_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
