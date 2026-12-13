import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《内蒙古自治区人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae35a4a623b2
原文节选
第三十九条（节选）　旗县级以上人民政府组织开展专家服务基层活动，推动教育、医疗卫生、科技等重点领域专家人才服务基层一线，推动乡村振兴。
明示公共机构与工作事项核对
-/
def check_1ae0a7d47f2d_39 : Rule :=
  ⟨"旗县级以上人民政府", "组织开展专家服务基层活动，推动教育、医疗卫生、科技等重点领域专家人才服务基层一线，推动乡村振兴", .responsible⟩
theorem rule_1ae0a7d47f2d_39 (e : Evidence) :
    review check_1ae0a7d47f2d_39 e = finding check_1ae0a7d47f2d_39.role true ↔ e.sameCase = true ∧
    e.identity check_1ae0a7d47f2d_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1ae0a7d47f2d_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1ae0a7d47f2d_39.office check_1ae0a7d47f2d_39.remit = .yes :=
  seen_iff check_1ae0a7d47f2d_39 e
example : tests check_1ae0a7d47f2d_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第十一条（节选）　常务委员会根据自治区人民检察院检察长提名，决定自治区人民检察院分院、地区人民检察院检察长的任免，任免自治区人民检察院、自治区人民检察院分院、地区人民检察院副检察长、检察委员会委员、检察员，铁路运输基层检察院检察长、副检察长、检察委员会委员、检察员，批准任免设区的市、盟辖旗（县、不设区的市）人民检察院检察长。
明示公共机构与工作事项核对
-/
def check_297a9f0ac344_11 : Rule :=
  ⟨"常务委员会", "根据自治区人民检察院检察长提名，决定自治区人民检察院分院、地区人民检察院检察长的任免，任免自治区人民检察院、自治区人民检察院分院、地区人民检察院副检察长、检察委员会委员、检察员，铁路运输基层检察院检察长、副检察长、检察委员会委员、检察员，批准任免设区的市、盟辖旗（县、不设区的市）人民检察院检察长", .responsible⟩
theorem rule_297a9f0ac344_11 (e : Evidence) :
    review check_297a9f0ac344_11 e = finding check_297a9f0ac344_11.role true ↔ e.sameCase = true ∧
    e.identity check_297a9f0ac344_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_297a9f0ac344_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_297a9f0ac344_11.office check_297a9f0ac344_11.remit = .yes :=
  seen_iff check_297a9f0ac344_11 e
example : tests check_297a9f0ac344_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第十四条（节选）　常务委员会根据主任会议提名，在常务委员会组成人员中任免自治区人民代表大会常务委员会代表资格审查委员会主任委员、副主任委员、委员。
明示公共机构与工作事项核对
-/
def check_297a9f0ac344_14 : Rule :=
  ⟨"常务委员会", "根据主任会议提名，在常务委员会组成人员中任免自治区人民代表大会常务委员会代表资格审查委员会主任委员、副主任委员、委员", .responsible⟩
theorem rule_297a9f0ac344_14 (e : Evidence) :
    review check_297a9f0ac344_14 e = finding check_297a9f0ac344_14.role true ↔ e.sameCase = true ∧
    e.identity check_297a9f0ac344_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_297a9f0ac344_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_297a9f0ac344_14.office check_297a9f0ac344_14.remit = .yes :=
  seen_iff check_297a9f0ac344_14 e
example : tests check_297a9f0ac344_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第九条（节选）　常务委员会制定和批准的地方性法规，报全国人民代表大会常务委员会和国务院备案。
明示公共机构与工作事项核对
-/
def check_3f6593e7d9cb_9 : Rule :=
  ⟨"常务委员会", "制定和批准的地方性法规，报全国人民代表大会常务委员会和国务院备案", .responsible⟩
theorem rule_3f6593e7d9cb_9 (e : Evidence) :
    review check_3f6593e7d9cb_9 e = finding check_3f6593e7d9cb_9.role true ↔ e.sameCase = true ∧
    e.identity check_3f6593e7d9cb_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3f6593e7d9cb_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3f6593e7d9cb_9.office check_3f6593e7d9cb_9.remit = .yes :=
  seen_iff check_3f6593e7d9cb_9 e
example : tests check_3f6593e7d9cb_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会询问和质询的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e362e52267
原文节选
第三条（节选）　常务委员会开展询问和质询的情况，向社会公开。
明示公共机构与工作事项核对
-/
def check_84ac6b8d23b8_3 : Rule :=
  ⟨"常务委员会", "开展询问和质询的情况，向社会公开", .responsible⟩
theorem rule_84ac6b8d23b8_3 (e : Evidence) :
    review check_84ac6b8d23b8_3 e = finding check_84ac6b8d23b8_3.role true ↔ e.sameCase = true ∧
    e.identity check_84ac6b8d23b8_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84ac6b8d23b8_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84ac6b8d23b8_3.office check_84ac6b8d23b8_3.remit = .yes :=
  seen_iff check_84ac6b8d23b8_3 e
example : tests check_84ac6b8d23b8_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第三十条（节选）　旗县级以上人民政府审计部门依法对政府、国有企业投资项目资金拨付、资金管理和使用等与保障农民工工资支付相关情况进行审计监督。
明示公共机构与工作事项核对
-/
def check_fc13c1e6f29c_30 : Rule :=
  ⟨"旗县级以上人民政府审计部门", "依法对政府、国有企业投资项目资金拨付、资金管理和使用等与保障农民工工资支付相关情况进行审计监督", .responsible⟩
theorem rule_fc13c1e6f29c_30 (e : Evidence) :
    review check_fc13c1e6f29c_30 e = finding check_fc13c1e6f29c_30.role true ↔ e.sameCase = true ∧
    e.identity check_fc13c1e6f29c_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fc13c1e6f29c_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fc13c1e6f29c_30.office check_fc13c1e6f29c_30.remit = .yes :=
  seen_iff check_fc13c1e6f29c_30 e
example : tests check_fc13c1e6f29c_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第四十九条（节选）　旗县级以上的地方各级人民代表大会常务委员会或者苏木乡级人民代表大会主席团根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单。
明示公共机构与工作事项核对
-/
def check_7af522fa468a_49 : Rule :=
  ⟨"旗县级以上的地方各级人民代表大会常务委员会或者苏木乡级人民代表大会主席团", "根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单", .responsible⟩
theorem rule_7af522fa468a_49 (e : Evidence) :
    review check_7af522fa468a_49 e = finding check_7af522fa468a_49.role true ↔ e.sameCase = true ∧
    e.identity check_7af522fa468a_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7af522fa468a_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7af522fa468a_49.office check_7af522fa468a_49.remit = .yes :=
  seen_iff check_7af522fa468a_49 e
example : tests check_7af522fa468a_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第三十六条（节选）　盟行政公署、设区的市以上人民政府生态环境主管部门会同有关部门在噪声敏感建筑物集中区域及其附近的街道、广场、公园设置噪声自动监测和显示设施，公布区域环境噪声限值。
明示公共机构与工作事项核对
-/
def check_66d365ca3cf3_36 : Rule :=
  ⟨"盟行政公署、设区的市以上人民政府生态环境主管部门", "会同有关部门在噪声敏感建筑物集中区域及其附近的街道、广场、公园设置噪声自动监测和显示设施，公布区域环境噪声限值", .responsible⟩
theorem rule_66d365ca3cf3_36 (e : Evidence) :
    review check_66d365ca3cf3_36 e = finding check_66d365ca3cf3_36.role true ↔ e.sameCase = true ∧
    e.identity check_66d365ca3cf3_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66d365ca3cf3_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66d365ca3cf3_36.office check_66d365ca3cf3_36.remit = .yes :=
  seen_iff check_66d365ca3cf3_36 e
example : tests check_66d365ca3cf3_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第八条（节选）　盟行政公署、设区的市以上人民政府编制固体废物污染防治规划，统筹规划、建设固体废物集中收集、贮存、转运、利用、集中处置等设施、场所，推动固体废物污染防治工作。
明示公共机构与工作事项核对
-/
def check_36263f3e8730_8 : Rule :=
  ⟨"盟行政公署、设区的市以上人民政府", "编制固体废物污染防治规划，统筹规划、建设固体废物集中收集、贮存、转运、利用、集中处置等设施、场所，推动固体废物污染防治工作", .responsible⟩
theorem rule_36263f3e8730_8 (e : Evidence) :
    review check_36263f3e8730_8 e = finding check_36263f3e8730_8.role true ↔ e.sameCase = true ∧
    e.identity check_36263f3e8730_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36263f3e8730_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36263f3e8730_8.office check_36263f3e8730_8.remit = .yes :=
  seen_iff check_36263f3e8730_8 e
example : tests check_36263f3e8730_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第六条（节选）　盟行政公署、设区的市以上人民政府生态环境主管部门对本行政区域土壤污染防治工作实施统一监督管理。
明示公共机构与工作事项核对
-/
def check_9e57b1f6a8cd_6 : Rule :=
  ⟨"盟行政公署、设区的市以上人民政府生态环境主管部门", "对本行政区域土壤污染防治工作实施统一监督管理", .responsible⟩
theorem rule_9e57b1f6a8cd_6 (e : Evidence) :
    review check_9e57b1f6a8cd_6 e = finding check_9e57b1f6a8cd_6.role true ↔ e.sameCase = true ∧
    e.identity check_9e57b1f6a8cd_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9e57b1f6a8cd_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9e57b1f6a8cd_6.office check_9e57b1f6a8cd_6.remit = .yes :=
  seen_iff check_9e57b1f6a8cd_6 e
example : tests check_9e57b1f6a8cd_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第三条（节选）　生活垃圾管理坚持政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则。
明示公共机构与工作事项核对
-/
def check_e14b1fca1121_3 : Rule :=
  ⟨"生活垃圾管理坚持政府", "推动、全民参与、城乡统筹、因地制宜、简便易行的原则", .responsible⟩
theorem rule_e14b1fca1121_3 (e : Evidence) :
    review check_e14b1fca1121_3 e = finding check_e14b1fca1121_3.role true ↔ e.sameCase = true ∧
    e.identity check_e14b1fca1121_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e14b1fca1121_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e14b1fca1121_3.office check_e14b1fca1121_3.remit = .yes :=
  seen_iff check_e14b1fca1121_3 e
example : tests check_e14b1fca1121_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第十一条（节选）　盟行政公署、设区的市以上人民政府依据重污染天气预报信息，进行综合研判，确定预警等级并及时发出预警。
明示公共机构与工作事项核对
-/
def check_d4b55fb3a4a9_11 : Rule :=
  ⟨"盟行政公署、设区的市以上人民政府", "依据重污染天气预报信息，进行综合研判，确定预警等级并及时发出预警", .responsible⟩
theorem rule_d4b55fb3a4a9_11 (e : Evidence) :
    review check_d4b55fb3a4a9_11 e = finding check_d4b55fb3a4a9_11.role true ↔ e.sameCase = true ∧
    e.identity check_d4b55fb3a4a9_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d4b55fb3a4a9_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d4b55fb3a4a9_11.office check_d4b55fb3a4a9_11.remit = .yes :=
  seen_iff check_d4b55fb3a4a9_11 e
example : tests check_d4b55fb3a4a9_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第三十九条（节选）　旗县级以上人民政府体育、发展改革、民政部门支持体育组织在促进职业体育发展、培育市场主体、扩大市场供给、加强行业治理等方面发挥作用。
明示公共机构与工作事项核对
-/
def check_35eaa63dfc74_39 : Rule :=
  ⟨"旗县级以上人民政府体育、发展改革、民政部门", "支持体育组织在促进职业体育发展、培育市场主体、扩大市场供给、加强行业治理等方面发挥作用", .responsible⟩
theorem rule_35eaa63dfc74_39 (e : Evidence) :
    review check_35eaa63dfc74_39 e = finding check_35eaa63dfc74_39.role true ↔ e.sameCase = true ∧
    e.identity check_35eaa63dfc74_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_35eaa63dfc74_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_35eaa63dfc74_39.office check_35eaa63dfc74_39.remit = .yes :=
  seen_iff check_35eaa63dfc74_39 e
example : tests check_35eaa63dfc74_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b7922ae1ff8
原文节选
第二十一条（节选）　卫生健康主管部门对托儿所、幼儿园的卫生保健工作实行统一管理和监督。
明示公共机构与工作事项核对
-/
def check_1465f11e94df_21 : Rule :=
  ⟨"卫生健康主管部门", "对托儿所、幼儿园的卫生保健工作实行统一管理和监督", .responsible⟩
theorem rule_1465f11e94df_21 (e : Evidence) :
    review check_1465f11e94df_21 e = finding check_1465f11e94df_21.role true ↔ e.sameCase = true ∧
    e.identity check_1465f11e94df_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1465f11e94df_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1465f11e94df_21.office check_1465f11e94df_21.remit = .yes :=
  seen_iff check_1465f11e94df_21 e
example : tests check_1465f11e94df_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区建设国家重要农畜产品生产基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fcdedb634478
原文节选
第五十四条（节选）　各级人民政府支持发展农牧民专业合作社、家庭农牧场等新型农牧业经营主体，鼓励农牧民专业合作社兴办企业发展农畜产品生产加工，建立健全新型农牧业经营主体指导服务体系，健全完善利益联结机制，推动建立龙头企业引领、农牧民专业合作社和家庭农牧场跟进、小农牧户参与的产业化联合体，做大做强新型经营主体。
明示公共机构与工作事项核对
-/
def check_27724aaca072_54 : Rule :=
  ⟨"各级人民政府", "支持发展农牧民专业合作社、家庭农牧场等新型农牧业经营主体，鼓励农牧民专业合作社兴办企业发展农畜产品生产加工，建立健全新型农牧业经营主体指导服务体系，健全完善利益联结机制，推动建立龙头企业引领、农牧民专业合作社和家庭农牧场跟进、小农牧户参与的产业化联合体，做大做强新型经营主体", .responsible⟩
theorem rule_27724aaca072_54 (e : Evidence) :
    review check_27724aaca072_54 e = finding check_27724aaca072_54.role true ↔ e.sameCase = true ∧
    e.identity check_27724aaca072_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_27724aaca072_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_27724aaca072_54.office check_27724aaca072_54.remit = .yes :=
  seen_iff check_27724aaca072_54 e
example : tests check_27724aaca072_54 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第四条（节选）　旗县级以上人民政府对本行政区域内湿地保护负责，将湿地保护纳入国民经济和社会发展规划，加强湿地保护协调工作，研究解决湿地保护工作中的重大问题，并将开展湿地保护工作所需经费按照事权划分原则列入财政预算。
明示公共机构与工作事项核对
-/
def check_a1bf5b9fc344_4 : Rule :=
  ⟨"旗县级以上人民政府", "对本行政区域内湿地保护负责，将湿地保护纳入国民经济和社会发展规划，加强湿地保护协调工作，研究解决湿地保护工作中的重大问题，并将开展湿地保护工作所需经费按照事权划分原则列入财政预算", .responsible⟩
theorem rule_a1bf5b9fc344_4 (e : Evidence) :
    review check_a1bf5b9fc344_4 e = finding check_a1bf5b9fc344_4.role true ↔ e.sameCase = true ∧
    e.identity check_a1bf5b9fc344_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1bf5b9fc344_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1bf5b9fc344_4.office check_a1bf5b9fc344_4.remit = .yes :=
  seen_iff check_a1bf5b9fc344_4 e
example : tests check_a1bf5b9fc344_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第五条（节选）　旗县级以上人民政府对设立在本行政区域内不属于本级人民政府的行政执法部门的行政执法情况依法进行监督。
明示公共机构与工作事项核对
-/
def check_b978bc9677f3_5 : Rule :=
  ⟨"旗县级以上人民政府", "对设立在本行政区域内不属于本级人民政府的行政执法部门的行政执法情况依法进行监督", .responsible⟩
theorem rule_b978bc9677f3_5 (e : Evidence) :
    review check_b978bc9677f3_5 e = finding check_b978bc9677f3_5.role true ↔ e.sameCase = true ∧
    e.identity check_b978bc9677f3_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b978bc9677f3_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b978bc9677f3_5.office check_b978bc9677f3_5.remit = .yes :=
  seen_iff check_b978bc9677f3_5 e
example : tests check_b978bc9677f3_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第三条（节选）　旗县级以上人民政府市场监督管理部门对本行政区域内的计量工作进行监督管理。
明示公共机构与工作事项核对
-/
def check_67c8054eef66_3 : Rule :=
  ⟨"旗县级以上人民政府市场监督管理部门", "对本行政区域内的计量工作进行监督管理", .responsible⟩
theorem rule_67c8054eef66_3 (e : Evidence) :
    review check_67c8054eef66_3 e = finding check_67c8054eef66_3.role true ↔ e.sameCase = true ∧
    e.identity check_67c8054eef66_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_67c8054eef66_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_67c8054eef66_3.office check_67c8054eef66_3.remit = .yes :=
  seen_iff check_67c8054eef66_3 e
example : tests check_67c8054eef66_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
