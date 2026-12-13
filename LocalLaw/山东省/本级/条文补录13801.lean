import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山东省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3bfc453311f
原文节选
第三条（节选）　常务委员会组成人员应当坚持中国共产党的领导，高举中国特色社会主义伟大旗帜，以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，走中国特色社会主义政治发展道路，为建设中国特色社会主义法治体系、建设社会主义法治国家，依法履行各项职责。
适用语境与履行义务
-/
def check_5938445851bf_3 : Rule :=
  ⟨"常务委员会组成人员", "常务委员会组成人员", "", "坚持中国共产党的领导，高举中国特色社会主义伟大旗帜，以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，走中国特色社会主义政治发展道路，为建设中国特色社会主义法治体系、建设社会主义法治国家，依法履行各项职责", .duty⟩
theorem rule_5938445851bf_3 (e : Evidence) :
    review check_5938445851bf_3 e = outcome check_5938445851bf_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_5938445851bf_3.context = .yes ∧ e.party check_5938445851bf_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5938445851bf_3.action = .yes ∧ qualification check_5938445851bf_3 e = .yes :=
  review_iff check_5938445851bf_3 e
example : tests check_5938445851bf_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第五十条（节选）　人民法院、人民检察院应当坚持各类市场主体法律地位平等、权利保护平等和发展机会平等的原则，严格依法公开公正高效做好审判、检察和执行工作，保护市场主体合法权益。
适用语境与履行义务
-/
def check_6c39065599ce_50 : Rule :=
  ⟨"人民法院、人民检察院", "人民法院、人民检察院", "", "坚持各类市场主体法律地位平等、权利保护平等和发展机会平等的原则，严格依法公开公正高效做好审判、检察和执行工作，保护市场主体合法权益", .duty⟩
theorem rule_6c39065599ce_50 (e : Evidence) :
    review check_6c39065599ce_50 e = outcome check_6c39065599ce_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c39065599ce_50.context = .yes ∧ e.party check_6c39065599ce_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c39065599ce_50.action = .yes ∧ qualification check_6c39065599ce_50 e = .yes :=
  review_iff check_6c39065599ce_50 e
example : tests check_6c39065599ce_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第六条（节选）　设区的市、县（市）人民政府应当制定天然气等清洁能源或者可再生能源替代燃煤供热的规划，对清洁能源、可再生能源利用区域、方式、规模和实施措施作出安排。
适用语境与履行义务
-/
def check_a01acc47c94e_6 : Rule :=
  ⟨"设区的市、县（市）人民政府", "设区的市、县（市）人民政府", "", "制定天然气等清洁能源或者可再生能源替代燃煤供热的规划，对清洁能源、可再生能源利用区域、方式、规模和实施措施作出安排", .duty⟩
theorem rule_a01acc47c94e_6 (e : Evidence) :
    review check_a01acc47c94e_6 e = outcome check_a01acc47c94e_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_a01acc47c94e_6.context = .yes ∧ e.party check_a01acc47c94e_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a01acc47c94e_6.action = .yes ∧ qualification check_a01acc47c94e_6 e = .yes :=
  review_iff check_a01acc47c94e_6 e
example : tests check_a01acc47c94e_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省信息化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdfe2e42d15
原文节选
第二条（节选）　在本省行政区域内编制信息化发展规划、促进信息产业发展、建设信息工程、推广应用信息技术、开发利用信息资源以及保障信息安全等，应当遵守本条例。
适用语境与履行义务
-/
def check_e32593167a61_2 : Rule :=
  ⟨"在本省行政区域内编制信息化发展规划、促进信息产业发展、建设信息工程、推广应用信息技术、开发利用信息资源以及保障信息安全等", "在本省行政区域内编制信息化发展规划、促进信息产业发展、建设信息工程、推广应用信息技术、开发利用信息资源以及保障信息安全等", "", "遵守本条例", .duty⟩
theorem rule_e32593167a61_2 (e : Evidence) :
    review check_e32593167a61_2 e = outcome check_e32593167a61_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_e32593167a61_2.context = .yes ∧ e.party check_e32593167a61_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e32593167a61_2.action = .yes ∧ qualification check_e32593167a61_2 e = .yes :=
  review_iff check_e32593167a61_2 e
example : tests check_e32593167a61_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第二十五条（节选）　社会力量可以开发以互联网、大数据、云计算技术为支撑的健身休闲服务平台，为公众提供场馆预订、健身指导、运动分析、体质监测、赛事参与等在线服务。
适用语境与选择办理
-/
def check_e295a5e49ce0_25 : Rule :=
  ⟨"社会力量", "社会力量", "", "开发以互联网、大数据、云计算技术为支撑的健身休闲服务平台，为公众提供场馆预订、健身指导、运动分析、体质监测、赛事参与等在线服务", .choice⟩
theorem rule_e295a5e49ce0_25 (e : Evidence) :
    review check_e295a5e49ce0_25 e = outcome check_e295a5e49ce0_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_e295a5e49ce0_25.context = .yes ∧ e.party check_e295a5e49ce0_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e295a5e49ce0_25.action = .yes ∧ qualification check_e295a5e49ce0_25 e = .yes :=
  review_iff check_e295a5e49ce0_25 e
example : tests check_e295a5e49ce0_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814e55a5588
原文节选
第十六条（节选）　农村集体资产需要进行评估的，由农村集体经济组织委托具有评估资格的资产评估机构进行评估，其评估结果必须经农村集体经济组织成员大会或者成员代表大会确认。
适用语境与履行义务
-/
def check_d4b877a29718_16 : Rule :=
  ⟨"农村集体资产需要进行评估的，由农村集体经济组织委托具有评估资格的资产评估机构进行评估", "其评估结果", "", "经农村集体经济组织成员大会或者成员代表大会确认", .duty⟩
theorem rule_d4b877a29718_16 (e : Evidence) :
    review check_d4b877a29718_16 e = outcome check_d4b877a29718_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_d4b877a29718_16.context = .yes ∧ e.party check_d4b877a29718_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d4b877a29718_16.action = .yes ∧ qualification check_d4b877a29718_16 e = .yes :=
  review_iff check_d4b877a29718_16 e
example : tests check_d4b877a29718_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第十六条（节选）　审查要求、审查建议应当写明要求或者建议审查的规范性文件名称、审查的事项和理由、审查要求或者审查建议提起人的基本信息等内容。
适用语境与履行义务
-/
def check_3e603cd6703c_16 : Rule :=
  ⟨"审查要求、审查建议", "审查要求、审查建议", "", "写明要求或者建议审查的规范性文件名称、审查的事项和理由、审查要求或者审查建议提起人的基本信息等内容", .duty⟩
theorem rule_3e603cd6703c_16 (e : Evidence) :
    review check_3e603cd6703c_16 e = outcome check_3e603cd6703c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e603cd6703c_16.context = .yes ∧ e.party check_3e603cd6703c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e603cd6703c_16.action = .yes ∧ qualification check_3e603cd6703c_16 e = .yes :=
  review_iff check_3e603cd6703c_16 e
example : tests check_3e603cd6703c_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第十二条（节选）　生态环境影响报告书、生态环境影响报告表应当对固体废物综合利用和无害化处置方式进行分析，明确收集、贮存、利用、处置方案，并在设计、建设和生产过程中落实生态环境影响报告书、生态环境影响报告表和审批意见要求。
适用语境与履行义务
-/
def check_0655d78b77ae_12 : Rule :=
  ⟨"生态环境影响报告书、生态环境影响报告表", "生态环境影响报告书、生态环境影响报告表", "", "对固体废物综合利用和无害化处置方式进行分析，明确收集、贮存、利用、处置方案，并在设计、建设和生产过程中落实生态环境影响报告书、生态环境影响报告表和审批意见要求", .duty⟩
theorem rule_0655d78b77ae_12 (e : Evidence) :
    review check_0655d78b77ae_12 e = outcome check_0655d78b77ae_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_0655d78b77ae_12.context = .yes ∧ e.party check_0655d78b77ae_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0655d78b77ae_12.action = .yes ∧ qualification check_0655d78b77ae_12 e = .yes :=
  review_iff check_0655d78b77ae_12 e
example : tests check_0655d78b77ae_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第九条（节选）　任何组织和个人都有权对污染土壤环境的行为进行举报。
适用语境与行使权利
-/
def check_3bab600ae07f_9 : Rule :=
  ⟨"任何组织和个人都", "任何组织和个人都", "", "对污染土壤环境的行为进行举报", .right⟩
theorem rule_3bab600ae07f_9 (e : Evidence) :
    review check_3bab600ae07f_9 e = outcome check_3bab600ae07f_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bab600ae07f_9.context = .yes ∧ e.party check_3bab600ae07f_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bab600ae07f_9.action = .yes ∧ qualification check_3bab600ae07f_9 e = .yes :=
  review_iff check_3bab600ae07f_9 e
example : tests check_3bab600ae07f_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第四十三条（节选）　对安全利用类农用地地块，县级以上人民政府农业农村、林业部门应当结合主要作物品种、水资源条件和种植习惯等情况，会同生态环境等部门制定并实施安全利用方案。
适用语境与履行义务
-/
def check_3bab600ae07f_43 : Rule :=
  ⟨"对安全利用类农用地地块", "县级以上人民政府农业农村、林业部门", "", "结合主要作物品种、水资源条件和种植习惯等情况，会同生态环境等部门制定并实施安全利用方案", .duty⟩
theorem rule_3bab600ae07f_43 (e : Evidence) :
    review check_3bab600ae07f_43 e = outcome check_3bab600ae07f_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bab600ae07f_43.context = .yes ∧ e.party check_3bab600ae07f_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bab600ae07f_43.action = .yes ∧ qualification check_3bab600ae07f_43 e = .yes :=
  review_iff check_3bab600ae07f_43 e
example : tests check_3bab600ae07f_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第三条（节选）　地方立法应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持全面依法治省，深入推进法治山东建设。
适用语境与履行义务
-/
def check_0a3ad8d73c99_3 : Rule :=
  ⟨"地方立法", "地方立法", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持全面依法治省，深入推进法治山东建设", .duty⟩
theorem rule_0a3ad8d73c99_3 (e : Evidence) :
    review check_0a3ad8d73c99_3 e = outcome check_0a3ad8d73c99_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a3ad8d73c99_3.context = .yes ∧ e.party check_0a3ad8d73c99_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a3ad8d73c99_3.action = .yes ∧ qualification check_0a3ad8d73c99_3 e = .yes :=
  review_iff check_0a3ad8d73c99_3 e
example : tests check_0a3ad8d73c99_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省地震监测设施与地震观测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc73b10cc5
原文节选
第九条（节选）　土地利用总体规划和城乡规划应当考虑保护地震监测设施与地震观测环境的需要。
适用语境与履行义务
-/
def check_ea48909bb21a_9 : Rule :=
  ⟨"土地利用总体规划和城乡规划", "土地利用总体规划和城乡规划", "", "考虑保护地震监测设施与地震观测环境的需要", .duty⟩
theorem rule_ea48909bb21a_9 (e : Evidence) :
    review check_ea48909bb21a_9 e = outcome check_ea48909bb21a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea48909bb21a_9.context = .yes ∧ e.party check_ea48909bb21a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea48909bb21a_9.action = .yes ∧ qualification check_ea48909bb21a_9 e = .yes :=
  review_iff check_ea48909bb21a_9 e
example : tests check_ea48909bb21a_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省地震监测设施与地震观测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc73b10cc5
原文节选
第十一条（节选）　设区的市、县(市、区)人民政府地震行政主管部门，应当将本行政区域内地震监测设施分布地点和地震观测环境保护范围及其变化情况报告本级人民政府和上一级主管部门，通报同级有关部门，并及时向社会公告。
适用语境与履行义务
-/
def check_ea48909bb21a_11 : Rule :=
  ⟨"设区的市、县(市、区)人民政府地震行政主管部门", "设区的市、县(市、区)人民政府地震行政主管部门", "", "将本行政区域内地震监测设施分布地点和地震观测环境保护范围及其变化情况报告本级人民政府和上一级主管部门，通报同级有关部门，并及时向社会公告", .duty⟩
theorem rule_ea48909bb21a_11 (e : Evidence) :
    review check_ea48909bb21a_11 e = outcome check_ea48909bb21a_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea48909bb21a_11.context = .yes ∧ e.party check_ea48909bb21a_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea48909bb21a_11.action = .yes ∧ qualification check_ea48909bb21a_11 e = .yes :=
  review_iff check_ea48909bb21a_11 e
example : tests check_ea48909bb21a_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第二十九条（节选）　幼儿园应当加强对视频图像资料的存储保管，确保视频图像资料的有效性。
适用语境与履行义务
-/
def check_1aa457435d95_29 : Rule :=
  ⟨"幼儿园", "幼儿园", "", "加强对视频图像资料的存储保管，确保视频图像资料的有效性", .duty⟩
theorem rule_1aa457435d95_29 (e : Evidence) :
    review check_1aa457435d95_29 e = outcome check_1aa457435d95_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_1aa457435d95_29.context = .yes ∧ e.party check_1aa457435d95_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1aa457435d95_29.action = .yes ∧ qualification check_1aa457435d95_29 e = .yes :=
  review_iff check_1aa457435d95_29 e
example : tests check_1aa457435d95_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第三十八条（节选）　幼儿园应当每周向家长公示儿童食谱，并建立集中用餐陪餐制度。
适用语境与履行义务
-/
def check_1aa457435d95_38 : Rule :=
  ⟨"幼儿园", "幼儿园", "", "每周向家长公示儿童食谱，并建立集中用餐陪餐制度", .duty⟩
theorem rule_1aa457435d95_38 (e : Evidence) :
    review check_1aa457435d95_38 e = outcome check_1aa457435d95_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_1aa457435d95_38.context = .yes ∧ e.party check_1aa457435d95_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1aa457435d95_38.action = .yes ∧ qualification check_1aa457435d95_38 e = .yes :=
  review_iff check_1aa457435d95_38 e
example : tests check_1aa457435d95_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第三条（节选）　安全生产工作应当以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险。
适用语境与履行义务
-/
def check_f2944509df6c_3 : Rule :=
  ⟨"安全生产工作", "安全生产工作", "", "以人为本，坚持人民至上、生命至上，把保护人民生命安全摆在首位，树牢安全发展理念，坚持安全第一、预防为主、综合治理的方针，从源头上防范化解重大安全风险", .duty⟩
theorem rule_f2944509df6c_3 (e : Evidence) :
    review check_f2944509df6c_3 e = outcome check_f2944509df6c_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_f2944509df6c_3.context = .yes ∧ e.party check_f2944509df6c_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f2944509df6c_3.action = .yes ∧ qualification check_f2944509df6c_3 e = .yes :=
  review_iff check_f2944509df6c_3 e
example : tests check_f2944509df6c_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第三条（节选）　代表应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力。
适用语境与履行义务
-/
def check_23bea56af515_3 : Rule :=
  ⟨"代表", "代表", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚定不移走中国特色社会主义政治发展道路，依照宪法和法律赋予本级人民代表大会的各项职权，遵循民主集中制原则，参加行使国家权力", .duty⟩
theorem rule_23bea56af515_3 (e : Evidence) :
    review check_23bea56af515_3 e = outcome check_23bea56af515_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_23bea56af515_3.context = .yes ∧ e.party check_23bea56af515_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_23bea56af515_3.action = .yes ∧ qualification check_23bea56af515_3 e = .yes :=
  review_iff check_23bea56af515_3 e
example : tests check_23bea56af515_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第三十五条（节选）　其他任何单位和个人不得违法设置、撤除、占用停车泊位，设置停车障碍。
适用语境与禁止行为
-/
def check_f8d99323e4e3_35 : Rule :=
  ⟨"其他任何单位和个人", "其他任何单位和个人", "", "违法设置、撤除、占用停车泊位，设置停车障碍", .ban⟩
theorem rule_f8d99323e4e3_35 (e : Evidence) :
    review check_f8d99323e4e3_35 e = outcome check_f8d99323e4e3_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8d99323e4e3_35.context = .yes ∧ e.party check_f8d99323e4e3_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8d99323e4e3_35.action = .yes ∧ qualification check_f8d99323e4e3_35 e = .yes :=
  review_iff check_f8d99323e4e3_35 e
example : tests check_f8d99323e4e3_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第六十二条（节选）　有关单位应当及时、如实提供，积极配合调查。
适用语境与履行义务
-/
def check_f8d99323e4e3_62 : Rule :=
  ⟨"有关单位", "有关单位", "", "及时、如实提供，积极配合调查", .duty⟩
theorem rule_f8d99323e4e3_62 (e : Evidence) :
    review check_f8d99323e4e3_62 e = outcome check_f8d99323e4e3_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_f8d99323e4e3_62.context = .yes ∧ e.party check_f8d99323e4e3_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f8d99323e4e3_62.action = .yes ∧ qualification check_f8d99323e4e3_62 e = .yes :=
  review_iff check_f8d99323e4e3_62 e
example : tests check_f8d99323e4e3_62 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第五条（节选）　基层群众性自治组织应当支持并做好所属范围内的残疾预防和残疾人康复工作。
适用语境与履行义务
-/
def check_3fb46c567450_5 : Rule :=
  ⟨"基层群众性自治组织", "基层群众性自治组织", "", "支持并做好所属范围内的残疾预防和残疾人康复工作", .duty⟩
theorem rule_3fb46c567450_5 (e : Evidence) :
    review check_3fb46c567450_5 e = outcome check_3fb46c567450_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_3fb46c567450_5.context = .yes ∧ e.party check_3fb46c567450_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3fb46c567450_5.action = .yes ∧ qualification check_3fb46c567450_5 e = .yes :=
  review_iff check_3fb46c567450_5 e
example : tests check_3fb46c567450_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第二十八条（节选）　水土保持设施所有权人、使用权人或者有关管理单位，应当加强对水土保持设施的管理与维护，落实管护责任，保障其功能正常发挥。
适用语境与履行义务
-/
def check_30cb59a90895_28 : Rule :=
  ⟨"水土保持设施所有权人、使用权人或者有关管理单位", "水土保持设施所有权人、使用权人或者有关管理单位", "", "加强对水土保持设施的管理与维护，落实管护责任，保障其功能正常发挥", .duty⟩
theorem rule_30cb59a90895_28 (e : Evidence) :
    review check_30cb59a90895_28 e = outcome check_30cb59a90895_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_30cb59a90895_28.context = .yes ∧ e.party check_30cb59a90895_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30cb59a90895_28.action = .yes ∧ qualification check_30cb59a90895_28 e = .yes :=
  review_iff check_30cb59a90895_28 e
example : tests check_30cb59a90895_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第三十二条（节选）　加油站、采油厂等的地下油罐应当使用双层罐或者采取建造防渗池等其他有效措施，并进行防渗漏监测，防止地下水污染。
适用语境与履行义务
-/
def check_8979e7549857_32 : Rule :=
  ⟨"加油站、采油厂等的地下油罐", "加油站、采油厂等的地下油罐", "", "使用双层罐或者采取建造防渗池等其他有效措施，并进行防渗漏监测，防止地下水污染", .duty⟩
theorem rule_8979e7549857_32 (e : Evidence) :
    review check_8979e7549857_32 e = outcome check_8979e7549857_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_8979e7549857_32.context = .yes ∧ e.party check_8979e7549857_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8979e7549857_32.action = .yes ∧ qualification check_8979e7549857_32 e = .yes :=
  review_iff check_8979e7549857_32 e
example : tests check_8979e7549857_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第二十五条（节选）　新建公共场所、公共建筑、住宅小区应当按照有关标准，规划和配套建设电动自行车、电动摩托车以及电力驱动三轮车、四轮车集中停放场所和充电设施，与主体工程同步设计、同步建设、同步验收，并按照规定同步交付使用。
适用语境与履行义务
-/
def check_ca9dd422bfcd_25 : Rule :=
  ⟨"新建公共场所、公共建筑、住宅小区", "新建公共场所、公共建筑、住宅小区", "", "按照有关标准，规划和配套建设电动自行车、电动摩托车以及电力驱动三轮车、四轮车集中停放场所和充电设施，与主体工程同步设计、同步建设、同步验收，并按照规定同步交付使用", .duty⟩
theorem rule_ca9dd422bfcd_25 (e : Evidence) :
    review check_ca9dd422bfcd_25 e = outcome check_ca9dd422bfcd_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca9dd422bfcd_25.context = .yes ∧ e.party check_ca9dd422bfcd_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca9dd422bfcd_25.action = .yes ∧ qualification check_ca9dd422bfcd_25 e = .yes :=
  review_iff check_ca9dd422bfcd_25 e
example : tests check_ca9dd422bfcd_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第四十九条（节选）　有关单位应当予以配合。
适用语境与履行义务
-/
def check_ca9dd422bfcd_49 : Rule :=
  ⟨"有关单位", "有关单位", "", "予以配合", .duty⟩
theorem rule_ca9dd422bfcd_49 (e : Evidence) :
    review check_ca9dd422bfcd_49 e = outcome check_ca9dd422bfcd_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca9dd422bfcd_49.context = .yes ∧ e.party check_ca9dd422bfcd_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca9dd422bfcd_49.action = .yes ∧ qualification check_ca9dd422bfcd_49 e = .yes :=
  review_iff check_ca9dd422bfcd_49 e
example : tests check_ca9dd422bfcd_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第三十五条（节选）　县级以上人民政府民政、人力资源社会保障、教育等部门以及工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织，应当与社区矫正机构加强信息互联互通，通过全省一体化大数据平台依法共享相关信息。
适用语境与履行义务
-/
def check_510e976a94a3_35 : Rule :=
  ⟨"县级以上人民政府民政、人力资源社会保障、教育等部门以及工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织", "县级以上人民政府民政、人力资源社会保障、教育等部门以及工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织", "", "与社区矫正机构加强信息互联互通，通过全省一体化大数据平台依法共享相关信息", .duty⟩
theorem rule_510e976a94a3_35 (e : Evidence) :
    review check_510e976a94a3_35 e = outcome check_510e976a94a3_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_510e976a94a3_35.context = .yes ∧ e.party check_510e976a94a3_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_510e976a94a3_35.action = .yes ∧ qualification check_510e976a94a3_35 e = .yes :=
  review_iff check_510e976a94a3_35 e
example : tests check_510e976a94a3_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文节选
第三十九条（节选）　粮食运输的容器、工具和包装材料应当安全无害，保持清洁。
适用语境与履行义务
-/
def check_3d89f5a2f877_39 : Rule :=
  ⟨"粮食运输的容器、工具和包装材料", "粮食运输的容器、工具和包装材料", "", "安全无害，保持清洁", .duty⟩
theorem rule_3d89f5a2f877_39 (e : Evidence) :
    review check_3d89f5a2f877_39 e = outcome check_3d89f5a2f877_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_3d89f5a2f877_39.context = .yes ∧ e.party check_3d89f5a2f877_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3d89f5a2f877_39.action = .yes ∧ qualification check_3d89f5a2f877_39 e = .yes :=
  review_iff check_3d89f5a2f877_39 e
example : tests check_3d89f5a2f877_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf592ff24d07
原文节选
第九条（节选）　县级以上行政区的基本统计资料，未经县级以上人民政府统计机构批准，任何单位和个人不得擅自编制、公布和翻印。
适用语境与禁止行为
-/
def check_4a8782d81a4a_9 : Rule :=
  ⟨"县级以上行政区的基本统计资料，未经县级以上人民政府统计机构批准", "任何单位和个人", "", "擅自编制、公布和翻印", .ban⟩
theorem rule_4a8782d81a4a_9 (e : Evidence) :
    review check_4a8782d81a4a_9 e = outcome check_4a8782d81a4a_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_4a8782d81a4a_9.context = .yes ∧ e.party check_4a8782d81a4a_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4a8782d81a4a_9.action = .yes ∧ qualification check_4a8782d81a4a_9 e = .yes :=
  review_iff check_4a8782d81a4a_9 e
example : tests check_4a8782d81a4a_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《山东省胶东调水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01eceb7283c74
原文节选
第十八条（节选）　胶东调水水质应当不低于国家规定的地表水环境质量Ⅲ类水质标准。
适用语境与履行义务
-/
def check_9575b7730ced_18 : Rule :=
  ⟨"胶东调水水质", "胶东调水水质", "", "不低于国家规定的地表水环境质量Ⅲ类水质标准", .duty⟩
theorem rule_9575b7730ced_18 (e : Evidence) :
    review check_9575b7730ced_18 e = outcome check_9575b7730ced_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_9575b7730ced_18.context = .yes ∧ e.party check_9575b7730ced_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9575b7730ced_18.action = .yes ∧ qualification check_9575b7730ced_18 e = .yes :=
  review_iff check_9575b7730ced_18 e
example : tests check_9575b7730ced_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889739f4054
原文节选
第五条（节选）　广播、电视、报刊等新闻单位应当对遗体捐献工作进行公益性宣传。
适用语境与履行义务
-/
def check_f5adfa62d31a_5 : Rule :=
  ⟨"广播、电视、报刊等新闻单位", "广播、电视、报刊等新闻单位", "", "对遗体捐献工作进行公益性宣传", .duty⟩
theorem rule_f5adfa62d31a_5 (e : Evidence) :
    review check_f5adfa62d31a_5 e = outcome check_f5adfa62d31a_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5adfa62d31a_5.context = .yes ∧ e.party check_f5adfa62d31a_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5adfa62d31a_5.action = .yes ∧ qualification check_f5adfa62d31a_5 e = .yes :=
  review_iff check_f5adfa62d31a_5 e
example : tests check_f5adfa62d31a_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第三十五条（节选）　建筑物、构筑物、杆塔等倒伏后危及铁路安全的，铁路运输企业可以先行采取处置措施，并告知产权人或者管理人。
适用语境与选择办理
-/
def check_643007594580_35 : Rule :=
  ⟨"建筑物、构筑物、杆塔等倒伏后危及铁路安全的", "铁路运输企业", "", "先行采取处置措施，并告知产权人或者管理人", .choice⟩
theorem rule_643007594580_35 (e : Evidence) :
    review check_643007594580_35 e = outcome check_643007594580_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_643007594580_35.context = .yes ∧ e.party check_643007594580_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_643007594580_35.action = .yes ∧ qualification check_643007594580_35 e = .yes :=
  review_iff check_643007594580_35 e
example : tests check_643007594580_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《山东省青岛西海岸新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f0226bc0
原文节选
第二十条（节选）　西海岸新区应当加强海洋科研领域国际国内合作，推进海洋前沿领域创新突破，建设海洋科技创新中心，培育涉海产业技术创新联盟，为海洋产业创新发展提供技术支撑。
适用语境与履行义务
-/
def check_6408202c07ad_20 : Rule :=
  ⟨"西海岸新区", "西海岸新区", "", "加强海洋科研领域国际国内合作，推进海洋前沿领域创新突破，建设海洋科技创新中心，培育涉海产业技术创新联盟，为海洋产业创新发展提供技术支撑", .duty⟩
theorem rule_6408202c07ad_20 (e : Evidence) :
    review check_6408202c07ad_20 e = outcome check_6408202c07ad_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_6408202c07ad_20.context = .yes ∧ e.party check_6408202c07ad_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6408202c07ad_20.action = .yes ∧ qualification check_6408202c07ad_20 e = .yes :=
  review_iff check_6408202c07ad_20 e
example : tests check_6408202c07ad_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第二十四条（节选）　学校、未成年人的父母或者其他监护人应当教育引导未成年人参加有益身心健康的活动，科学、文明、安全、合理使用网络，预防和干预未成年人沉迷网络。
适用语境与履行义务
-/
def check_0384efc776c0_24 : Rule :=
  ⟨"学校、未成年人的父母或者其他监护人", "学校、未成年人的父母或者其他监护人", "", "教育引导未成年人参加有益身心健康的活动，科学、文明、安全、合理使用网络，预防和干预未成年人沉迷网络", .duty⟩
theorem rule_0384efc776c0_24 (e : Evidence) :
    review check_0384efc776c0_24 e = outcome check_0384efc776c0_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_0384efc776c0_24.context = .yes ∧ e.party check_0384efc776c0_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0384efc776c0_24.action = .yes ∧ qualification check_0384efc776c0_24 e = .yes :=
  review_iff check_0384efc776c0_24 e
example : tests check_0384efc776c0_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第七条（节选）　县（市、区）人民政府应当建立健全食品小作坊、小餐饮和食品摊点食品安全举报奖励制度。
适用语境与履行义务
-/
def check_9ca261700e48_7 : Rule :=
  ⟨"县（市、区）人民政府", "县（市、区）人民政府", "", "建立健全食品小作坊、小餐饮和食品摊点食品安全举报奖励制度", .duty⟩
theorem rule_9ca261700e48_7 (e : Evidence) :
    review check_9ca261700e48_7 e = outcome check_9ca261700e48_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_9ca261700e48_7.context = .yes ∧ e.party check_9ca261700e48_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9ca261700e48_7.action = .yes ∧ qualification check_9ca261700e48_7 e = .yes :=
  review_iff check_9ca261700e48_7 e
example : tests check_9ca261700e48_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省高速公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da083a18ef
原文节选
第四条（节选）　省人民政府有关部门和高速公路沿线人民政府应当协助做好高速公路管理工作。
适用语境与履行义务
-/
def check_f7c97ebb36e0_4 : Rule :=
  ⟨"省人民政府有关部门和高速公路沿线人民政府", "省人民政府有关部门和高速公路沿线人民政府", "", "协助做好高速公路管理工作", .duty⟩
theorem rule_f7c97ebb36e0_4 (e : Evidence) :
    review check_f7c97ebb36e0_4 e = outcome check_f7c97ebb36e0_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_f7c97ebb36e0_4.context = .yes ∧ e.party check_f7c97ebb36e0_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f7c97ebb36e0_4.action = .yes ∧ qualification check_f7c97ebb36e0_4 e = .yes :=
  review_iff check_f7c97ebb36e0_4 e
example : tests check_f7c97ebb36e0_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省黄河三角洲生态保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9cc6320d7c
原文节选
第十六条（节选）　黄河三角洲所在地设区的市、县（市、区）人民政府应当严格落实省人民政府批准的地下水超采综合治理方案，加强地下水开采管理。
适用语境与履行义务
-/
def check_f5922f2417db_16 : Rule :=
  ⟨"黄河三角洲所在地设区的市、县（市、区）人民政府", "黄河三角洲所在地设区的市、县（市、区）人民政府", "", "严格落实省人民政府批准的地下水超采综合治理方案，加强地下水开采管理", .duty⟩
theorem rule_f5922f2417db_16 (e : Evidence) :
    review check_f5922f2417db_16 e = outcome check_f5922f2417db_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_f5922f2417db_16.context = .yes ∧ e.party check_f5922f2417db_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f5922f2417db_16.action = .yes ∧ qualification check_f5922f2417db_16 e = .yes :=
  review_iff check_f5922f2417db_16 e
example : tests check_f5922f2417db_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第二十二条（节选）　泰山风景名胜区及其外围保护地带的建设项目，其布局、高度、体量、造型和色彩等必须注重保持泰山特色，与周围景观和环境相协调。
适用语境与履行义务
-/
def check_d05e811d8f05_22 : Rule :=
  ⟨"泰山风景名胜区及其外围保护地带的建设项目", "其布局、高度、体量、造型和色彩等", "", "注重保持泰山特色，与周围景观和环境相协调", .duty⟩
theorem rule_d05e811d8f05_22 (e : Evidence) :
    review check_d05e811d8f05_22 e = outcome check_d05e811d8f05_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_d05e811d8f05_22.context = .yes ∧ e.party check_d05e811d8f05_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d05e811d8f05_22.action = .yes ∧ qualification check_d05e811d8f05_22 e = .yes :=
  review_iff check_d05e811d8f05_22 e
example : tests check_d05e811d8f05_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
