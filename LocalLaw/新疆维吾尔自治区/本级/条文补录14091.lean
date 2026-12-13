import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第三十九条（节选）　工商联、文联、社科联、学会、协会、基金会等各类社会团体和社会组织应当根据自身的特点和优势，做好去极端化工作。
机构身份与应办事项记录
-/
def check_5d58f533b518_39 : Rule :=
  ⟨"工商联、文联、社科联、学会、协会、基金会等各类社会团体和社会组织", "根据自身的特点和优势，做好去极端化工作", .duty⟩
theorem rule_5d58f533b518_39 (e : Evidence) :
    review check_5d58f533b518_39 e = finding check_5d58f533b518_39.role true ↔ e.sameCase = true ∧
    e.identity check_5d58f533b518_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d58f533b518_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d58f533b518_39.office check_5d58f533b518_39.remit = .yes :=
  seen_iff check_5d58f533b518_39 e
example : tests check_5d58f533b518_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第四十一条（节选）　各级党校、行政学院、社会主义学院以及各类培训机构应当加强去极端化教育培训，推动去极端化宣讲教育进农村、进牧区、进社区、进企业。
机构身份与应办事项记录
-/
def check_5d58f533b518_41 : Rule :=
  ⟨"各级党校、行政学院、社会主义学院以及各类培训机构", "加强去极端化教育培训，推动去极端化宣讲教育进农村、进牧区、进社区、进企业", .duty⟩
theorem rule_5d58f533b518_41 (e : Evidence) :
    review check_5d58f533b518_41 e = finding check_5d58f533b518_41.role true ↔ e.sameCase = true ∧
    e.identity check_5d58f533b518_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d58f533b518_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d58f533b518_41.office check_5d58f533b518_41.remit = .yes :=
  seen_iff check_5d58f533b518_41 e
example : tests check_5d58f533b518_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区去极端化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c59fd61e3171
原文节选
第四十二条（节选）　高等院校及有关社科研究机构应当加强民族宗教理论和政策研究，加强去极端化研究。
机构身份与应办事项记录
-/
def check_5d58f533b518_42 : Rule :=
  ⟨"高等院校及有关社科研究机构", "加强民族宗教理论和政策研究，加强去极端化研究", .duty⟩
theorem rule_5d58f533b518_42 (e : Evidence) :
    review check_5d58f533b518_42 e = finding check_5d58f533b518_42.role true ↔ e.sameCase = true ∧
    e.identity check_5d58f533b518_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d58f533b518_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d58f533b518_42.office check_5d58f533b518_42.remit = .yes :=
  seen_iff check_5d58f533b518_42 e
example : tests check_5d58f533b518_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区县级以下人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb518d5c45f30
原文节选
第三十九条（节选）　选举委员会应当根据各选区选民分布状况，按照方便选民投票的原则设立投票站，进行选举。
机构身份与应办事项记录
-/
def check_2661f2031802_39 : Rule :=
  ⟨"选举委员会", "根据各选区选民分布状况，按照方便选民投票的原则设立投票站，进行选举", .duty⟩
theorem rule_2661f2031802_39 (e : Evidence) :
    review check_2661f2031802_39 e = finding check_2661f2031802_39.role true ↔ e.sameCase = true ∧
    e.identity check_2661f2031802_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2661f2031802_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2661f2031802_39.office check_2661f2031802_39.remit = .yes :=
  seen_iff check_2661f2031802_39 e
example : tests check_2661f2031802_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第四条（节选）　县级以上人民政府应当加强对发展规划编制、实施和相关管理工作的组织领导。
机构身份与应办事项记录
-/
def check_5d7268523e8a_4 : Rule :=
  ⟨"县级以上人民政府", "加强对发展规划编制、实施和相关管理工作的组织领导", .duty⟩
theorem rule_5d7268523e8a_4 (e : Evidence) :
    review check_5d7268523e8a_4 e = finding check_5d7268523e8a_4.role true ↔ e.sameCase = true ∧
    e.identity check_5d7268523e8a_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d7268523e8a_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d7268523e8a_4.office check_5d7268523e8a_4.remit = .yes :=
  seen_iff check_5d7268523e8a_4 e
example : tests check_5d7268523e8a_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第五条（节选）　县级以上人民政府应当将发展规划编制和管理经费纳入本级财政预算。
机构身份与应办事项记录
-/
def check_5d7268523e8a_5 : Rule :=
  ⟨"县级以上人民政府", "将发展规划编制和管理经费纳入本级财政预算", .duty⟩
theorem rule_5d7268523e8a_5 (e : Evidence) :
    review check_5d7268523e8a_5 e = finding check_5d7268523e8a_5.role true ↔ e.sameCase = true ∧
    e.identity check_5d7268523e8a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d7268523e8a_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d7268523e8a_5.office check_5d7268523e8a_5.remit = .yes :=
  seen_iff check_5d7268523e8a_5 e
example : tests check_5d7268523e8a_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第三十三条（节选）　县级以上人民政府及其有关部门应当依据发展规划进行项目管理。
机构身份与应办事项记录
-/
def check_5d7268523e8a_33 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "依据发展规划进行项目管理", .duty⟩
theorem rule_5d7268523e8a_33 (e : Evidence) :
    review check_5d7268523e8a_33 e = finding check_5d7268523e8a_33.role true ↔ e.sameCase = true ∧
    e.identity check_5d7268523e8a_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d7268523e8a_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d7268523e8a_33.office check_5d7268523e8a_33.remit = .yes :=
  seen_iff check_5d7268523e8a_33 e
example : tests check_5d7268523e8a_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第三十七条（节选）　县级以上人民政府有关部门应当加强对发展规划实施情况的检查，及时纠正违反发展规划的行为。
机构身份与应办事项记录
-/
def check_5d7268523e8a_37 : Rule :=
  ⟨"县级以上人民政府有关部门", "加强对发展规划实施情况的检查，及时纠正违反发展规划的行为", .duty⟩
theorem rule_5d7268523e8a_37 (e : Evidence) :
    review check_5d7268523e8a_37 e = finding check_5d7268523e8a_37.role true ↔ e.sameCase = true ∧
    e.identity check_5d7268523e8a_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d7268523e8a_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d7268523e8a_37.office check_5d7268523e8a_37.remit = .yes :=
  seen_iff check_5d7268523e8a_37 e
example : tests check_5d7268523e8a_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第三十八条（节选）　县级以上人民政府应当健全科学合理的发展规划实施机制，完善监督管理手段，将发展规划实施情况纳入绩效评价与考核的内容。
机构身份与应办事项记录
-/
def check_5d7268523e8a_38 : Rule :=
  ⟨"县级以上人民政府", "健全科学合理的发展规划实施机制，完善监督管理手段，将发展规划实施情况纳入绩效评价与考核的内容", .duty⟩
theorem rule_5d7268523e8a_38 (e : Evidence) :
    review check_5d7268523e8a_38 e = finding check_5d7268523e8a_38.role true ↔ e.sameCase = true ∧
    e.identity check_5d7268523e8a_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d7268523e8a_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d7268523e8a_38.office check_5d7268523e8a_38.remit = .yes :=
  seen_iff check_5d7268523e8a_38 e
example : tests check_5d7268523e8a_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
原文节选
第三十九条（节选）　县级以上人民代表大会常务委员会应当加强对国民经济和社会发展总体规划、国民经济和社会发展年度计划实施情况的监督，对国民经济和社会发展总体规划的中期评估报告、国民经济和社会发展年度计划的半年执行情况报告进行审议。
机构身份与应办事项记录
-/
def check_5d7268523e8a_39 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "加强对国民经济和社会发展总体规划、国民经济和社会发展年度计划实施情况的监督，对国民经济和社会发展总体规划的中期评估报告、国民经济和社会发展年度计划的半年执行情况报告进行审议", .duty⟩
theorem rule_5d7268523e8a_39 (e : Evidence) :
    review check_5d7268523e8a_39 e = finding check_5d7268523e8a_39.role true ↔ e.sameCase = true ∧
    e.identity check_5d7268523e8a_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d7268523e8a_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d7268523e8a_39.office check_5d7268523e8a_39.remit = .yes :=
  seen_iff check_5d7268523e8a_39 e
example : tests check_5d7268523e8a_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第十一条（节选）　口岸所在地县级以上人民政府应当加强口岸综合交通体系建设，提高口岸通行能力，推动跨境交通基础设施互联互通。
机构身份与应办事项记录
-/
def check_a60e4d438bfa_11 : Rule :=
  ⟨"口岸所在地县级以上人民政府", "加强口岸综合交通体系建设，提高口岸通行能力，推动跨境交通基础设施互联互通", .duty⟩
theorem rule_a60e4d438bfa_11 (e : Evidence) :
    review check_a60e4d438bfa_11 e = finding check_a60e4d438bfa_11.role true ↔ e.sameCase = true ∧
    e.identity check_a60e4d438bfa_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a60e4d438bfa_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a60e4d438bfa_11.office check_a60e4d438bfa_11.remit = .yes :=
  seen_iff check_a60e4d438bfa_11 e
example : tests check_a60e4d438bfa_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第十二条（节选）　口岸所在地县级以上人民政府及交通运输、发展改革、铁路、民航、通信等部门和单位应当以跨境通道和口岸建设为重点，推动多式联运发展，建设一批集运输、仓储、包装、流通加工、配送等功能于一体的现代物流基地和物流中心，提升口岸集疏运能力。
机构身份与应办事项记录
-/
def check_a60e4d438bfa_12 : Rule :=
  ⟨"口岸所在地县级以上人民政府及交通运输、发展改革、铁路、民航、通信等部门和单位", "以跨境通道和口岸建设为重点，推动多式联运发展，建设一批集运输、仓储、包装、流通加工、配送等功能于一体的现代物流基地和物流中心，提升口岸集疏运能力", .duty⟩
theorem rule_a60e4d438bfa_12 (e : Evidence) :
    review check_a60e4d438bfa_12 e = finding check_a60e4d438bfa_12.role true ↔ e.sameCase = true ∧
    e.identity check_a60e4d438bfa_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a60e4d438bfa_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a60e4d438bfa_12.office check_a60e4d438bfa_12.remit = .yes :=
  seen_iff check_a60e4d438bfa_12 e
example : tests check_a60e4d438bfa_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第十三条（节选）　口岸所在地县级以上人民政府应当推进能源设施改造升级，根据口岸实际，实施口岸污染区治理、节能供暖改造，加快综合能源、清洁能源等基地建设。
机构身份与应办事项记录
-/
def check_a60e4d438bfa_13 : Rule :=
  ⟨"口岸所在地县级以上人民政府", "推进能源设施改造升级，根据口岸实际，实施口岸污染区治理、节能供暖改造，加快综合能源、清洁能源等基地建设", .duty⟩
theorem rule_a60e4d438bfa_13 (e : Evidence) :
    review check_a60e4d438bfa_13 e = finding check_a60e4d438bfa_13.role true ↔ e.sameCase = true ∧
    e.identity check_a60e4d438bfa_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a60e4d438bfa_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a60e4d438bfa_13.office check_a60e4d438bfa_13.remit = .yes :=
  seen_iff check_a60e4d438bfa_13 e
example : tests check_a60e4d438bfa_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第十六条（节选）　口岸所在地县级以上人民政府应当结合沿边地区城市建设与开发开放，优化城镇空间布局，有序发展特色口岸城市。
机构身份与应办事项记录
-/
def check_a60e4d438bfa_16 : Rule :=
  ⟨"口岸所在地县级以上人民政府", "结合沿边地区城市建设与开发开放，优化城镇空间布局，有序发展特色口岸城市", .duty⟩
theorem rule_a60e4d438bfa_16 (e : Evidence) :
    review check_a60e4d438bfa_16 e = finding check_a60e4d438bfa_16.role true ↔ e.sameCase = true ∧
    e.identity check_a60e4d438bfa_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a60e4d438bfa_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a60e4d438bfa_16.office check_a60e4d438bfa_16.remit = .yes :=
  seen_iff check_a60e4d438bfa_16 e
example : tests check_a60e4d438bfa_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第十九条（节选）　口岸所在地县级以上人民政府应当立足资源禀赋，完善口岸经济产业布局，推动产业链供应链国际合作，支持境内外、上下游产业联动发展、集群发展，促进区域融合、兵地融合，构建差异化的特色优势产业体系。
机构身份与应办事项记录
-/
def check_a60e4d438bfa_19 : Rule :=
  ⟨"口岸所在地县级以上人民政府", "立足资源禀赋，完善口岸经济产业布局，推动产业链供应链国际合作，支持境内外、上下游产业联动发展、集群发展，促进区域融合、兵地融合，构建差异化的特色优势产业体系", .duty⟩
theorem rule_a60e4d438bfa_19 (e : Evidence) :
    review check_a60e4d438bfa_19 e = finding check_a60e4d438bfa_19.role true ↔ e.sameCase = true ∧
    e.identity check_a60e4d438bfa_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a60e4d438bfa_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a60e4d438bfa_19.office check_a60e4d438bfa_19.remit = .yes :=
  seen_iff check_a60e4d438bfa_19 e
example : tests check_a60e4d438bfa_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第二十条（节选）　县级以上人民政府应当依托口岸优势推进油气生产加工、煤炭清洁高效利用、新型电力系统、绿色矿业及加工、先进制造和新材料等战略性新兴产业、粮油和食品加工、棉花和纺织服装、绿色畜牧产品和优质果蔬、文化和旅游、现代物流等特色优势产业发展，着力打造对外开放高地。
机构身份与应办事项记录
-/
def check_a60e4d438bfa_20 : Rule :=
  ⟨"县级以上人民政府", "依托口岸优势推进油气生产加工、煤炭清洁高效利用、新型电力系统、绿色矿业及加工、先进制造和新材料等战略性新兴产业、粮油和食品加工、棉花和纺织服装、绿色畜牧产品和优质果蔬、文化和旅游、现代物流等特色优势产业发展，着力打造对外开放高地", .duty⟩
theorem rule_a60e4d438bfa_20 (e : Evidence) :
    review check_a60e4d438bfa_20 e = finding check_a60e4d438bfa_20.role true ↔ e.sameCase = true ∧
    e.identity check_a60e4d438bfa_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a60e4d438bfa_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a60e4d438bfa_20.office check_a60e4d438bfa_20.remit = .yes :=
  seen_iff check_a60e4d438bfa_20 e
example : tests check_a60e4d438bfa_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第二十七条（节选）　口岸所在地县级以上人民政府应当推进法治政府建设，依法保护各类经营者的合法权益，保障各类经营者依法平等使用资金、技术、人力、自然资源等生产要素，公平参与市场竞争。
机构身份与应办事项记录
-/
def check_a60e4d438bfa_27 : Rule :=
  ⟨"口岸所在地县级以上人民政府", "推进法治政府建设，依法保护各类经营者的合法权益，保障各类经营者依法平等使用资金、技术、人力、自然资源等生产要素，公平参与市场竞争", .duty⟩
theorem rule_a60e4d438bfa_27 (e : Evidence) :
    review check_a60e4d438bfa_27 e = finding check_a60e4d438bfa_27.role true ↔ e.sameCase = true ∧
    e.identity check_a60e4d438bfa_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a60e4d438bfa_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a60e4d438bfa_27.office check_a60e4d438bfa_27.remit = .yes :=
  seen_iff check_a60e4d438bfa_27 e
example : tests check_a60e4d438bfa_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第三十条（节选）　口岸所在地县级以上人民政府应当按照国家有关规定，清理并公布涉企行政检查事项，合理确定行政检查方式，依法规范行政检查行为，防止重复检查、多头检查、随意检查等行为。
机构身份与应办事项记录
-/
def check_a60e4d438bfa_30 : Rule :=
  ⟨"口岸所在地县级以上人民政府", "按照国家有关规定，清理并公布涉企行政检查事项，合理确定行政检查方式，依法规范行政检查行为，防止重复检查、多头检查、随意检查等行为", .duty⟩
theorem rule_a60e4d438bfa_30 (e : Evidence) :
    review check_a60e4d438bfa_30 e = finding check_a60e4d438bfa_30.role true ↔ e.sameCase = true ∧
    e.identity check_a60e4d438bfa_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a60e4d438bfa_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a60e4d438bfa_30.office check_a60e4d438bfa_30.remit = .yes :=
  seen_iff check_a60e4d438bfa_30 e
example : tests check_a60e4d438bfa_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第三十一条（节选）　口岸所在地县级以上人民政府应当加强通关协调服务，推进口岸查验机构、口岸运营单位及有关部门加强通关各环节的联动协作、创新通关模式，及时协调处理影响通关效率和口岸运行的问题，促进跨境贸易便捷。
机构身份与应办事项记录
-/
def check_a60e4d438bfa_31 : Rule :=
  ⟨"口岸所在地县级以上人民政府", "加强通关协调服务，推进口岸查验机构、口岸运营单位及有关部门加强通关各环节的联动协作、创新通关模式，及时协调处理影响通关效率和口岸运行的问题，促进跨境贸易便捷", .duty⟩
theorem rule_a60e4d438bfa_31 (e : Evidence) :
    review check_a60e4d438bfa_31 e = finding check_a60e4d438bfa_31.role true ↔ e.sameCase = true ∧
    e.identity check_a60e4d438bfa_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a60e4d438bfa_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a60e4d438bfa_31.office check_a60e4d438bfa_31.remit = .yes :=
  seen_iff check_a60e4d438bfa_31 e
example : tests check_a60e4d438bfa_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第三十三条（节选）　口岸所在地县级以上人民政府应当落实外商投资准入前国民待遇加负面清单管理制度和跨境服务贸易负面清单管理制度，依法保障外资企业在要素获取、资质许可、标准制定、政府采购等方面的国民待遇，引导境外投资者参与口岸经济发展。
机构身份与应办事项记录
-/
def check_a60e4d438bfa_33 : Rule :=
  ⟨"口岸所在地县级以上人民政府", "落实外商投资准入前国民待遇加负面清单管理制度和跨境服务贸易负面清单管理制度，依法保障外资企业在要素获取、资质许可、标准制定、政府采购等方面的国民待遇，引导境外投资者参与口岸经济发展", .duty⟩
theorem rule_a60e4d438bfa_33 (e : Evidence) :
    review check_a60e4d438bfa_33 e = finding check_a60e4d438bfa_33.role true ↔ e.sameCase = true ∧
    e.identity check_a60e4d438bfa_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a60e4d438bfa_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a60e4d438bfa_33.office check_a60e4d438bfa_33.remit = .yes :=
  seen_iff check_a60e4d438bfa_33 e
example : tests check_a60e4d438bfa_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第三十四条（节选）　县级以上人民政府应当提升对外投资管理服务水平，组织发展改革、商务、金融管理、司法行政等部门开展境外投资政策、金融、法律实务等业务知识培训，引导在境外投资经营的企业及其外派人员维护自身合法权益。
机构身份与应办事项记录
-/
def check_a60e4d438bfa_34 : Rule :=
  ⟨"县级以上人民政府", "提升对外投资管理服务水平，组织发展改革、商务、金融管理、司法行政等部门开展境外投资政策、金融、法律实务等业务知识培训，引导在境外投资经营的企业及其外派人员维护自身合法权益", .duty⟩
theorem rule_a60e4d438bfa_34 (e : Evidence) :
    review check_a60e4d438bfa_34 e = finding check_a60e4d438bfa_34.role true ↔ e.sameCase = true ∧
    e.identity check_a60e4d438bfa_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a60e4d438bfa_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a60e4d438bfa_34.office check_a60e4d438bfa_34.remit = .yes :=
  seen_iff check_a60e4d438bfa_34 e
example : tests check_a60e4d438bfa_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第三十五条（节选）　口岸所在地县级以上人民政府应当加大对口岸建设和发展的资金支持力度，制定并完善口岸经济发展财政、产业、土地等政策，创新口岸建设融资模式，吸引和鼓励社会资本参与口岸建设。
机构身份与应办事项记录
-/
def check_a60e4d438bfa_35 : Rule :=
  ⟨"口岸所在地县级以上人民政府", "加大对口岸建设和发展的资金支持力度，制定并完善口岸经济发展财政、产业、土地等政策，创新口岸建设融资模式，吸引和鼓励社会资本参与口岸建设", .duty⟩
theorem rule_a60e4d438bfa_35 (e : Evidence) :
    review check_a60e4d438bfa_35 e = finding check_a60e4d438bfa_35.role true ↔ e.sameCase = true ∧
    e.identity check_a60e4d438bfa_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a60e4d438bfa_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a60e4d438bfa_35.office check_a60e4d438bfa_35.remit = .yes :=
  seen_iff check_a60e4d438bfa_35 e
example : tests check_a60e4d438bfa_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区口岸经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978220370302fe
原文节选
第三十九条（节选）　口岸所在地县级以上人民政府应当根据举办重要国际会议、重大国际赛事、大型国际展览等重大活动的需要，建立通关服务保障机制，并根据重大活动的特点和通关需求，组织制定专项工作方案，确保重大活动通关安全便捷。
机构身份与应办事项记录
-/
def check_a60e4d438bfa_39 : Rule :=
  ⟨"口岸所在地县级以上人民政府", "根据举办重要国际会议、重大国际赛事、大型国际展览等重大活动的需要，建立通关服务保障机制，并根据重大活动的特点和通关需求，组织制定专项工作方案，确保重大活动通关安全便捷", .duty⟩
theorem rule_a60e4d438bfa_39 (e : Evidence) :
    review check_a60e4d438bfa_39 e = finding check_a60e4d438bfa_39.role true ↔ e.sameCase = true ∧
    e.identity check_a60e4d438bfa_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a60e4d438bfa_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a60e4d438bfa_39.office check_a60e4d438bfa_39.remit = .yes :=
  seen_iff check_a60e4d438bfa_39 e
example : tests check_a60e4d438bfa_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第七条（节选）　司法鉴定行业协会应当依法加强行业自律，组织会员开展业务交流和教育培训，监督、指导会员遵守职业道德和职业纪律，对疑难复杂案件组织专家论证，受理投诉和会员申诉，调解执业纠纷，维护会员的合法权益。
机构身份与应办事项记录
-/
def check_4a59f2d6ac94_7 : Rule :=
  ⟨"司法鉴定行业协会", "依法加强行业自律，组织会员开展业务交流和教育培训，监督、指导会员遵守职业道德和职业纪律，对疑难复杂案件组织专家论证，受理投诉和会员申诉，调解执业纠纷，维护会员的合法权益", .duty⟩
theorem rule_4a59f2d6ac94_7 (e : Evidence) :
    review check_4a59f2d6ac94_7 e = finding check_4a59f2d6ac94_7.role true ↔ e.sameCase = true ∧
    e.identity check_4a59f2d6ac94_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4a59f2d6ac94_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4a59f2d6ac94_7.office check_4a59f2d6ac94_7.remit = .yes :=
  seen_iff check_4a59f2d6ac94_7 e
example : tests check_4a59f2d6ac94_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第五十二条（节选）　司法鉴定机构应当按照有关规定，对司法鉴定中所涉及的各类鉴定资料、形成的鉴定记录以及司法鉴定文书等立卷归档。
机构身份与应办事项记录
-/
def check_4a59f2d6ac94_52 : Rule :=
  ⟨"司法鉴定机构", "按照有关规定，对司法鉴定中所涉及的各类鉴定资料、形成的鉴定记录以及司法鉴定文书等立卷归档", .duty⟩
theorem rule_4a59f2d6ac94_52 (e : Evidence) :
    review check_4a59f2d6ac94_52 e = finding check_4a59f2d6ac94_52.role true ↔ e.sameCase = true ∧
    e.identity check_4a59f2d6ac94_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4a59f2d6ac94_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4a59f2d6ac94_52.office check_4a59f2d6ac94_52.remit = .yes :=
  seen_iff check_4a59f2d6ac94_52 e
example : tests check_4a59f2d6ac94_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第六条（节选）　人大常委会办事机构负责报送备案的纸质版规范性文件的接收、登记和存档工作。
机构身份与职责记录
-/
def check_b10fe4d451d5_6 : Rule :=
  ⟨"人大常委会办事机构", "报送备案的纸质版规范性文件的接收、登记和存档工作", .responsible⟩
theorem rule_b10fe4d451d5_6 (e : Evidence) :
    review check_b10fe4d451d5_6 e = finding check_b10fe4d451d5_6.role true ↔ e.sameCase = true ∧
    e.identity check_b10fe4d451d5_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b10fe4d451d5_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b10fe4d451d5_6.office check_b10fe4d451d5_6.remit = .yes :=
  seen_iff check_b10fe4d451d5_6 e
example : tests check_b10fe4d451d5_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第七条（节选）　人大常委会应当加强备案审查工作的组织领导，加强备案审查制度和能力建设，推动健全备案审查统筹协调、衔接联动等工作机制。
机构身份与应办事项记录
-/
def check_b10fe4d451d5_7 : Rule :=
  ⟨"人大常委会", "加强备案审查工作的组织领导，加强备案审查制度和能力建设，推动健全备案审查统筹协调、衔接联动等工作机制", .duty⟩
theorem rule_b10fe4d451d5_7 (e : Evidence) :
    review check_b10fe4d451d5_7 e = finding check_b10fe4d451d5_7.role true ↔ e.sameCase = true ∧
    e.identity check_b10fe4d451d5_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b10fe4d451d5_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b10fe4d451d5_7.office check_b10fe4d451d5_7.remit = .yes :=
  seen_iff check_b10fe4d451d5_7 e
example : tests check_b10fe4d451d5_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第九条（节选）　制定机关应当建立健全工作机制，明确规范性文件报送备案工作的机构和人员，加强规范性文件报送备案工作。
机构身份与应办事项记录
-/
def check_b10fe4d451d5_9 : Rule :=
  ⟨"制定机关", "建立健全工作机制，明确规范性文件报送备案工作的机构和人员，加强规范性文件报送备案工作", .duty⟩
theorem rule_b10fe4d451d5_9 (e : Evidence) :
    review check_b10fe4d451d5_9 e = finding check_b10fe4d451d5_9.role true ↔ e.sameCase = true ∧
    e.identity check_b10fe4d451d5_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b10fe4d451d5_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b10fe4d451d5_9.office check_b10fe4d451d5_9.remit = .yes :=
  seen_iff check_b10fe4d451d5_9 e
example : tests check_b10fe4d451d5_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第十五条（节选）　人大常委会应当加强对备案登记的规范性文件的主动审查工作，针对规范性文件中存在的倾向性、典型性问题，突出审查重点，提高主动审查质量和效率。
机构身份与应办事项记录
-/
def check_b10fe4d451d5_15 : Rule :=
  ⟨"人大常委会", "加强对备案登记的规范性文件的主动审查工作，针对规范性文件中存在的倾向性、典型性问题，突出审查重点，提高主动审查质量和效率", .duty⟩
theorem rule_b10fe4d451d5_15 (e : Evidence) :
    review check_b10fe4d451d5_15 e = finding check_b10fe4d451d5_15.role true ↔ e.sameCase = true ∧
    e.identity check_b10fe4d451d5_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b10fe4d451d5_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b10fe4d451d5_15.office check_b10fe4d451d5_15.remit = .yes :=
  seen_iff check_b10fe4d451d5_15 e
example : tests check_b10fe4d451d5_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第二十条（节选）　制定机关应当建立健全常态化清理工作机制，根据维护法制统一的原则和改革发展的需要，对有关规范性文件组织开展集中清理。
机构身份与应办事项记录
-/
def check_b10fe4d451d5_20 : Rule :=
  ⟨"制定机关", "建立健全常态化清理工作机制，根据维护法制统一的原则和改革发展的需要，对有关规范性文件组织开展集中清理", .duty⟩
theorem rule_b10fe4d451d5_20 (e : Evidence) :
    review check_b10fe4d451d5_20 e = finding check_b10fe4d451d5_20.role true ↔ e.sameCase = true ∧
    e.identity check_b10fe4d451d5_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b10fe4d451d5_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b10fe4d451d5_20.office check_b10fe4d451d5_20.remit = .yes :=
  seen_iff check_b10fe4d451d5_20 e
example : tests check_b10fe4d451d5_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第二十五条（节选）　备案审查工作机构负责审查要求、审查建议的接收、登记。
机构身份与职责记录
-/
def check_b10fe4d451d5_25 : Rule :=
  ⟨"备案审查工作机构", "审查要求、审查建议的接收、登记", .responsible⟩
theorem rule_b10fe4d451d5_25 (e : Evidence) :
    review check_b10fe4d451d5_25 e = finding check_b10fe4d451d5_25.role true ↔ e.sameCase = true ∧
    e.identity check_b10fe4d451d5_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b10fe4d451d5_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b10fe4d451d5_25.office check_b10fe4d451d5_25.remit = .yes :=
  seen_iff check_b10fe4d451d5_25 e
example : tests check_b10fe4d451d5_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第四十二条（节选）　制定机关应当按照处理意见办理并反馈相关情况。
机构身份与应办事项记录
-/
def check_b10fe4d451d5_42 : Rule :=
  ⟨"制定机关", "按照处理意见办理并反馈相关情况", .duty⟩
theorem rule_b10fe4d451d5_42 (e : Evidence) :
    review check_b10fe4d451d5_42 e = finding check_b10fe4d451d5_42.role true ↔ e.sameCase = true ∧
    e.identity check_b10fe4d451d5_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b10fe4d451d5_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b10fe4d451d5_42.office check_b10fe4d451d5_42.remit = .yes :=
  seen_iff check_b10fe4d451d5_42 e
example : tests check_b10fe4d451d5_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第四十四条（节选）　人大常委会应当加强备案审查队伍建设，探索完善备案审查制度机制和方式方法，不断提高备案审查能力和工作质量。
机构身份与应办事项记录
-/
def check_b10fe4d451d5_44 : Rule :=
  ⟨"人大常委会", "加强备案审查队伍建设，探索完善备案审查制度机制和方式方法，不断提高备案审查能力和工作质量", .duty⟩
theorem rule_b10fe4d451d5_44 (e : Evidence) :
    review check_b10fe4d451d5_44 e = finding check_b10fe4d451d5_44.role true ↔ e.sameCase = true ∧
    e.identity check_b10fe4d451d5_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b10fe4d451d5_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b10fe4d451d5_44.office check_b10fe4d451d5_44.remit = .yes :=
  seen_iff check_b10fe4d451d5_44 e
example : tests check_b10fe4d451d5_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第四十五条（节选）　人大常委会应当加强备案审查信息化建设。
机构身份与应办事项记录
-/
def check_b10fe4d451d5_45 : Rule :=
  ⟨"人大常委会", "加强备案审查信息化建设", .duty⟩
theorem rule_b10fe4d451d5_45 (e : Evidence) :
    review check_b10fe4d451d5_45 e = finding check_b10fe4d451d5_45.role true ↔ e.sameCase = true ∧
    e.identity check_b10fe4d451d5_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b10fe4d451d5_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b10fe4d451d5_45.office check_b10fe4d451d5_45.remit = .yes :=
  seen_iff check_b10fe4d451d5_45 e
example : tests check_b10fe4d451d5_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第四十六条（节选）　人大有关专门委员会或者常务委员会有关工作机构应当将规范性文件备案审查工作情况纳入其年度工作报告。
机构身份与应办事项记录
-/
def check_b10fe4d451d5_46 : Rule :=
  ⟨"人大有关专门委员会或者常务委员会有关工作机构", "将规范性文件备案审查工作情况纳入其年度工作报告", .duty⟩
theorem rule_b10fe4d451d5_46 (e : Evidence) :
    review check_b10fe4d451d5_46 e = finding check_b10fe4d451d5_46.role true ↔ e.sameCase = true ∧
    e.identity check_b10fe4d451d5_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b10fe4d451d5_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b10fe4d451d5_46.office check_b10fe4d451d5_46.remit = .yes :=
  seen_iff check_b10fe4d451d5_46 e
example : tests check_b10fe4d451d5_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第四十九条（节选）　制定机关应当在每年一月底前将上一年度制定、修改和废止规范性文件的发文目录报送接受备案的人大常委会。
机构身份与应办事项记录
-/
def check_b10fe4d451d5_49 : Rule :=
  ⟨"制定机关", "在每年一月底前将上一年度制定、修改和废止规范性文件的发文目录报送接受备案的人大常委会", .duty⟩
theorem rule_b10fe4d451d5_49 (e : Evidence) :
    review check_b10fe4d451d5_49 e = finding check_b10fe4d451d5_49.role true ↔ e.sameCase = true ∧
    e.identity check_b10fe4d451d5_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b10fe4d451d5_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b10fe4d451d5_49.office check_b10fe4d451d5_49.remit = .yes :=
  seen_iff check_b10fe4d451d5_49 e
example : tests check_b10fe4d451d5_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第五十条（节选）　人大常委会应当建立健全备案审查衔接联动机制，加强与党委、人民政府、监察委员会、人民法院、人民检察院等有关机关的沟通协作，在双重备案联动、移交处理、联合审查、会商协调、信息共享、能力提升等方面加强协作配合，发挥备案审查衔接联动机制的合力，增强备案审查制度整体成效。
机构身份与应办事项记录
-/
def check_b10fe4d451d5_50 : Rule :=
  ⟨"人大常委会", "建立健全备案审查衔接联动机制，加强与党委、人民政府、监察委员会、人民法院、人民检察院等有关机关的沟通协作，在双重备案联动、移交处理、联合审查、会商协调、信息共享、能力提升等方面加强协作配合，发挥备案审查衔接联动机制的合力，增强备案审查制度整体成效", .duty⟩
theorem rule_b10fe4d451d5_50 (e : Evidence) :
    review check_b10fe4d451d5_50 e = finding check_b10fe4d451d5_50.role true ↔ e.sameCase = true ∧
    e.identity check_b10fe4d451d5_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b10fe4d451d5_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b10fe4d451d5_50.office check_b10fe4d451d5_50.remit = .yes :=
  seen_iff check_b10fe4d451d5_50 e
example : tests check_b10fe4d451d5_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b21a7d351320
原文节选
第五十二条（节选）　人大常委会应当建立健全规范性文件备案审查监督机制，将制定机关报送备案、问题文件纠错和有关国家机关开展规范性文件备案审查的工作情况纳入法治建设监督的内容。
机构身份与应办事项记录
-/
def check_b10fe4d451d5_52 : Rule :=
  ⟨"人大常委会", "建立健全规范性文件备案审查监督机制，将制定机关报送备案、问题文件纠错和有关国家机关开展规范性文件备案审查的工作情况纳入法治建设监督的内容", .duty⟩
theorem rule_b10fe4d451d5_52 (e : Evidence) :
    review check_b10fe4d451d5_52 e = finding check_b10fe4d451d5_52.role true ↔ e.sameCase = true ∧
    e.identity check_b10fe4d451d5_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b10fe4d451d5_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b10fe4d451d5_52.office check_b10fe4d451d5_52.remit = .yes :=
  seen_iff check_b10fe4d451d5_52 e
example : tests check_b10fe4d451d5_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区吐鲁番交河故城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d712d373661e5
原文节选
第八条（节选）　文物主管部门应当开展交河故城遗址保护的科研工作，增加科技保护投入，运用现代科技方法保护交河故城文化遗存。
机构身份与应办事项记录
-/
def check_06d78f834f30_8 : Rule :=
  ⟨"文物主管部门", "开展交河故城遗址保护的科研工作，增加科技保护投入，运用现代科技方法保护交河故城文化遗存", .duty⟩
theorem rule_06d78f834f30_8 (e : Evidence) :
    review check_06d78f834f30_8 e = finding check_06d78f834f30_8.role true ↔ e.sameCase = true ∧
    e.identity check_06d78f834f30_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_06d78f834f30_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_06d78f834f30_8.office check_06d78f834f30_8.remit = .yes :=
  seen_iff check_06d78f834f30_8 e
example : tests check_06d78f834f30_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第七条（节选）　各级人民政府应当加强对商品交易市场管理工作的领导，组织、协调、督促有关部门做好市场管理和服务工作。
机构身份与应办事项记录
-/
def check_d1a373923578_7 : Rule :=
  ⟨"各级人民政府", "加强对商品交易市场管理工作的领导，组织、协调、督促有关部门做好市场管理和服务工作", .duty⟩
theorem rule_d1a373923578_7 (e : Evidence) :
    review check_d1a373923578_7 e = finding check_d1a373923578_7.role true ↔ e.sameCase = true ∧
    e.identity check_d1a373923578_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d1a373923578_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d1a373923578_7.office check_d1a373923578_7.remit = .yes :=
  seen_iff check_d1a373923578_7 e
example : tests check_d1a373923578_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第八条（节选）　各级人民政府应当把商品交易市场的建设和改造纳入城乡建设总体规划，符合统筹规划、合理布局、方便生活、促进流通、繁荣经济的原则。
机构身份与应办事项记录
-/
def check_d1a373923578_8 : Rule :=
  ⟨"各级人民政府", "把商品交易市场的建设和改造纳入城乡建设总体规划，符合统筹规划、合理布局、方便生活、促进流通、繁荣经济的原则", .duty⟩
theorem rule_d1a373923578_8 (e : Evidence) :
    review check_d1a373923578_8 e = finding check_d1a373923578_8.role true ↔ e.sameCase = true ∧
    e.identity check_d1a373923578_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d1a373923578_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d1a373923578_8.office check_d1a373923578_8.remit = .yes :=
  seen_iff check_d1a373923578_8 e
example : tests check_d1a373923578_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第十四条（节选）　工商行政管理部门应当在受理之日起十五日内予以登记注册。
机构身份与应办事项记录
-/
def check_d1a373923578_14 : Rule :=
  ⟨"工商行政管理部门", "在受理之日起十五日内予以登记注册", .duty⟩
theorem rule_d1a373923578_14 (e : Evidence) :
    review check_d1a373923578_14 e = finding check_d1a373923578_14.role true ↔ e.sameCase = true ∧
    e.identity check_d1a373923578_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d1a373923578_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d1a373923578_14.office check_d1a373923578_14.remit = .yes :=
  seen_iff check_d1a373923578_14 e
example : tests check_d1a373923578_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第二十九条（节选）　市场开办者、经营者应当依法纳税。
机构身份与应办事项记录
-/
def check_d1a373923578_29 : Rule :=
  ⟨"市场开办者、经营者", "依法纳税", .duty⟩
theorem rule_d1a373923578_29 (e : Evidence) :
    review check_d1a373923578_29 e = finding check_d1a373923578_29.role true ↔ e.sameCase = true ∧
    e.identity check_d1a373923578_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d1a373923578_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d1a373923578_29.office check_d1a373923578_29.remit = .yes :=
  seen_iff check_d1a373923578_29 e
example : tests check_d1a373923578_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第三十七条（节选）　工商行政管理部门及其他相关部门应当引导经营者成立自律性组织，开展自我教育、自我管理和自我服务，并指导、协助市场开办者或者市场服务管理机构搞好与各部门职责相关方面的管理工作，为市场创造良好的交易、服务和管理环境。
机构身份与应办事项记录
-/
def check_d1a373923578_37 : Rule :=
  ⟨"工商行政管理部门及其他相关部门", "引导经营者成立自律性组织，开展自我教育、自我管理和自我服务，并指导、协助市场开办者或者市场服务管理机构搞好与各部门职责相关方面的管理工作，为市场创造良好的交易、服务和管理环境", .duty⟩
theorem rule_d1a373923578_37 (e : Evidence) :
    review check_d1a373923578_37 e = finding check_d1a373923578_37.role true ↔ e.sameCase = true ∧
    e.identity check_d1a373923578_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d1a373923578_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d1a373923578_37.office check_d1a373923578_37.remit = .yes :=
  seen_iff check_d1a373923578_37 e
example : tests check_d1a373923578_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第四条（节选）　喀什地区行政公署、喀什市人民政府应当加大喀什古城保护力度，将喀什古城保护工作纳入国民经济和社会发展规划，所需保护经费列入本级财政预算。
机构身份与应办事项记录
-/
def check_57cd084872b5_4 : Rule :=
  ⟨"喀什地区行政公署、喀什市人民政府", "加大喀什古城保护力度，将喀什古城保护工作纳入国民经济和社会发展规划，所需保护经费列入本级财政预算", .duty⟩
theorem rule_57cd084872b5_4 (e : Evidence) :
    review check_57cd084872b5_4 e = finding check_57cd084872b5_4.role true ↔ e.sameCase = true ∧
    e.identity check_57cd084872b5_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_57cd084872b5_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_57cd084872b5_4.office check_57cd084872b5_4.remit = .yes :=
  seen_iff check_57cd084872b5_4 e
example : tests check_57cd084872b5_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第七条（节选）　喀什市人民政府、有关部门以及喀什古城保护管理机构应当开展喀什古城保护宣传教育活动，普及保护知识，增强全社会保护意识。
机构身份与应办事项记录
-/
def check_57cd084872b5_7 : Rule :=
  ⟨"喀什市人民政府、有关部门以及喀什古城保护管理机构", "开展喀什古城保护宣传教育活动，普及保护知识，增强全社会保护意识", .duty⟩
theorem rule_57cd084872b5_7 (e : Evidence) :
    review check_57cd084872b5_7 e = finding check_57cd084872b5_7.role true ↔ e.sameCase = true ∧
    e.identity check_57cd084872b5_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_57cd084872b5_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_57cd084872b5_7.office check_57cd084872b5_7.remit = .yes :=
  seen_iff check_57cd084872b5_7 e
example : tests check_57cd084872b5_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第十八条（节选）　喀什市人民政府城市管理行政主管部门应当会同喀什古城保护管理机构制定市容环境卫生管理办法，规范喀什古城保护范围内垃圾处理、杂物堆放、污水排放、占道经营等行为。
机构身份与应办事项记录
-/
def check_57cd084872b5_18 : Rule :=
  ⟨"喀什市人民政府城市管理行政主管部门", "会同喀什古城保护管理机构制定市容环境卫生管理办法，规范喀什古城保护范围内垃圾处理、杂物堆放、污水排放、占道经营等行为", .duty⟩
theorem rule_57cd084872b5_18 (e : Evidence) :
    review check_57cd084872b5_18 e = finding check_57cd084872b5_18.role true ↔ e.sameCase = true ∧
    e.identity check_57cd084872b5_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_57cd084872b5_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_57cd084872b5_18.office check_57cd084872b5_18.remit = .yes :=
  seen_iff check_57cd084872b5_18 e
example : tests check_57cd084872b5_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第十九条（节选）　喀什市人民政府住房和城乡建设主管部门、喀什市人民政府有关派出机关、喀什古城保护管理机构应当依法推进喀什古城保护范围内物业管理服务工作，逐步实现喀什古城保护范围内的环境卫生和相关秩序的物业化规范管理。
机构身份与应办事项记录
-/
def check_57cd084872b5_19 : Rule :=
  ⟨"喀什市人民政府住房和城乡建设主管部门、喀什市人民政府有关派出机关、喀什古城保护管理机构", "依法推进喀什古城保护范围内物业管理服务工作，逐步实现喀什古城保护范围内的环境卫生和相关秩序的物业化规范管理", .duty⟩
theorem rule_57cd084872b5_19 (e : Evidence) :
    review check_57cd084872b5_19 e = finding check_57cd084872b5_19.role true ↔ e.sameCase = true ∧
    e.identity check_57cd084872b5_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_57cd084872b5_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_57cd084872b5_19.office check_57cd084872b5_19.remit = .yes :=
  seen_iff check_57cd084872b5_19 e
example : tests check_57cd084872b5_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第二十三条（节选）　喀什地区行政公署、喀什市人民政府应当组织开展与喀什古城相关的非物质文化遗产的挖掘整理、保护利用、传承实践和理论研究等工作。
机构身份与应办事项记录
-/
def check_57cd084872b5_23 : Rule :=
  ⟨"喀什地区行政公署、喀什市人民政府", "组织开展与喀什古城相关的非物质文化遗产的挖掘整理、保护利用、传承实践和理论研究等工作", .duty⟩
theorem rule_57cd084872b5_23 (e : Evidence) :
    review check_57cd084872b5_23 e = finding check_57cd084872b5_23.role true ↔ e.sameCase = true ∧
    e.identity check_57cd084872b5_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_57cd084872b5_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_57cd084872b5_23.office check_57cd084872b5_23.remit = .yes :=
  seen_iff check_57cd084872b5_23 e
example : tests check_57cd084872b5_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区国家建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115d2d9a2e4c
原文节选
第五条（节选）　国家建设项目审批部门应当将本级人民政府批准的国家建设项目和项目计划抄送同级审计机关。
机构身份与应办事项记录
-/
def check_4d7b8990ed61_5 : Rule :=
  ⟨"国家建设项目审批部门", "将本级人民政府批准的国家建设项目和项目计划抄送同级审计机关", .duty⟩
theorem rule_4d7b8990ed61_5 (e : Evidence) :
    review check_4d7b8990ed61_5 e = finding check_4d7b8990ed61_5.role true ↔ e.sameCase = true ∧
    e.identity check_4d7b8990ed61_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4d7b8990ed61_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4d7b8990ed61_5.office check_4d7b8990ed61_5.remit = .yes :=
  seen_iff check_4d7b8990ed61_5 e
example : tests check_4d7b8990ed61_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区国家建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115d2d9a2e4c
原文节选
第六条（节选）　国家建设项目建设单位和其他有关单位应当按照审计机关规定的期限和要求，向审计机关提供国家建设项目有关的资料。
机构身份与应办事项记录
-/
def check_4d7b8990ed61_6 : Rule :=
  ⟨"国家建设项目建设单位和其他有关单位", "按照审计机关规定的期限和要求，向审计机关提供国家建设项目有关的资料", .duty⟩
theorem rule_4d7b8990ed61_6 (e : Evidence) :
    review check_4d7b8990ed61_6 e = finding check_4d7b8990ed61_6.role true ↔ e.sameCase = true ∧
    e.identity check_4d7b8990ed61_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4d7b8990ed61_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4d7b8990ed61_6.office check_4d7b8990ed61_6.remit = .yes :=
  seen_iff check_4d7b8990ed61_6 e
example : tests check_4d7b8990ed61_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区国家建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115d2d9a2e4c
原文节选
第十五条（节选）　国家建设项目建设单位应当执行审计机关作出的审计意见和审计决定。
机构身份与应办事项记录
-/
def check_4d7b8990ed61_15 : Rule :=
  ⟨"国家建设项目建设单位", "执行审计机关作出的审计意见和审计决定", .duty⟩
theorem rule_4d7b8990ed61_15 (e : Evidence) :
    review check_4d7b8990ed61_15 e = finding check_4d7b8990ed61_15.role true ↔ e.sameCase = true ∧
    e.identity check_4d7b8990ed61_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4d7b8990ed61_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4d7b8990ed61_15.office check_4d7b8990ed61_15.remit = .yes :=
  seen_iff check_4d7b8990ed61_15 e
example : tests check_4d7b8990ed61_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区国家建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115d2d9a2e4c
原文节选
第十六条（节选）　审计机关应当向本级人民政府报告国家建设项目的审计结果。
机构身份与应办事项记录
-/
def check_4d7b8990ed61_16 : Rule :=
  ⟨"审计机关", "向本级人民政府报告国家建设项目的审计结果", .duty⟩
theorem rule_4d7b8990ed61_16 (e : Evidence) :
    review check_4d7b8990ed61_16 e = finding check_4d7b8990ed61_16.role true ↔ e.sameCase = true ∧
    e.identity check_4d7b8990ed61_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4d7b8990ed61_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4d7b8990ed61_16.office check_4d7b8990ed61_16.remit = .yes :=
  seen_iff check_4d7b8990ed61_16 e
example : tests check_4d7b8990ed61_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第五条（节选）　县级以上人民政府应当加强本行政区域内地下水资源的保护管理工作，并将其纳入本级国民经济和社会发展规划。
机构身份与应办事项记录
-/
def check_3eeed51b503f_5 : Rule :=
  ⟨"县级以上人民政府", "加强本行政区域内地下水资源的保护管理工作，并将其纳入本级国民经济和社会发展规划", .duty⟩
theorem rule_3eeed51b503f_5 (e : Evidence) :
    review check_3eeed51b503f_5 e = finding check_3eeed51b503f_5.role true ↔ e.sameCase = true ∧
    e.identity check_3eeed51b503f_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3eeed51b503f_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3eeed51b503f_5.office check_3eeed51b503f_5.remit = .yes :=
  seen_iff check_3eeed51b503f_5 e
example : tests check_3eeed51b503f_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第七条（节选）　县级以上人民政府应当鼓励和支持地下水资源先进科学技术的研究、推广和应用，加强地下水资源保护宣传教育，提高全社会保护地下水资源的意识。
机构身份与应办事项记录
-/
def check_3eeed51b503f_7 : Rule :=
  ⟨"县级以上人民政府", "鼓励和支持地下水资源先进科学技术的研究、推广和应用，加强地下水资源保护宣传教育，提高全社会保护地下水资源的意识", .duty⟩
theorem rule_3eeed51b503f_7 (e : Evidence) :
    review check_3eeed51b503f_7 e = finding check_3eeed51b503f_7.role true ↔ e.sameCase = true ∧
    e.identity check_3eeed51b503f_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3eeed51b503f_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3eeed51b503f_7.office check_3eeed51b503f_7.remit = .yes :=
  seen_iff check_3eeed51b503f_7 e
example : tests check_3eeed51b503f_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第九条（节选）　县级以上人民政府应当组织水行政、自然资源、生态环境等主管部门开展地下水资源状况调查评价工作。
机构身份与应办事项记录
-/
def check_3eeed51b503f_9 : Rule :=
  ⟨"县级以上人民政府", "组织水行政、自然资源、生态环境等主管部门开展地下水资源状况调查评价工作", .duty⟩
theorem rule_3eeed51b503f_9 (e : Evidence) :
    review check_3eeed51b503f_9 e = finding check_3eeed51b503f_9.role true ↔ e.sameCase = true ∧
    e.identity check_3eeed51b503f_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3eeed51b503f_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3eeed51b503f_9.office check_3eeed51b503f_9.remit = .yes :=
  seen_iff check_3eeed51b503f_9 e
example : tests check_3eeed51b503f_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第十一条（节选）　县级以上人民政府水行政主管部门应当依法制定地下水年度取水计划，对本行政区域内的年度取用地下水实行总量控制，并报上一级人民政府水行政主管部门备案。
机构身份与应办事项记录
-/
def check_3eeed51b503f_11 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "依法制定地下水年度取水计划，对本行政区域内的年度取用地下水实行总量控制，并报上一级人民政府水行政主管部门备案", .duty⟩
theorem rule_3eeed51b503f_11 (e : Evidence) :
    review check_3eeed51b503f_11 e = finding check_3eeed51b503f_11.role true ↔ e.sameCase = true ∧
    e.identity check_3eeed51b503f_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3eeed51b503f_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3eeed51b503f_11.office check_3eeed51b503f_11.remit = .yes :=
  seen_iff check_3eeed51b503f_11 e
example : tests check_3eeed51b503f_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第二十七条（节选）　工矿企业应当优先利用基坑水、矿坑水和疏干水。
机构身份与应办事项记录
-/
def check_3eeed51b503f_27 : Rule :=
  ⟨"工矿企业", "优先利用基坑水、矿坑水和疏干水", .duty⟩
theorem rule_3eeed51b503f_27 (e : Evidence) :
    review check_3eeed51b503f_27 e = finding check_3eeed51b503f_27.role true ↔ e.sameCase = true ∧
    e.identity check_3eeed51b503f_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3eeed51b503f_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3eeed51b503f_27.office check_3eeed51b503f_27.remit = .yes :=
  seen_iff check_3eeed51b503f_27 e
example : tests check_3eeed51b503f_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第二十九条（节选）　县级以上人民政府水行政、自然资源、生态环境等主管部门应当按照各自职责加强对地下水资源的监督管理，完善协作配合机制。
机构身份与应办事项记录
-/
def check_3eeed51b503f_29 : Rule :=
  ⟨"县级以上人民政府水行政、自然资源、生态环境等主管部门", "按照各自职责加强对地下水资源的监督管理，完善协作配合机制", .duty⟩
theorem rule_3eeed51b503f_29 (e : Evidence) :
    review check_3eeed51b503f_29 e = finding check_3eeed51b503f_29.role true ↔ e.sameCase = true ∧
    e.identity check_3eeed51b503f_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3eeed51b503f_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3eeed51b503f_29.office check_3eeed51b503f_29.remit = .yes :=
  seen_iff check_3eeed51b503f_29 e
example : tests check_3eeed51b503f_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第三十条（节选）　收到报告的生态环境主管部门或者水行政主管部门应当及时采取补救和预防措施，并向本级人民政府和上一级主管部门报告。
机构身份与应办事项记录
-/
def check_3eeed51b503f_30 : Rule :=
  ⟨"收到报告的生态环境主管部门或者水行政主管部门", "及时采取补救和预防措施，并向本级人民政府和上一级主管部门报告", .duty⟩
theorem rule_3eeed51b503f_30 (e : Evidence) :
    review check_3eeed51b503f_30 e = finding check_3eeed51b503f_30.role true ↔ e.sameCase = true ∧
    e.identity check_3eeed51b503f_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3eeed51b503f_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3eeed51b503f_30.office check_3eeed51b503f_30.remit = .yes :=
  seen_iff check_3eeed51b503f_30 e
example : tests check_3eeed51b503f_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39e18632d3
原文节选
第三十一条（节选）　县级以上人民政府水行政主管部门应当加强对地下水资源保护与利用的监督检查。
机构身份与应办事项记录
-/
def check_3eeed51b503f_31 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "加强对地下水资源保护与利用的监督检查", .duty⟩
theorem rule_3eeed51b503f_31 (e : Evidence) :
    review check_3eeed51b503f_31 e = finding check_3eeed51b503f_31.role true ↔ e.sameCase = true ∧
    e.identity check_3eeed51b503f_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3eeed51b503f_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3eeed51b503f_31.office check_3eeed51b503f_31.remit = .yes :=
  seen_iff check_3eeed51b503f_31 e
example : tests check_3eeed51b503f_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第四条（节选）　县级以上人民政府应当加强对地质环境保护工作的领导，组织制定本行政区域的国土空间生态修复规划，并将其纳入国民经济和社会发展规划，加大地质环境保护投入。
机构身份与应办事项记录
-/
def check_5338eb723ebe_4 : Rule :=
  ⟨"县级以上人民政府", "加强对地质环境保护工作的领导，组织制定本行政区域的国土空间生态修复规划，并将其纳入国民经济和社会发展规划，加大地质环境保护投入", .duty⟩
theorem rule_5338eb723ebe_4 (e : Evidence) :
    review check_5338eb723ebe_4 e = finding check_5338eb723ebe_4.role true ↔ e.sameCase = true ∧
    e.identity check_5338eb723ebe_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5338eb723ebe_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5338eb723ebe_4.office check_5338eb723ebe_4.remit = .yes :=
  seen_iff check_5338eb723ebe_4 e
example : tests check_5338eb723ebe_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第五条（节选）　县级以上人民政府自然资源主管部门负责本行政区域内地质环境保护的监督管理。
机构身份与职责记录
-/
def check_5338eb723ebe_5 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "本行政区域内地质环境保护的监督管理", .responsible⟩
theorem rule_5338eb723ebe_5 (e : Evidence) :
    review check_5338eb723ebe_5 e = finding check_5338eb723ebe_5.role true ↔ e.sameCase = true ∧
    e.identity check_5338eb723ebe_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5338eb723ebe_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5338eb723ebe_5.office check_5338eb723ebe_5.remit = .yes :=
  seen_iff check_5338eb723ebe_5 e
example : tests check_5338eb723ebe_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第七条（节选）　各级人民政府及有关部门应当加强地质环境保护的宣传教育，增强公众自觉保护地质环境的意识。
机构身份与应办事项记录
-/
def check_5338eb723ebe_7 : Rule :=
  ⟨"各级人民政府及有关部门", "加强地质环境保护的宣传教育，增强公众自觉保护地质环境的意识", .duty⟩
theorem rule_5338eb723ebe_7 (e : Evidence) :
    review check_5338eb723ebe_7 e = finding check_5338eb723ebe_7.role true ↔ e.sameCase = true ∧
    e.identity check_5338eb723ebe_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5338eb723ebe_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5338eb723ebe_7.office check_5338eb723ebe_7.remit = .yes :=
  seen_iff check_5338eb723ebe_7 e
example : tests check_5338eb723ebe_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第九条（节选）　县级以上人民政府自然资源主管部门应当将有关单位和个人违反地质环境保护法律、法规的违法违规信息，推送至全国信用信息共享平台（新疆），对其实行失信联合惩戒。
机构身份与应办事项记录
-/
def check_5338eb723ebe_9 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "将有关单位和个人违反地质环境保护法律、法规的违法违规信息，推送至全国信用信息共享平台（新疆），对其实行失信联合惩戒", .duty⟩
theorem rule_5338eb723ebe_9 (e : Evidence) :
    review check_5338eb723ebe_9 e = finding check_5338eb723ebe_9.role true ↔ e.sameCase = true ∧
    e.identity check_5338eb723ebe_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5338eb723ebe_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5338eb723ebe_9.office check_5338eb723ebe_9.remit = .yes :=
  seen_iff check_5338eb723ebe_9 e
example : tests check_5338eb723ebe_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd143d1991ee9
原文节选
第十一条（节选）　县级以上人民政府自然资源主管部门应当组织开展本行政区域的地质环境调查与评价工作，为编制国土空间生态修复规划提供依据。
机构身份与应办事项记录
-/
def check_5338eb723ebe_11 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "组织开展本行政区域的地质环境调查与评价工作，为编制国土空间生态修复规划提供依据", .duty⟩
theorem rule_5338eb723ebe_11 (e : Evidence) :
    review check_5338eb723ebe_11 e = finding check_5338eb723ebe_11.role true ↔ e.sameCase = true ∧
    e.identity check_5338eb723ebe_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5338eb723ebe_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5338eb723ebe_11.office check_5338eb723ebe_11.remit = .yes :=
  seen_iff check_5338eb723ebe_11 e
example : tests check_5338eb723ebe_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第五条（节选）　坎儿井所在地乡镇人民政府、街道办事处应当建立坎儿井日常巡查等制度，依法做好坎儿井有关保护、传承和利用工作。
机构身份与应办事项记录
-/
def check_b4af8d981ad3_5 : Rule :=
  ⟨"坎儿井所在地乡镇人民政府、街道办事处", "建立坎儿井日常巡查等制度，依法做好坎儿井有关保护、传承和利用工作", .duty⟩
theorem rule_b4af8d981ad3_5 (e : Evidence) :
    review check_b4af8d981ad3_5 e = finding check_b4af8d981ad3_5.role true ↔ e.sameCase = true ∧
    e.identity check_b4af8d981ad3_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4af8d981ad3_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4af8d981ad3_5.office check_b4af8d981ad3_5.remit = .yes :=
  seen_iff check_b4af8d981ad3_5 e
example : tests check_b4af8d981ad3_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第六条（节选）　县级以上人民政府水行政主管部门负责坎儿井的保护、利用和监督管理工作。
机构身份与职责记录
-/
def check_b4af8d981ad3_6 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "坎儿井的保护、利用和监督管理工作", .responsible⟩
theorem rule_b4af8d981ad3_6 (e : Evidence) :
    review check_b4af8d981ad3_6 e = finding check_b4af8d981ad3_6.role true ↔ e.sameCase = true ∧
    e.identity check_b4af8d981ad3_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4af8d981ad3_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4af8d981ad3_6.office check_b4af8d981ad3_6.remit = .yes :=
  seen_iff check_b4af8d981ad3_6 e
example : tests check_b4af8d981ad3_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第七条（节选）　坎儿井所在地县级以上人民政府应当对坎儿井的保护、传承、利用以及研究给予资金扶持。
机构身份与应办事项记录
-/
def check_b4af8d981ad3_7 : Rule :=
  ⟨"坎儿井所在地县级以上人民政府", "对坎儿井的保护、传承、利用以及研究给予资金扶持", .duty⟩
theorem rule_b4af8d981ad3_7 (e : Evidence) :
    review check_b4af8d981ad3_7 e = finding check_b4af8d981ad3_7.role true ↔ e.sameCase = true ∧
    e.identity check_b4af8d981ad3_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4af8d981ad3_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4af8d981ad3_7.office check_b4af8d981ad3_7.remit = .yes :=
  seen_iff check_b4af8d981ad3_7 e
example : tests check_b4af8d981ad3_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第八条（节选）　坎儿井所在地人民政府及有关部门应当加强坎儿井保护、传承和利用的宣传，提升坎儿井的知名度、美誉度和影响力，引导社会力量广泛参与，讲好坎儿井故事，传播坎儿井承载的文化价值和时代精神，深入挖掘坎儿井蕴含的各民族交往交流交融的历史内涵，增强各族群众对中华民族的认同感和自豪感。
机构身份与应办事项记录
-/
def check_b4af8d981ad3_8 : Rule :=
  ⟨"坎儿井所在地人民政府及有关部门", "加强坎儿井保护、传承和利用的宣传，提升坎儿井的知名度、美誉度和影响力，引导社会力量广泛参与，讲好坎儿井故事，传播坎儿井承载的文化价值和时代精神，深入挖掘坎儿井蕴含的各民族交往交流交融的历史内涵，增强各族群众对中华民族的认同感和自豪感", .duty⟩
theorem rule_b4af8d981ad3_8 (e : Evidence) :
    review check_b4af8d981ad3_8 e = finding check_b4af8d981ad3_8.role true ↔ e.sameCase = true ∧
    e.identity check_b4af8d981ad3_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4af8d981ad3_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4af8d981ad3_8.office check_b4af8d981ad3_8.remit = .yes :=
  seen_iff check_b4af8d981ad3_8 e
example : tests check_b4af8d981ad3_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第九条（节选）　坎儿井所在地县级以上人民政府水行政主管部门应当加强坎儿井的科学研究，推广先进和适用的坎儿井维护技术、工艺及节水灌溉技术。
机构身份与应办事项记录
-/
def check_b4af8d981ad3_9 : Rule :=
  ⟨"坎儿井所在地县级以上人民政府水行政主管部门", "加强坎儿井的科学研究，推广先进和适用的坎儿井维护技术、工艺及节水灌溉技术", .duty⟩
theorem rule_b4af8d981ad3_9 (e : Evidence) :
    review check_b4af8d981ad3_9 e = finding check_b4af8d981ad3_9.role true ↔ e.sameCase = true ∧
    e.identity check_b4af8d981ad3_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4af8d981ad3_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4af8d981ad3_9.office check_b4af8d981ad3_9.remit = .yes :=
  seen_iff check_b4af8d981ad3_9 e
example : tests check_b4af8d981ad3_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第二十三条（节选）　县级以上人民政府可以对坎儿井掏捞、清淤、检修、加固和修复予以补助。
机构身份与可选事项记录
-/
def check_b4af8d981ad3_23 : Rule :=
  ⟨"县级以上人民政府", "对坎儿井掏捞、清淤、检修、加固和修复予以补助", .permission⟩
theorem rule_b4af8d981ad3_23 (e : Evidence) :
    review check_b4af8d981ad3_23 e = finding check_b4af8d981ad3_23.role true ↔ e.sameCase = true ∧
    e.identity check_b4af8d981ad3_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4af8d981ad3_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4af8d981ad3_23.office check_b4af8d981ad3_23.remit = .yes :=
  seen_iff check_b4af8d981ad3_23 e
example : tests check_b4af8d981ad3_23 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区坎儿井保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158de86b165f3
原文节选
第二十四条（节选）　县级以上人民政府文化和旅游部门应当会同水行政主管部门，建立健全坎儿井开凿技艺代表性传承人认定与管理制度，加强传承人队伍建设，开展坎儿井工匠人才培训，为坎儿井保护和利用提供支持和服务。
机构身份与应办事项记录
-/
def check_b4af8d981ad3_24 : Rule :=
  ⟨"县级以上人民政府文化和旅游部门", "会同水行政主管部门，建立健全坎儿井开凿技艺代表性传承人认定与管理制度，加强传承人队伍建设，开展坎儿井工匠人才培训，为坎儿井保护和利用提供支持和服务", .duty⟩
theorem rule_b4af8d981ad3_24 (e : Evidence) :
    review check_b4af8d981ad3_24 e = finding check_b4af8d981ad3_24.role true ↔ e.sameCase = true ∧
    e.identity check_b4af8d981ad3_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b4af8d981ad3_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b4af8d981ad3_24.office check_b4af8d981ad3_24.remit = .yes :=
  seen_iff check_b4af8d981ad3_24 e
example : tests check_b4af8d981ad3_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第二十三条（节选）　登记机构应当按照市、县（市）行政区域建立统一的房屋权属登记簿，记载于登记簿上的权利人是该房屋的权利人，记载于登记簿的日期先后是确定两个以上权利顺位的依据。
机构身份与应办事项记录
-/
def check_9305dbd0e8f0_23 : Rule :=
  ⟨"登记机构", "按照市、县（市）行政区域建立统一的房屋权属登记簿，记载于登记簿上的权利人是该房屋的权利人，记载于登记簿的日期先后是确定两个以上权利顺位的依据", .duty⟩
theorem rule_9305dbd0e8f0_23 (e : Evidence) :
    review check_9305dbd0e8f0_23 e = finding check_9305dbd0e8f0_23.role true ↔ e.sameCase = true ∧
    e.identity check_9305dbd0e8f0_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9305dbd0e8f0_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9305dbd0e8f0_23.office check_9305dbd0e8f0_23.remit = .yes :=
  seen_iff check_9305dbd0e8f0_23 e
example : tests check_9305dbd0e8f0_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第二十四条（节选）　登记机构应当为房屋权利人及利害关系人查阅、摘录、复制房屋权属登记簿的有关内容提供方便。
机构身份与应办事项记录
-/
def check_9305dbd0e8f0_24 : Rule :=
  ⟨"登记机构", "为房屋权利人及利害关系人查阅、摘录、复制房屋权属登记簿的有关内容提供方便", .duty⟩
theorem rule_9305dbd0e8f0_24 (e : Evidence) :
    review check_9305dbd0e8f0_24 e = finding check_9305dbd0e8f0_24.role true ↔ e.sameCase = true ∧
    e.identity check_9305dbd0e8f0_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9305dbd0e8f0_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9305dbd0e8f0_24.office check_9305dbd0e8f0_24.remit = .yes :=
  seen_iff check_9305dbd0e8f0_24 e
example : tests check_9305dbd0e8f0_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第二十五条（节选）　登记机构应当按照权属登记簿的记载，向权利人发放房屋权属证书。
机构身份与应办事项记录
-/
def check_9305dbd0e8f0_25 : Rule :=
  ⟨"登记机构", "按照权属登记簿的记载，向权利人发放房屋权属证书", .duty⟩
theorem rule_9305dbd0e8f0_25 (e : Evidence) :
    review check_9305dbd0e8f0_25 e = finding check_9305dbd0e8f0_25.role true ↔ e.sameCase = true ∧
    e.identity check_9305dbd0e8f0_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9305dbd0e8f0_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9305dbd0e8f0_25.office check_9305dbd0e8f0_25.remit = .yes :=
  seen_iff check_9305dbd0e8f0_25 e
example : tests check_9305dbd0e8f0_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第四条（节选）　县级以上人民政府应当将供热工作纳入国民经济和社会发展规划，建立健全供热保障体系和管理协调机制，及时解决城镇供热中的重大事项、重大问题。
机构身份与应办事项记录
-/
def check_ce80f8961a30_4 : Rule :=
  ⟨"县级以上人民政府", "将供热工作纳入国民经济和社会发展规划，建立健全供热保障体系和管理协调机制，及时解决城镇供热中的重大事项、重大问题", .duty⟩
theorem rule_ce80f8961a30_4 (e : Evidence) :
    review check_ce80f8961a30_4 e = finding check_ce80f8961a30_4.role true ↔ e.sameCase = true ∧
    e.identity check_ce80f8961a30_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce80f8961a30_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce80f8961a30_4.office check_ce80f8961a30_4.remit = .yes :=
  seen_iff check_ce80f8961a30_4 e
example : tests check_ce80f8961a30_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第六条（节选）　县级以上人民政府应当统筹供热设施建设布局，并纳入本级国土空间规划。
机构身份与应办事项记录
-/
def check_ce80f8961a30_6 : Rule :=
  ⟨"县级以上人民政府", "统筹供热设施建设布局，并纳入本级国土空间规划", .duty⟩
theorem rule_ce80f8961a30_6 (e : Evidence) :
    review check_ce80f8961a30_6 e = finding check_ce80f8961a30_6.role true ↔ e.sameCase = true ∧
    e.identity check_ce80f8961a30_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce80f8961a30_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce80f8961a30_6.office check_ce80f8961a30_6.remit = .yes :=
  seen_iff check_ce80f8961a30_6 e
example : tests check_ce80f8961a30_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第七条（节选）　建设单位应当在建设项目立项前结合供热设施建设实际，合理确定供热方式。
机构身份与应办事项记录
-/
def check_ce80f8961a30_7 : Rule :=
  ⟨"建设单位", "在建设项目立项前结合供热设施建设实际，合理确定供热方式", .duty⟩
theorem rule_ce80f8961a30_7 (e : Evidence) :
    review check_ce80f8961a30_7 e = finding check_ce80f8961a30_7.role true ↔ e.sameCase = true ∧
    e.identity check_ce80f8961a30_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce80f8961a30_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce80f8961a30_7.office check_ce80f8961a30_7.remit = .yes :=
  seen_iff check_ce80f8961a30_7 e
example : tests check_ce80f8961a30_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第八条（节选）　县级以上人民政府应当统筹供热管网建设资金，通过多种方式引导社会资本有序参与供热经营活动。
机构身份与应办事项记录
-/
def check_ce80f8961a30_8 : Rule :=
  ⟨"县级以上人民政府", "统筹供热管网建设资金，通过多种方式引导社会资本有序参与供热经营活动", .duty⟩
theorem rule_ce80f8961a30_8 (e : Evidence) :
    review check_ce80f8961a30_8 e = finding check_ce80f8961a30_8.role true ↔ e.sameCase = true ∧
    e.identity check_ce80f8961a30_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce80f8961a30_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce80f8961a30_8.office check_ce80f8961a30_8.remit = .yes :=
  seen_iff check_ce80f8961a30_8 e
example : tests check_ce80f8961a30_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第十三条（节选）　供热单位不得伪造、变造、买卖、出租、出借供热经营许可证。
机构身份与禁止事项记录
-/
def check_ce80f8961a30_13 : Rule :=
  ⟨"供热单位", "伪造、变造、买卖、出租、出借供热经营许可证", .prohibition⟩
theorem rule_ce80f8961a30_13 (e : Evidence) :
    review check_ce80f8961a30_13 e = finding check_ce80f8961a30_13.role true ↔ e.sameCase = true ∧
    e.identity check_ce80f8961a30_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce80f8961a30_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce80f8961a30_13.office check_ce80f8961a30_13.remit = .yes :=
  seen_iff check_ce80f8961a30_13 e
example : tests check_ce80f8961a30_13 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第十五条（节选）　供热单位不得擅自停业、歇业。
机构身份与禁止事项记录
-/
def check_ce80f8961a30_15 : Rule :=
  ⟨"供热单位", "擅自停业、歇业", .prohibition⟩
theorem rule_ce80f8961a30_15 (e : Evidence) :
    review check_ce80f8961a30_15 e = finding check_ce80f8961a30_15.role true ↔ e.sameCase = true ∧
    e.identity check_ce80f8961a30_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce80f8961a30_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce80f8961a30_15.office check_ce80f8961a30_15.remit = .yes :=
  seen_iff check_ce80f8961a30_15 e
example : tests check_ce80f8961a30_15 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第二十五条（节选）　县级以上人民政府供热主管部门应当采取措施，逐步推进供热分户用热计量和按照用热量收费。
机构身份与应办事项记录
-/
def check_ce80f8961a30_25 : Rule :=
  ⟨"县级以上人民政府供热主管部门", "采取措施，逐步推进供热分户用热计量和按照用热量收费", .duty⟩
theorem rule_ce80f8961a30_25 (e : Evidence) :
    review check_ce80f8961a30_25 e = finding check_ce80f8961a30_25.role true ↔ e.sameCase = true ∧
    e.identity check_ce80f8961a30_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce80f8961a30_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce80f8961a30_25.office check_ce80f8961a30_25.remit = .yes :=
  seen_iff check_ce80f8961a30_25 e
example : tests check_ce80f8961a30_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第三十一条（节选）　设区的市、县（市）人民政府应当建立完善特殊群体供热保障机制，保障享受城镇居民最低生活保障待遇的热用户和其他特殊困难群体、福利机构等的用热权益。
机构身份与应办事项记录
-/
def check_ce80f8961a30_31 : Rule :=
  ⟨"设区的市、县（市）人民政府", "建立完善特殊群体供热保障机制，保障享受城镇居民最低生活保障待遇的热用户和其他特殊困难群体、福利机构等的用热权益", .duty⟩
theorem rule_ce80f8961a30_31 (e : Evidence) :
    review check_ce80f8961a30_31 e = finding check_ce80f8961a30_31.role true ↔ e.sameCase = true ∧
    e.identity check_ce80f8961a30_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce80f8961a30_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce80f8961a30_31.office check_ce80f8961a30_31.remit = .yes :=
  seen_iff check_ce80f8961a30_31 e
example : tests check_ce80f8961a30_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd13503812f4d
原文节选
第三十六条（节选）　设区的市、县（市）人民政府供热主管部门应当建立供热用热投诉和举报制度，公开投诉和举报电话、信箱、电子邮箱等，及时、依法调查处理投诉、举报，处理结果及时反馈投诉举报人。
机构身份与应办事项记录
-/
def check_ce80f8961a30_36 : Rule :=
  ⟨"设区的市、县（市）人民政府供热主管部门", "建立供热用热投诉和举报制度，公开投诉和举报电话、信箱、电子邮箱等，及时、依法调查处理投诉、举报，处理结果及时反馈投诉举报人", .duty⟩
theorem rule_ce80f8961a30_36 (e : Evidence) :
    review check_ce80f8961a30_36 e = finding check_ce80f8961a30_36.role true ↔ e.sameCase = true ∧
    e.identity check_ce80f8961a30_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce80f8961a30_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce80f8961a30_36.office check_ce80f8961a30_36.remit = .yes :=
  seen_iff check_ce80f8961a30_36 e
example : tests check_ce80f8961a30_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第七条（节选）　各级人民政府有关部门、社会团体、企业事业单位应当采取措施，加强生活垃圾源头减量、全程分类管理、资源化利用的宣传，普及生活垃圾分类知识，倡导简约适度、绿色低碳生活方式，促进公众养成生活垃圾分类习惯。
机构身份与应办事项记录
-/
def check_75d4392dc205_7 : Rule :=
  ⟨"各级人民政府有关部门、社会团体、企业事业单位", "采取措施，加强生活垃圾源头减量、全程分类管理、资源化利用的宣传，普及生活垃圾分类知识，倡导简约适度、绿色低碳生活方式，促进公众养成生活垃圾分类习惯", .duty⟩
theorem rule_75d4392dc205_7 (e : Evidence) :
    review check_75d4392dc205_7 e = finding check_75d4392dc205_7.role true ↔ e.sameCase = true ∧
    e.identity check_75d4392dc205_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d4392dc205_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d4392dc205_7.office check_75d4392dc205_7.remit = .yes :=
  seen_iff check_75d4392dc205_7 e
example : tests check_75d4392dc205_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第十五条（节选）　设区的市、县（市）人民政府环境卫生主管部门应当会同自然资源等有关部门，按照生活垃圾治理相关专项规划，制定生活垃圾处理设施年度建设计划并组织实施。
机构身份与应办事项记录
-/
def check_75d4392dc205_15 : Rule :=
  ⟨"设区的市、县（市）人民政府环境卫生主管部门", "会同自然资源等有关部门，按照生活垃圾治理相关专项规划，制定生活垃圾处理设施年度建设计划并组织实施", .duty⟩
theorem rule_75d4392dc205_15 (e : Evidence) :
    review check_75d4392dc205_15 e = finding check_75d4392dc205_15.role true ↔ e.sameCase = true ∧
    e.identity check_75d4392dc205_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d4392dc205_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d4392dc205_15.office check_75d4392dc205_15.remit = .yes :=
  seen_iff check_75d4392dc205_15 e
example : tests check_75d4392dc205_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第十八条（节选）　县级以上人民政府应当建立再生资源回收体系，制定再生资源回收激励措施，支持再生资源回收行业发展。
机构身份与应办事项记录
-/
def check_75d4392dc205_18 : Rule :=
  ⟨"县级以上人民政府", "建立再生资源回收体系，制定再生资源回收激励措施，支持再生资源回收行业发展", .duty⟩
theorem rule_75d4392dc205_18 (e : Evidence) :
    review check_75d4392dc205_18 e = finding check_75d4392dc205_18.role true ↔ e.sameCase = true ∧
    e.identity check_75d4392dc205_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d4392dc205_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d4392dc205_18.office check_75d4392dc205_18.remit = .yes :=
  seen_iff check_75d4392dc205_18 e
example : tests check_75d4392dc205_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第十九条（节选）　县级以上人民政府应当建立涵盖生产、流通、消费等领域的各类生活垃圾源头减量工作机制，减少生活垃圾的产生，促进资源节约和循环利用。
机构身份与应办事项记录
-/
def check_75d4392dc205_19 : Rule :=
  ⟨"县级以上人民政府", "建立涵盖生产、流通、消费等领域的各类生活垃圾源头减量工作机制，减少生活垃圾的产生，促进资源节约和循环利用", .duty⟩
theorem rule_75d4392dc205_19 (e : Evidence) :
    review check_75d4392dc205_19 e = finding check_75d4392dc205_19.role true ↔ e.sameCase = true ∧
    e.identity check_75d4392dc205_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d4392dc205_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d4392dc205_19.office check_75d4392dc205_19.remit = .yes :=
  seen_iff check_75d4392dc205_19 e
example : tests check_75d4392dc205_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第二十条（节选）　县级以上人民政府商务、市场监督管理、邮政等有关部门应当加强对过度包装和包装材料使用的监督管理。
机构身份与应办事项记录
-/
def check_75d4392dc205_20 : Rule :=
  ⟨"县级以上人民政府商务、市场监督管理、邮政等有关部门", "加强对过度包装和包装材料使用的监督管理", .duty⟩
theorem rule_75d4392dc205_20 (e : Evidence) :
    review check_75d4392dc205_20 e = finding check_75d4392dc205_20.role true ↔ e.sameCase = true ∧
    e.identity check_75d4392dc205_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d4392dc205_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d4392dc205_20.office check_75d4392dc205_20.remit = .yes :=
  seen_iff check_75d4392dc205_20 e
example : tests check_75d4392dc205_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第二十一条（节选）　县级以上人民政府农业农村、商务、市场监督管理等有关部门应当加强对果蔬生产基地、农贸市场、农产品批发市场、商场、超市的管理，推行净菜上市，减少生活垃圾的产生量。
机构身份与应办事项记录
-/
def check_75d4392dc205_21 : Rule :=
  ⟨"县级以上人民政府农业农村、商务、市场监督管理等有关部门", "加强对果蔬生产基地、农贸市场、农产品批发市场、商场、超市的管理，推行净菜上市，减少生活垃圾的产生量", .duty⟩
theorem rule_75d4392dc205_21 (e : Evidence) :
    review check_75d4392dc205_21 e = finding check_75d4392dc205_21.role true ↔ e.sameCase = true ∧
    e.identity check_75d4392dc205_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d4392dc205_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d4392dc205_21.office check_75d4392dc205_21.remit = .yes :=
  seen_iff check_75d4392dc205_21 e
example : tests check_75d4392dc205_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第三十一条（节选）　镇人民政府和街道办事处应当对所辖区域内管理责任人履行责任的情况进行监督。
机构身份与应办事项记录
-/
def check_75d4392dc205_31 : Rule :=
  ⟨"镇人民政府和街道办事处", "对所辖区域内管理责任人履行责任的情况进行监督", .duty⟩
theorem rule_75d4392dc205_31 (e : Evidence) :
    review check_75d4392dc205_31 e = finding check_75d4392dc205_31.role true ↔ e.sameCase = true ∧
    e.identity check_75d4392dc205_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d4392dc205_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d4392dc205_31.office check_75d4392dc205_31.remit = .yes :=
  seen_iff check_75d4392dc205_31 e
example : tests check_75d4392dc205_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第三十八条（节选）　州、市（地）、县（市、区）人民政府（行政公署）环境卫生主管部门应当对本行政区域内城镇生活垃圾源头减量、投放、清扫、收集、运输、处理情况进行监督检查。
机构身份与应办事项记录
-/
def check_75d4392dc205_38 : Rule :=
  ⟨"州、市（地）、县（市、区）人民政府（行政公署）环境卫生主管部门", "对本行政区域内城镇生活垃圾源头减量、投放、清扫、收集、运输、处理情况进行监督检查", .duty⟩
theorem rule_75d4392dc205_38 (e : Evidence) :
    review check_75d4392dc205_38 e = finding check_75d4392dc205_38.role true ↔ e.sameCase = true ∧
    e.identity check_75d4392dc205_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d4392dc205_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d4392dc205_38.office check_75d4392dc205_38.remit = .yes :=
  seen_iff check_75d4392dc205_38 e
example : tests check_75d4392dc205_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第三十九条（节选）　州、市（地）、县（市、区）人民政府（行政公署）环境卫生主管部门应当建立城镇生活垃圾分类投放、收集、运输、处理全流程监管信息系统，并与自治区一体化数据资源服务平台对接，实现数据交换共享。
机构身份与应办事项记录
-/
def check_75d4392dc205_39 : Rule :=
  ⟨"州、市（地）、县（市、区）人民政府（行政公署）环境卫生主管部门", "建立城镇生活垃圾分类投放、收集、运输、处理全流程监管信息系统，并与自治区一体化数据资源服务平台对接，实现数据交换共享", .duty⟩
theorem rule_75d4392dc205_39 (e : Evidence) :
    review check_75d4392dc205_39 e = finding check_75d4392dc205_39.role true ↔ e.sameCase = true ∧
    e.identity check_75d4392dc205_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d4392dc205_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d4392dc205_39.office check_75d4392dc205_39.remit = .yes :=
  seen_iff check_75d4392dc205_39 e
example : tests check_75d4392dc205_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第四十条（节选）　设区的市、县（市、区）人民政府环境卫生主管部门应当建立生活垃圾分类指导员制度，引导社会力量参与生活垃圾分类指导工作。
机构身份与应办事项记录
-/
def check_75d4392dc205_40 : Rule :=
  ⟨"设区的市、县（市、区）人民政府环境卫生主管部门", "建立生活垃圾分类指导员制度，引导社会力量参与生活垃圾分类指导工作", .duty⟩
theorem rule_75d4392dc205_40 (e : Evidence) :
    review check_75d4392dc205_40 e = finding check_75d4392dc205_40.role true ↔ e.sameCase = true ∧
    e.identity check_75d4392dc205_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d4392dc205_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d4392dc205_40.office check_75d4392dc205_40.remit = .yes :=
  seen_iff check_75d4392dc205_40 e
example : tests check_75d4392dc205_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第四十二条（节选）　县级以上人民政府生态环境主管部门应当按照规定，对城镇生活垃圾分类及无害化处理过程中产生的废水、废气、废渣、噪声等污染物排放以及周边土壤地下水污染情况加强监督检查。
机构身份与应办事项记录
-/
def check_75d4392dc205_42 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门", "按照规定，对城镇生活垃圾分类及无害化处理过程中产生的废水、废气、废渣、噪声等污染物排放以及周边土壤地下水污染情况加强监督检查", .duty⟩
theorem rule_75d4392dc205_42 (e : Evidence) :
    review check_75d4392dc205_42 e = finding check_75d4392dc205_42.role true ↔ e.sameCase = true ∧
    e.identity check_75d4392dc205_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d4392dc205_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d4392dc205_42.office check_75d4392dc205_42.remit = .yes :=
  seen_iff check_75d4392dc205_42 e
example : tests check_75d4392dc205_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第四十三条（节选）　设区的市、县（市）人民政府应当按照区域统筹、共建共享的原则，建立生活垃圾跨区域处理生态保护补偿机制。
机构身份与应办事项记录
-/
def check_75d4392dc205_43 : Rule :=
  ⟨"设区的市、县（市）人民政府", "按照区域统筹、共建共享的原则，建立生活垃圾跨区域处理生态保护补偿机制", .duty⟩
theorem rule_75d4392dc205_43 (e : Evidence) :
    review check_75d4392dc205_43 e = finding check_75d4392dc205_43.role true ↔ e.sameCase = true ∧
    e.identity check_75d4392dc205_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d4392dc205_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d4392dc205_43.office check_75d4392dc205_43.remit = .yes :=
  seen_iff check_75d4392dc205_43 e
example : tests check_75d4392dc205_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第四条（节选）　县级以上人民政府应当加强对大气污染防治工作的领导，将大气污染防治工作纳入国民经济和社会发展规划，建立政府主导、兵地共治、区域联动、单位施治、社会监督的工作机制。
机构身份与应办事项记录
-/
def check_651d17aa03ad_4 : Rule :=
  ⟨"县级以上人民政府", "加强对大气污染防治工作的领导，将大气污染防治工作纳入国民经济和社会发展规划，建立政府主导、兵地共治、区域联动、单位施治、社会监督的工作机制", .duty⟩
theorem rule_651d17aa03ad_4 (e : Evidence) :
    review check_651d17aa03ad_4 e = finding check_651d17aa03ad_4.role true ↔ e.sameCase = true ∧
    e.identity check_651d17aa03ad_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_651d17aa03ad_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_651d17aa03ad_4.office check_651d17aa03ad_4.remit = .yes :=
  seen_iff check_651d17aa03ad_4 e
example : tests check_651d17aa03ad_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第十条（节选）　各级人民政府应当加强大气环境保护宣传，普及大气污染防治法律法规和科学知识，提高公众大气环境保护意识，鼓励和引导公众参与大气环境保护。
机构身份与应办事项记录
-/
def check_651d17aa03ad_10 : Rule :=
  ⟨"各级人民政府", "加强大气环境保护宣传，普及大气污染防治法律法规和科学知识，提高公众大气环境保护意识，鼓励和引导公众参与大气环境保护", .duty⟩
theorem rule_651d17aa03ad_10 (e : Evidence) :
    review check_651d17aa03ad_10 e = finding check_651d17aa03ad_10.role true ↔ e.sameCase = true ∧
    e.identity check_651d17aa03ad_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_651d17aa03ad_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_651d17aa03ad_10.office check_651d17aa03ad_10.remit = .yes :=
  seen_iff check_651d17aa03ad_10 e
example : tests check_651d17aa03ad_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第十一条（节选）　各级人民政府应当转变经济发展方式，调整优化产业结构、能源结构、运输结构和用地结构，推进循环经济和清洁生产，从源头上减少大气污染物的产生和排放。
机构身份与应办事项记录
-/
def check_651d17aa03ad_11 : Rule :=
  ⟨"各级人民政府", "转变经济发展方式，调整优化产业结构、能源结构、运输结构和用地结构，推进循环经济和清洁生产，从源头上减少大气污染物的产生和排放", .duty⟩
theorem rule_651d17aa03ad_11 (e : Evidence) :
    review check_651d17aa03ad_11 e = finding check_651d17aa03ad_11.role true ↔ e.sameCase = true ∧
    e.identity check_651d17aa03ad_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_651d17aa03ad_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_651d17aa03ad_11.office check_651d17aa03ad_11.remit = .yes :=
  seen_iff check_651d17aa03ad_11 e
example : tests check_651d17aa03ad_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
