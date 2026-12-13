import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第十八条（节选）　金融机构不得有歧视性授信、强制搭售、存贷挂钩、无正当理由抽断贷等行为。
机构身份与禁止事项记录
-/
def check_d25c599932f0_18 : Rule :=
  ⟨"金融机构", "有歧视性授信、强制搭售、存贷挂钩、无正当理由抽断贷等行为", .prohibition⟩
theorem rule_d25c599932f0_18 (e : Evidence) :
    review check_d25c599932f0_18 e = finding check_d25c599932f0_18.role true ↔ e.sameCase = true ∧
    e.identity check_d25c599932f0_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d25c599932f0_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d25c599932f0_18.office check_d25c599932f0_18.remit = .yes :=
  seen_iff check_d25c599932f0_18 e
example : tests check_d25c599932f0_18 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51
原文节选
第二十条（节选）　政府有关行业主管部门应当建立以市场主体满意度为导向的考核机制，加强对供水、供电、供气、通信等公用企事业单位服务质量的监督管理，推行服务承诺制和限时办结制。
机构身份与应办事项记录
-/
def check_d25c599932f0_20 : Rule :=
  ⟨"政府有关行业主管部门", "建立以市场主体满意度为导向的考核机制，加强对供水、供电、供气、通信等公用企事业单位服务质量的监督管理，推行服务承诺制和限时办结制", .duty⟩
theorem rule_d25c599932f0_20 (e : Evidence) :
    review check_d25c599932f0_20 e = finding check_d25c599932f0_20.role true ↔ e.sameCase = true ∧
    e.identity check_d25c599932f0_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d25c599932f0_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d25c599932f0_20.office check_d25c599932f0_20.remit = .yes :=
  seen_iff check_d25c599932f0_20 e
example : tests check_d25c599932f0_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第八条（节选）　县（市）人民政府应当将城市市容和环境卫生纳入智慧城市建设，促进城市市容和环境卫生管理的网格化、标准化、精细化和数字化。
机构身份与应办事项记录
-/
def check_5fbb5c80a713_8 : Rule :=
  ⟨"县（市）人民政府", "将城市市容和环境卫生纳入智慧城市建设，促进城市市容和环境卫生管理的网格化、标准化、精细化和数字化", .duty⟩
theorem rule_5fbb5c80a713_8 (e : Evidence) :
    review check_5fbb5c80a713_8 e = finding check_5fbb5c80a713_8.role true ↔ e.sameCase = true ∧
    e.identity check_5fbb5c80a713_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5fbb5c80a713_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5fbb5c80a713_8.office check_5fbb5c80a713_8.remit = .yes :=
  seen_iff check_5fbb5c80a713_8 e
example : tests check_5fbb5c80a713_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第九条（节选）　县（市）人民政府应当建立城市市容和环境卫生举报、投诉、处理和反馈制度。
机构身份与应办事项记录
-/
def check_5fbb5c80a713_9 : Rule :=
  ⟨"县（市）人民政府", "建立城市市容和环境卫生举报、投诉、处理和反馈制度", .duty⟩
theorem rule_5fbb5c80a713_9 (e : Evidence) :
    review check_5fbb5c80a713_9 e = finding check_5fbb5c80a713_9.role true ↔ e.sameCase = true ∧
    e.identity check_5fbb5c80a713_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5fbb5c80a713_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5fbb5c80a713_9.office check_5fbb5c80a713_9.remit = .yes :=
  seen_iff check_5fbb5c80a713_9 e
example : tests check_5fbb5c80a713_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第十一条（节选）　县（市）人民政府住房城乡建设或者其他城市市容和环境卫生主管部门应当加强对责任区城市市容和环境卫生的监督检查。
机构身份与应办事项记录
-/
def check_5fbb5c80a713_11 : Rule :=
  ⟨"县（市）人民政府住房城乡建设或者其他城市市容和环境卫生主管部门", "加强对责任区城市市容和环境卫生的监督检查", .duty⟩
theorem rule_5fbb5c80a713_11 (e : Evidence) :
    review check_5fbb5c80a713_11 e = finding check_5fbb5c80a713_11.role true ↔ e.sameCase = true ∧
    e.identity check_5fbb5c80a713_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5fbb5c80a713_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5fbb5c80a713_11.office check_5fbb5c80a713_11.remit = .yes :=
  seen_iff check_5fbb5c80a713_11 e
example : tests check_5fbb5c80a713_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第二十一条（节选）　县（市）人民政府应当合理规划布局集贸市场，完善配套设施，引导农产品、日用小商品经营者进入经营场所规范经营。
机构身份与应办事项记录
-/
def check_5fbb5c80a713_21 : Rule :=
  ⟨"县（市）人民政府", "合理规划布局集贸市场，完善配套设施，引导农产品、日用小商品经营者进入经营场所规范经营", .duty⟩
theorem rule_5fbb5c80a713_21 (e : Evidence) :
    review check_5fbb5c80a713_21 e = finding check_5fbb5c80a713_21.role true ↔ e.sameCase = true ∧
    e.identity check_5fbb5c80a713_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5fbb5c80a713_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5fbb5c80a713_21.office check_5fbb5c80a713_21.remit = .yes :=
  seen_iff check_5fbb5c80a713_21 e
example : tests check_5fbb5c80a713_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第二十六条（节选）　产权单位应当对已架设的各类杆、管线、桩及其附属设施进行定期维护，确保完好、整洁。
机构身份与应办事项记录
-/
def check_5fbb5c80a713_26 : Rule :=
  ⟨"产权单位", "对已架设的各类杆、管线、桩及其附属设施进行定期维护，确保完好、整洁", .duty⟩
theorem rule_5fbb5c80a713_26 (e : Evidence) :
    review check_5fbb5c80a713_26 e = finding check_5fbb5c80a713_26.role true ↔ e.sameCase = true ∧
    e.identity check_5fbb5c80a713_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5fbb5c80a713_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5fbb5c80a713_26.office check_5fbb5c80a713_26.remit = .yes :=
  seen_iff check_5fbb5c80a713_26 e
example : tests check_5fbb5c80a713_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第四十二条（节选）　县（市）人民政府价格主管部门应当经过成本核算、听证、社会稳定风险评估等法定程序，科学合理制定收费标准，逐步建立计量收费、分类计价的生活垃圾处理收费制度，报请本级人民政府批准后公布实施。
机构身份与应办事项记录
-/
def check_5fbb5c80a713_42 : Rule :=
  ⟨"县（市）人民政府价格主管部门", "经过成本核算、听证、社会稳定风险评估等法定程序，科学合理制定收费标准，逐步建立计量收费、分类计价的生活垃圾处理收费制度，报请本级人民政府批准后公布实施", .duty⟩
theorem rule_5fbb5c80a713_42 (e : Evidence) :
    review check_5fbb5c80a713_42 e = finding check_5fbb5c80a713_42.role true ↔ e.sameCase = true ∧
    e.identity check_5fbb5c80a713_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5fbb5c80a713_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5fbb5c80a713_42.office check_5fbb5c80a713_42.remit = .yes :=
  seen_iff check_5fbb5c80a713_42 e
example : tests check_5fbb5c80a713_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第四十六条（节选）　县（市）住房城乡建设或者其他城市市容和环境卫生主管部门应当对宾馆、饭店、餐馆、食堂等集中产生的餐厨垃圾实行产生登记、定点回收、集中处理制度。
机构身份与应办事项记录
-/
def check_5fbb5c80a713_46 : Rule :=
  ⟨"县（市）住房城乡建设或者其他城市市容和环境卫生主管部门", "对宾馆、饭店、餐馆、食堂等集中产生的餐厨垃圾实行产生登记、定点回收、集中处理制度", .duty⟩
theorem rule_5fbb5c80a713_46 (e : Evidence) :
    review check_5fbb5c80a713_46 e = finding check_5fbb5c80a713_46.role true ↔ e.sameCase = true ∧
    e.identity check_5fbb5c80a713_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5fbb5c80a713_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5fbb5c80a713_46.office check_5fbb5c80a713_46.remit = .yes :=
  seen_iff check_5fbb5c80a713_46 e
example : tests check_5fbb5c80a713_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第四十七条（节选）　建设单位应当按照规定将建筑垃圾污染防治费用列入工程造价，在施工合同中明确工程施工单位的建筑垃圾污染防治责任。
机构身份与应办事项记录
-/
def check_5fbb5c80a713_47 : Rule :=
  ⟨"建设单位", "按照规定将建筑垃圾污染防治费用列入工程造价，在施工合同中明确工程施工单位的建筑垃圾污染防治责任", .duty⟩
theorem rule_5fbb5c80a713_47 (e : Evidence) :
    review check_5fbb5c80a713_47 e = finding check_5fbb5c80a713_47.role true ↔ e.sameCase = true ∧
    e.identity check_5fbb5c80a713_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5fbb5c80a713_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5fbb5c80a713_47.office check_5fbb5c80a713_47.remit = .yes :=
  seen_iff check_5fbb5c80a713_47 e
example : tests check_5fbb5c80a713_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef
原文节选
第四十八条（节选）　县（市）人民政府应当保障城市市容和环境卫生管理的资金投入，加强城市市容和环境卫生执法队伍信息化建设，配备执法记录仪等执法装备。
机构身份与应办事项记录
-/
def check_5fbb5c80a713_48 : Rule :=
  ⟨"县（市）人民政府", "保障城市市容和环境卫生管理的资金投入，加强城市市容和环境卫生执法队伍信息化建设，配备执法记录仪等执法装备", .duty⟩
theorem rule_5fbb5c80a713_48 (e : Evidence) :
    review check_5fbb5c80a713_48 e = finding check_5fbb5c80a713_48.role true ↔ e.sameCase = true ∧
    e.identity check_5fbb5c80a713_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5fbb5c80a713_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5fbb5c80a713_48.office check_5fbb5c80a713_48.remit = .yes :=
  seen_iff check_5fbb5c80a713_48 e
example : tests check_5fbb5c80a713_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第七条（节选）　安宁河流域县级以上地方人民政府应当加大安宁河流域生态环境保护和修复的财政投入，将相关经费依法纳入本级预算。
机构身份与应办事项记录
-/
def check_25d18bb74d44_7 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "加大安宁河流域生态环境保护和修复的财政投入，将相关经费依法纳入本级预算", .duty⟩
theorem rule_25d18bb74d44_7 (e : Evidence) :
    review check_25d18bb74d44_7 e = finding check_25d18bb74d44_7.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_7.office check_25d18bb74d44_7.remit = .yes :=
  seen_iff check_25d18bb74d44_7 e
example : tests check_25d18bb74d44_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第九条（节选）　安宁河流域县级以上地方人民政府及其有关部门和乡（镇）人民政府、街道办事处应当加强安宁河流域生态环境保护和高质量发展的宣传教育，提高公众的生态环境保护意识和素质。
机构身份与应办事项记录
-/
def check_25d18bb74d44_9 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府及其有关部门和乡（镇）人民政府、街道办事处", "加强安宁河流域生态环境保护和高质量发展的宣传教育，提高公众的生态环境保护意识和素质", .duty⟩
theorem rule_25d18bb74d44_9 (e : Evidence) :
    review check_25d18bb74d44_9 e = finding check_25d18bb74d44_9.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_9.office check_25d18bb74d44_9.remit = .yes :=
  seen_iff check_25d18bb74d44_9 e
example : tests check_25d18bb74d44_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第十一条（节选）　安宁河流域县级以上地方人民政府应当定期向本级人民代表大会或者其常务委员会报告本级人民政府安宁河流域保护工作情况。
机构身份与应办事项记录
-/
def check_25d18bb74d44_11 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "定期向本级人民代表大会或者其常务委员会报告本级人民政府安宁河流域保护工作情况", .duty⟩
theorem rule_25d18bb74d44_11 (e : Evidence) :
    review check_25d18bb74d44_11 e = finding check_25d18bb74d44_11.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_11.office check_25d18bb74d44_11.remit = .yes :=
  seen_iff check_25d18bb74d44_11 e
example : tests check_25d18bb74d44_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第十二条（节选）　安宁河流域县级以上地方人民政府应当依法落实长江流域规划体系，结合流域实际组织编制本行政区域的国土空间规划，科学利用水利规划、生态环境保护规划、防震减灾规划等其他专项规划，建立以发展规划为统领，以空间规划为基础，以专项规划、区域规划为支撑的安宁河流域规划体系，统筹发挥规划对推进安宁河流域生态环境保护和高质量发展的引领、指导和约束作用。
机构身份与应办事项记录
-/
def check_25d18bb74d44_12 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "依法落实长江流域规划体系，结合流域实际组织编制本行政区域的国土空间规划，科学利用水利规划、生态环境保护规划、防震减灾规划等其他专项规划，建立以发展规划为统领，以空间规划为基础，以专项规划、区域规划为支撑的安宁河流域规划体系，统筹发挥规划对推进安宁河流域生态环境保护和高质量发展的引领、指导和约束作用", .duty⟩
theorem rule_25d18bb74d44_12 (e : Evidence) :
    review check_25d18bb74d44_12 e = finding check_25d18bb74d44_12.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_12.office check_25d18bb74d44_12.remit = .yes :=
  seen_iff check_25d18bb74d44_12 e
example : tests check_25d18bb74d44_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第十四条（节选）　安宁河流域县级以上地方人民政府应当依据国土空间规划，制定开垦耕地计划，在安宁河流域耕地开垦适宜区域组织实施开垦耕地，并建立管护机制，确保耕地长期稳定利用。
机构身份与应办事项记录
-/
def check_25d18bb74d44_14 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "依据国土空间规划，制定开垦耕地计划，在安宁河流域耕地开垦适宜区域组织实施开垦耕地，并建立管护机制，确保耕地长期稳定利用", .duty⟩
theorem rule_25d18bb74d44_14 (e : Evidence) :
    review check_25d18bb74d44_14 e = finding check_25d18bb74d44_14.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_14.office check_25d18bb74d44_14.remit = .yes :=
  seen_iff check_25d18bb74d44_14 e
example : tests check_25d18bb74d44_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第十五条（节选）　安宁河流域县级以上地方人民政府自然资源主管部门应当依法定期组织开展耕地后备资源调查，掌握耕地后备资源潜力。
机构身份与应办事项记录
-/
def check_25d18bb74d44_15 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府自然资源主管部门", "依法定期组织开展耕地后备资源调查，掌握耕地后备资源潜力", .duty⟩
theorem rule_25d18bb74d44_15 (e : Evidence) :
    review check_25d18bb74d44_15 e = finding check_25d18bb74d44_15.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_15.office check_25d18bb74d44_15.remit = .yes :=
  seen_iff check_25d18bb74d44_15 e
example : tests check_25d18bb74d44_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第十七条（节选）　安宁河流域县级以上地方人民政府应当按照安宁河河湖岸线保护与利用规划，严格控制岸线开发建设，促进岸线合理高效利用。
机构身份与应办事项记录
-/
def check_25d18bb74d44_17 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "按照安宁河河湖岸线保护与利用规划，严格控制岸线开发建设，促进岸线合理高效利用", .duty⟩
theorem rule_25d18bb74d44_17 (e : Evidence) :
    review check_25d18bb74d44_17 e = finding check_25d18bb74d44_17.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_17.office check_25d18bb74d44_17.remit = .yes :=
  seen_iff check_25d18bb74d44_17 e
example : tests check_25d18bb74d44_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第二十条（节选）　安宁河流域县级以上地方人民政府应当根据相关法律、法规以及防震减灾等规划，组织有关部门加强防震减灾工作。
机构身份与应办事项记录
-/
def check_25d18bb74d44_20 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "根据相关法律、法规以及防震减灾等规划，组织有关部门加强防震减灾工作", .duty⟩
theorem rule_25d18bb74d44_20 (e : Evidence) :
    review check_25d18bb74d44_20 e = finding check_25d18bb74d44_20.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_20.office check_25d18bb74d44_20.remit = .yes :=
  seen_iff check_25d18bb74d44_20 e
example : tests check_25d18bb74d44_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第二十三条（节选）　安宁河流域县级以上地方人民政府应当按照安宁河流域生态功能区划采取封山育林、植树造林、种草等保护措施，增加林草植被，防治水土流失，增强水源涵养能力。
机构身份与应办事项记录
-/
def check_25d18bb74d44_23 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "按照安宁河流域生态功能区划采取封山育林、植树造林、种草等保护措施，增加林草植被，防治水土流失，增强水源涵养能力", .duty⟩
theorem rule_25d18bb74d44_23 (e : Evidence) :
    review check_25d18bb74d44_23 e = finding check_25d18bb74d44_23.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_23.office check_25d18bb74d44_23.remit = .yes :=
  seen_iff check_25d18bb74d44_23 e
example : tests check_25d18bb74d44_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第二十四条（节选）　安宁河流域县级以上地方人民政府水行政主管部门应当充分衔接国土空间规划，依法编制安宁河流域防洪规划和抗旱规划。
机构身份与应办事项记录
-/
def check_25d18bb74d44_24 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府水行政主管部门", "充分衔接国土空间规划，依法编制安宁河流域防洪规划和抗旱规划", .duty⟩
theorem rule_25d18bb74d44_24 (e : Evidence) :
    review check_25d18bb74d44_24 e = finding check_25d18bb74d44_24.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_24.office check_25d18bb74d44_24.remit = .yes :=
  seen_iff check_25d18bb74d44_24 e
example : tests check_25d18bb74d44_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第二十五条（节选）　安宁河流域县级以上地方人民政府应当加强对土壤污染防治工作的领导，组织、协调、督促有关部门依法履行土壤污染防治监督管理职责。
机构身份与应办事项记录
-/
def check_25d18bb74d44_25 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "加强对土壤污染防治工作的领导，组织、协调、督促有关部门依法履行土壤污染防治监督管理职责", .duty⟩
theorem rule_25d18bb74d44_25 (e : Evidence) :
    review check_25d18bb74d44_25 e = finding check_25d18bb74d44_25.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_25.office check_25d18bb74d44_25.remit = .yes :=
  seen_iff check_25d18bb74d44_25 e
example : tests check_25d18bb74d44_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第二十九条（节选）　安宁河流域县级以上地方人民政府以及自治州人民政府生态环境主管部门应当采取有效措施，加大对安宁河流域的水污染防治、监管力度，预防、控制和减少水环境污染。
机构身份与应办事项记录
-/
def check_25d18bb74d44_29 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府以及自治州人民政府生态环境主管部门", "采取有效措施，加大对安宁河流域的水污染防治、监管力度，预防、控制和减少水环境污染", .duty⟩
theorem rule_25d18bb74d44_29 (e : Evidence) :
    review check_25d18bb74d44_29 e = finding check_25d18bb74d44_29.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_29.office check_25d18bb74d44_29.remit = .yes :=
  seen_iff check_25d18bb74d44_29 e
example : tests check_25d18bb74d44_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第三十条（节选）　安宁河流域县级以上地方人民政府应当根据上级人民政府下达的总量控制指标，将重点水污染物排放总量控制指标分解落实到排污单位。
机构身份与应办事项记录
-/
def check_25d18bb74d44_30 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "根据上级人民政府下达的总量控制指标，将重点水污染物排放总量控制指标分解落实到排污单位", .duty⟩
theorem rule_25d18bb74d44_30 (e : Evidence) :
    review check_25d18bb74d44_30 e = finding check_25d18bb74d44_30.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_30.office check_25d18bb74d44_30.remit = .yes :=
  seen_iff check_25d18bb74d44_30 e
example : tests check_25d18bb74d44_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第三十二条（节选）　安宁河流域县级以上地方人民政府应当统筹城乡污水集中处理设施以及配套管网建设，加强安宁河干流、主要支流沿岸的城镇、村庄、居民集中居住区厕所改造，建设污水处理设施以及配套管网，并保障其正常运行，提高城乡污水收集处理能力。
机构身份与应办事项记录
-/
def check_25d18bb74d44_32 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "统筹城乡污水集中处理设施以及配套管网建设，加强安宁河干流、主要支流沿岸的城镇、村庄、居民集中居住区厕所改造，建设污水处理设施以及配套管网，并保障其正常运行，提高城乡污水收集处理能力", .duty⟩
theorem rule_25d18bb74d44_32 (e : Evidence) :
    review check_25d18bb74d44_32 e = finding check_25d18bb74d44_32.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_32.office check_25d18bb74d44_32.remit = .yes :=
  seen_iff check_25d18bb74d44_32 e
example : tests check_25d18bb74d44_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第三十六条（节选）　安宁河流域县级以上地方人民政府应当加强对在建和生产矿山生态修复的监督管理，督促采矿权人切实履行矿山污染防治和生态环境修复责任，编制矿山地质环境保护与土地复垦方案，履行边开采、边修复义务。
机构身份与应办事项记录
-/
def check_25d18bb74d44_36 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "加强对在建和生产矿山生态修复的监督管理，督促采矿权人切实履行矿山污染防治和生态环境修复责任，编制矿山地质环境保护与土地复垦方案，履行边开采、边修复义务", .duty⟩
theorem rule_25d18bb74d44_36 (e : Evidence) :
    review check_25d18bb74d44_36 e = finding check_25d18bb74d44_36.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_36.office check_25d18bb74d44_36.remit = .yes :=
  seen_iff check_25d18bb74d44_36 e
example : tests check_25d18bb74d44_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第四十条（节选）　安宁河流域县级以上地方人民政府水行政主管部门应当保护大桥水库、米市水库枢纽工程等本行政区域内各类水利工程，维护水利工程运行秩序，保护水生态安全，防止水污染，依法查处破坏水利工程的各种违法行为。
机构身份与应办事项记录
-/
def check_25d18bb74d44_40 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府水行政主管部门", "保护大桥水库、米市水库枢纽工程等本行政区域内各类水利工程，维护水利工程运行秩序，保护水生态安全，防止水污染，依法查处破坏水利工程的各种违法行为", .duty⟩
theorem rule_25d18bb74d44_40 (e : Evidence) :
    review check_25d18bb74d44_40 e = finding check_25d18bb74d44_40.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_40.office check_25d18bb74d44_40.remit = .yes :=
  seen_iff check_25d18bb74d44_40 e
example : tests check_25d18bb74d44_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第四十一条（节选）　安宁河流域县级以上地方人民政府应当严格执行用水总量和强度双控目标分解任务以及上级水行政主管部门制定的水资源调度方案和年度调度计划。
机构身份与应办事项记录
-/
def check_25d18bb74d44_41 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "严格执行用水总量和强度双控目标分解任务以及上级水行政主管部门制定的水资源调度方案和年度调度计划", .duty⟩
theorem rule_25d18bb74d44_41 (e : Evidence) :
    review check_25d18bb74d44_41 e = finding check_25d18bb74d44_41.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_41.office check_25d18bb74d44_41.remit = .yes :=
  seen_iff check_25d18bb74d44_41 e
example : tests check_25d18bb74d44_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第四十三条（节选）　安宁河流域县级以上地方人民政府应当遵循节水优先、总量控制、保障发展、兼顾需求、政府引导、市场运作的原则，探索建立水权交易制度。
机构身份与应办事项记录
-/
def check_25d18bb74d44_43 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "遵循节水优先、总量控制、保障发展、兼顾需求、政府引导、市场运作的原则，探索建立水权交易制度", .duty⟩
theorem rule_25d18bb74d44_43 (e : Evidence) :
    review check_25d18bb74d44_43 e = finding check_25d18bb74d44_43.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_43.office check_25d18bb74d44_43.remit = .yes :=
  seen_iff check_25d18bb74d44_43 e
example : tests check_25d18bb74d44_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第四十五条（节选）　安宁河流域县级以上地方人民政府应当加强对节约用水工作的领导，建立节约用水工作联动机制，统筹推进和协调解决节约用水工作中的重大问题，推进县域节水型社会建设。
机构身份与应办事项记录
-/
def check_25d18bb74d44_45 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "加强对节约用水工作的领导，建立节约用水工作联动机制，统筹推进和协调解决节约用水工作中的重大问题，推进县域节水型社会建设", .duty⟩
theorem rule_25d18bb74d44_45 (e : Evidence) :
    review check_25d18bb74d44_45 e = finding check_25d18bb74d44_45.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_45.office check_25d18bb74d44_45.remit = .yes :=
  seen_iff check_25d18bb74d44_45 e
example : tests check_25d18bb74d44_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第四十六条（节选）　安宁河流域县级以上地方人民政府应当坚持高质量发展理念，按照安宁河流域相关规划要求合理布局产业和建设项目，推进科技创新和科技成果转化，建设现代化产业体系。
机构身份与应办事项记录
-/
def check_25d18bb74d44_46 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "坚持高质量发展理念，按照安宁河流域相关规划要求合理布局产业和建设项目，推进科技创新和科技成果转化，建设现代化产业体系", .duty⟩
theorem rule_25d18bb74d44_46 (e : Evidence) :
    review check_25d18bb74d44_46 e = finding check_25d18bb74d44_46.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_46.office check_25d18bb74d44_46.remit = .yes :=
  seen_iff check_25d18bb74d44_46 e
example : tests check_25d18bb74d44_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第四十七条（节选）　安宁河流域县级以上地方人民政府应当协同推进新型城镇化战略和乡村振兴战略的实施，因地制宜发展乡村特色产业，培育乡村新产业新业态，整体筹划城镇和乡村发展，建立健全全民覆盖、普惠共享、城乡一体的基本公共服务体系，促进安宁河流域城乡融合发展。
机构身份与应办事项记录
-/
def check_25d18bb74d44_47 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "协同推进新型城镇化战略和乡村振兴战略的实施，因地制宜发展乡村特色产业，培育乡村新产业新业态，整体筹划城镇和乡村发展，建立健全全民覆盖、普惠共享、城乡一体的基本公共服务体系，促进安宁河流域城乡融合发展", .duty⟩
theorem rule_25d18bb74d44_47 (e : Evidence) :
    review check_25d18bb74d44_47 e = finding check_25d18bb74d44_47.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_47.office check_25d18bb74d44_47.remit = .yes :=
  seen_iff check_25d18bb74d44_47 e
example : tests check_25d18bb74d44_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第四十八条（节选）　安宁河流域县级以上地方人民政府应当加强生态保护和安全保障，推进流域城市群生态环境共建共保，促进基础设施互联互通，畅通南向开放大走廊，推进节水型城市、海绵城市建设，提升城市综合承载能力和公共服务能力。
机构身份与应办事项记录
-/
def check_25d18bb74d44_48 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "加强生态保护和安全保障，推进流域城市群生态环境共建共保，促进基础设施互联互通，畅通南向开放大走廊，推进节水型城市、海绵城市建设，提升城市综合承载能力和公共服务能力", .duty⟩
theorem rule_25d18bb74d44_48 (e : Evidence) :
    review check_25d18bb74d44_48 e = finding check_25d18bb74d44_48.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_48.office check_25d18bb74d44_48.remit = .yes :=
  seen_iff check_25d18bb74d44_48 e
example : tests check_25d18bb74d44_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第四十九条（节选）　安宁河流域县级以上地方人民政府应当落实国家粮食安全战略，按照粮食安全责任制要求，承担本行政区域保障国家粮食安全的主体责任，制定粮食生产发展规划，推进高标准农田建设，提高农机装备水平，实施种业振兴行动，加强良种和良田配套，提升粮食可持续生产能力，建设现代优质高效农业示范区。
机构身份与应办事项记录
-/
def check_25d18bb74d44_49 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "落实国家粮食安全战略，按照粮食安全责任制要求，承担本行政区域保障国家粮食安全的主体责任，制定粮食生产发展规划，推进高标准农田建设，提高农机装备水平，实施种业振兴行动，加强良种和良田配套，提升粮食可持续生产能力，建设现代优质高效农业示范区", .duty⟩
theorem rule_25d18bb74d44_49 (e : Evidence) :
    review check_25d18bb74d44_49 e = finding check_25d18bb74d44_49.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_49.office check_25d18bb74d44_49.remit = .yes :=
  seen_iff check_25d18bb74d44_49 e
example : tests check_25d18bb74d44_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第五十三条（节选）　安宁河流域县级以上地方人民政府文广旅主管部门以及有关部门应当根据本地实际和旅游市场以及旅游者需求，采取政策扶持、宣传推介、协调指导等措施，鼓励开发具有本地特色的乡村旅游项目，规范发展观光、民俗、休闲等乡村旅游业。
机构身份与应办事项记录
-/
def check_25d18bb74d44_53 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府文广旅主管部门以及有关部门", "根据本地实际和旅游市场以及旅游者需求，采取政策扶持、宣传推介、协调指导等措施，鼓励开发具有本地特色的乡村旅游项目，规范发展观光、民俗、休闲等乡村旅游业", .duty⟩
theorem rule_25d18bb74d44_53 (e : Evidence) :
    review check_25d18bb74d44_53 e = finding check_25d18bb74d44_53.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_53.office check_25d18bb74d44_53.remit = .yes :=
  seen_iff check_25d18bb74d44_53 e
example : tests check_25d18bb74d44_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第五十四条（节选）　安宁河流域县级以上地方人民政府应当按照尊重自然、生态优先，因地制宜、分类施策，科学规划、统筹兼顾的原则，依托水源保护地和自然保护地等重要生态区域，建立和完善有机串联的生态廊道和生态网络。
机构身份与应办事项记录
-/
def check_25d18bb74d44_54 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "按照尊重自然、生态优先，因地制宜、分类施策，科学规划、统筹兼顾的原则，依托水源保护地和自然保护地等重要生态区域，建立和完善有机串联的生态廊道和生态网络", .duty⟩
theorem rule_25d18bb74d44_54 (e : Evidence) :
    review check_25d18bb74d44_54 e = finding check_25d18bb74d44_54.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_54.office check_25d18bb74d44_54.remit = .yes :=
  seen_iff check_25d18bb74d44_54 e
example : tests check_25d18bb74d44_54 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第五十五条（节选）　安宁河流域县级以上地方人民政府应当遵循统筹规划、科学保护、合理利用的原则，根据流域文化遗产特色和优势，编制并实施安宁河流域文化遗产保护规划，加强对红色文化、农耕文化等文化的遗产保护，增强文化遗产保护意识，继承和弘扬优秀特色文化。
机构身份与应办事项记录
-/
def check_25d18bb74d44_55 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "遵循统筹规划、科学保护、合理利用的原则，根据流域文化遗产特色和优势，编制并实施安宁河流域文化遗产保护规划，加强对红色文化、农耕文化等文化的遗产保护，增强文化遗产保护意识，继承和弘扬优秀特色文化", .duty⟩
theorem rule_25d18bb74d44_55 (e : Evidence) :
    review check_25d18bb74d44_55 e = finding check_25d18bb74d44_55.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_55.office check_25d18bb74d44_55.remit = .yes :=
  seen_iff check_25d18bb74d44_55 e
example : tests check_25d18bb74d44_55 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第五十七条（节选）　安宁河流域县级以上地方人民政府及其有关部门应当在各自职责范围内，加强对安宁河谷大石墓等安宁河流域文化遗产的调查、整理、保护和利用，做好彝族漆器髹饰技艺、傈僳族火草织布技艺、邛都洞经音乐、藏族赶马调等非物质文化遗产的保护传承工作。
机构身份与应办事项记录
-/
def check_25d18bb74d44_57 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府及其有关部门", "在各自职责范围内，加强对安宁河谷大石墓等安宁河流域文化遗产的调查、整理、保护和利用，做好彝族漆器髹饰技艺、傈僳族火草织布技艺、邛都洞经音乐、藏族赶马调等非物质文化遗产的保护传承工作", .duty⟩
theorem rule_25d18bb74d44_57 (e : Evidence) :
    review check_25d18bb74d44_57 e = finding check_25d18bb74d44_57.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_57.office check_25d18bb74d44_57.remit = .yes :=
  seen_iff check_25d18bb74d44_57 e
example : tests check_25d18bb74d44_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75
原文节选
第五十九条（节选）　安宁河流域县级以上地方人民政府应当加强文旅产业与工业、农业、水利、交通运输业、服务业等的深度融合。
机构身份与应办事项记录
-/
def check_25d18bb74d44_59 : Rule :=
  ⟨"安宁河流域县级以上地方人民政府", "加强文旅产业与工业、农业、水利、交通运输业、服务业等的深度融合", .duty⟩
theorem rule_25d18bb74d44_59 (e : Evidence) :
    review check_25d18bb74d44_59 e = finding check_25d18bb74d44_59.role true ↔ e.sameCase = true ∧
    e.identity check_25d18bb74d44_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25d18bb74d44_59.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25d18bb74d44_59.office check_25d18bb74d44_59.remit = .yes :=
  seen_iff check_25d18bb74d44_59 e
example : tests check_25d18bb74d44_59 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第四条（节选）　其办事机构负责文明行为促进工作的规划实施、指导协调、督促检查等具体工作。
机构身份与职责记录
-/
def check_73fb3fb68f61_4 : Rule :=
  ⟨"其办事机构", "文明行为促进工作的规划实施、指导协调、督促检查等具体工作", .responsible⟩
theorem rule_73fb3fb68f61_4 (e : Evidence) :
    review check_73fb3fb68f61_4 e = finding check_73fb3fb68f61_4.role true ↔ e.sameCase = true ∧
    e.identity check_73fb3fb68f61_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_73fb3fb68f61_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_73fb3fb68f61_4.office check_73fb3fb68f61_4.remit = .yes :=
  seen_iff check_73fb3fb68f61_4 e
example : tests check_73fb3fb68f61_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第五条（节选）　国家机关、人民团体、企事业单位和社会组织应当按照本条例规定，结合自身实际，积极支持、参与文明行为促进活动。
机构身份与应办事项记录
-/
def check_73fb3fb68f61_5 : Rule :=
  ⟨"国家机关、人民团体、企事业单位和社会组织", "按照本条例规定，结合自身实际，积极支持、参与文明行为促进活动", .duty⟩
theorem rule_73fb3fb68f61_5 (e : Evidence) :
    review check_73fb3fb68f61_5 e = finding check_73fb3fb68f61_5.role true ↔ e.sameCase = true ∧
    e.identity check_73fb3fb68f61_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_73fb3fb68f61_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_73fb3fb68f61_5.office check_73fb3fb68f61_5.remit = .yes :=
  seen_iff check_73fb3fb68f61_5 e
example : tests check_73fb3fb68f61_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第三十条（节选）　国家机关、企事业单位、社会团体以及其他组织应当将文明行为规范纳入本单位职业规范要求和岗位培训内容。
机构身份与应办事项记录
-/
def check_73fb3fb68f61_30 : Rule :=
  ⟨"国家机关、企事业单位、社会团体以及其他组织", "将文明行为规范纳入本单位职业规范要求和岗位培训内容", .duty⟩
theorem rule_73fb3fb68f61_30 (e : Evidence) :
    review check_73fb3fb68f61_30 e = finding check_73fb3fb68f61_30.role true ↔ e.sameCase = true ∧
    e.identity check_73fb3fb68f61_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_73fb3fb68f61_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_73fb3fb68f61_30.office check_73fb3fb68f61_30.remit = .yes :=
  seen_iff check_73fb3fb68f61_30 e
example : tests check_73fb3fb68f61_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第三十二条（节选）　工会、共青团、妇联等群团组织应当根据各自章程规定，发挥自身优势，组织开展具有群体特色的文明行为促进活动。
机构身份与应办事项记录
-/
def check_73fb3fb68f61_32 : Rule :=
  ⟨"工会、共青团、妇联等群团组织", "根据各自章程规定，发挥自身优势，组织开展具有群体特色的文明行为促进活动", .duty⟩
theorem rule_73fb3fb68f61_32 (e : Evidence) :
    review check_73fb3fb68f61_32 e = finding check_73fb3fb68f61_32.role true ↔ e.sameCase = true ∧
    e.identity check_73fb3fb68f61_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_73fb3fb68f61_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_73fb3fb68f61_32.office check_73fb3fb68f61_32.remit = .yes :=
  seen_iff check_73fb3fb68f61_32 e
example : tests check_73fb3fb68f61_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《凉山彝族自治州电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8
原文节选
第二十一条（节选）　县（市）人民政府应当评估本辖区电动自行车停放、充（换）电需求，结合实际规划电动自行车停放场所和集中充（换）电设施建设布点。
机构身份与应办事项记录
-/
def check_023a6a3a325c_21 : Rule :=
  ⟨"县（市）人民政府", "评估本辖区电动自行车停放、充（换）电需求，结合实际规划电动自行车停放场所和集中充（换）电设施建设布点", .duty⟩
theorem rule_023a6a3a325c_21 (e : Evidence) :
    review check_023a6a3a325c_21 e = finding check_023a6a3a325c_21.role true ↔ e.sameCase = true ∧
    e.identity check_023a6a3a325c_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_023a6a3a325c_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_023a6a3a325c_21.office check_023a6a3a325c_21.remit = .yes :=
  seen_iff check_023a6a3a325c_21 e
example : tests check_023a6a3a325c_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
