import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《迪庆藏族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9
原文节选
第十条（节选）　单位、企业、其他组织和个体经营者负责其管理、使用区域内的清洁工作。
机构身份与职责记录
-/
def check_9c91266d1792_10 : Rule :=
  ⟨"单位、企业、其他组织和个体经营者", "其管理、使用区域内的清洁工作", .responsible⟩
theorem rule_9c91266d1792_10 (e : Evidence) :
    review check_9c91266d1792_10 e = finding check_9c91266d1792_10.role true ↔ e.sameCase = true ∧
    e.identity check_9c91266d1792_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c91266d1792_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c91266d1792_10.office check_9c91266d1792_10.remit = .yes :=
  seen_iff check_9c91266d1792_10 e
example : tests check_9c91266d1792_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《迪庆藏族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9
原文节选
第十二条（节选）　县（市）、乡（镇）人民政府应当积极推行生活垃圾源头减量、分类投放、分类收集、集中转运处置，实现减量化、无害化处理和资源化利用。
机构身份与应办事项记录
-/
def check_9c91266d1792_12 : Rule :=
  ⟨"县（市）、乡（镇）人民政府", "积极推行生活垃圾源头减量、分类投放、分类收集、集中转运处置，实现减量化、无害化处理和资源化利用", .duty⟩
theorem rule_9c91266d1792_12 (e : Evidence) :
    review check_9c91266d1792_12 e = finding check_9c91266d1792_12.role true ↔ e.sameCase = true ∧
    e.identity check_9c91266d1792_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c91266d1792_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c91266d1792_12.office check_9c91266d1792_12.remit = .yes :=
  seen_iff check_9c91266d1792_12 e
example : tests check_9c91266d1792_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《迪庆藏族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9
原文节选
第十三条（节选）　县（市）人民政府应当因地制宜，科学划定建筑垃圾收纳场所或者建筑垃圾临时堆放点，加强建筑垃圾处置设施、场所建设，规范和监督建筑垃圾处置。
机构身份与应办事项记录
-/
def check_9c91266d1792_13 : Rule :=
  ⟨"县（市）人民政府", "因地制宜，科学划定建筑垃圾收纳场所或者建筑垃圾临时堆放点，加强建筑垃圾处置设施、场所建设，规范和监督建筑垃圾处置", .duty⟩
theorem rule_9c91266d1792_13 (e : Evidence) :
    review check_9c91266d1792_13 e = finding check_9c91266d1792_13.role true ↔ e.sameCase = true ∧
    e.identity check_9c91266d1792_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c91266d1792_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c91266d1792_13.office check_9c91266d1792_13.remit = .yes :=
  seen_iff check_9c91266d1792_13 e
example : tests check_9c91266d1792_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《迪庆藏族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9
原文节选
第十五条（节选）　餐饮业经营者、集体餐饮和食品加工单位应当设置符合标准的收集容器，单独收集、存放、处理餐厨废弃物。
机构身份与应办事项记录
-/
def check_9c91266d1792_15 : Rule :=
  ⟨"餐饮业经营者、集体餐饮和食品加工单位", "设置符合标准的收集容器，单独收集、存放、处理餐厨废弃物", .duty⟩
theorem rule_9c91266d1792_15 (e : Evidence) :
    review check_9c91266d1792_15 e = finding check_9c91266d1792_15.role true ↔ e.sameCase = true ∧
    e.identity check_9c91266d1792_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c91266d1792_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c91266d1792_15.office check_9c91266d1792_15.remit = .yes :=
  seen_iff check_9c91266d1792_15 e
example : tests check_9c91266d1792_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《迪庆藏族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9
原文节选
第十八条（节选）　县（市）、乡（镇）人民政府应当合理设置乡村卫生公厕，加强使用维护管理，积极推进农村卫生户厕改造，提高农村卫生户厕普及率。
机构身份与应办事项记录
-/
def check_9c91266d1792_18 : Rule :=
  ⟨"县（市）、乡（镇）人民政府", "合理设置乡村卫生公厕，加强使用维护管理，积极推进农村卫生户厕改造，提高农村卫生户厕普及率", .duty⟩
theorem rule_9c91266d1792_18 (e : Evidence) :
    review check_9c91266d1792_18 e = finding check_9c91266d1792_18.role true ↔ e.sameCase = true ∧
    e.identity check_9c91266d1792_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c91266d1792_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c91266d1792_18.office check_9c91266d1792_18.remit = .yes :=
  seen_iff check_9c91266d1792_18 e
example : tests check_9c91266d1792_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《迪庆藏族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9
原文节选
第二十条（节选）　县（市）、乡（镇）人民政府应当坚持规划先行，优化乡村发展布局，分类有序推进村庄建设，优化村庄生产生活生态空间，加强对村容村貌的日常监督和管理。
机构身份与应办事项记录
-/
def check_9c91266d1792_20 : Rule :=
  ⟨"县（市）、乡（镇）人民政府", "坚持规划先行，优化乡村发展布局，分类有序推进村庄建设，优化村庄生产生活生态空间，加强对村容村貌的日常监督和管理", .duty⟩
theorem rule_9c91266d1792_20 (e : Evidence) :
    review check_9c91266d1792_20 e = finding check_9c91266d1792_20.role true ↔ e.sameCase = true ∧
    e.identity check_9c91266d1792_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c91266d1792_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c91266d1792_20.office check_9c91266d1792_20.remit = .yes :=
  seen_iff check_9c91266d1792_20 e
example : tests check_9c91266d1792_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《迪庆藏族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9
原文节选
第二十一条（节选）　各级人民政府应当组织开展多种形式的乡村清洁宣传教育，增强公民环境保护意识，引导公民参与乡村清洁活动。
机构身份与应办事项记录
-/
def check_9c91266d1792_21 : Rule :=
  ⟨"各级人民政府", "组织开展多种形式的乡村清洁宣传教育，增强公民环境保护意识，引导公民参与乡村清洁活动", .duty⟩
theorem rule_9c91266d1792_21 (e : Evidence) :
    review check_9c91266d1792_21 e = finding check_9c91266d1792_21.role true ↔ e.sameCase = true ∧
    e.identity check_9c91266d1792_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c91266d1792_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c91266d1792_21.office check_9c91266d1792_21.remit = .yes :=
  seen_iff check_9c91266d1792_21 e
example : tests check_9c91266d1792_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《迪庆藏族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
原文节选
第五条（节选）　县级以上人民政府应当加强对古树名木保护管理工作的组织领导，将古树名木保护管理纳入国民经济和社会发展规划以及国土空间规划，将古树名木保护管理所需经费及日常养护补助列入本级政府财政预算。
机构身份与应办事项记录
-/
def check_20a2868f4a04_5 : Rule :=
  ⟨"县级以上人民政府", "加强对古树名木保护管理工作的组织领导，将古树名木保护管理纳入国民经济和社会发展规划以及国土空间规划，将古树名木保护管理所需经费及日常养护补助列入本级政府财政预算", .duty⟩
theorem rule_20a2868f4a04_5 (e : Evidence) :
    review check_20a2868f4a04_5 e = finding check_20a2868f4a04_5.role true ↔ e.sameCase = true ∧
    e.identity check_20a2868f4a04_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_20a2868f4a04_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_20a2868f4a04_5.office check_20a2868f4a04_5.remit = .yes :=
  seen_iff check_20a2868f4a04_5 e
example : tests check_20a2868f4a04_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《迪庆藏族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
原文节选
第十条（节选）　县级古树名木行政主管部门应当与养护责任人签订责任书或者养护协议，明确养护权利和义务等事项。
机构身份与应办事项记录
-/
def check_20a2868f4a04_10 : Rule :=
  ⟨"县级古树名木行政主管部门", "与养护责任人签订责任书或者养护协议，明确养护权利和义务等事项", .duty⟩
theorem rule_20a2868f4a04_10 (e : Evidence) :
    review check_20a2868f4a04_10 e = finding check_20a2868f4a04_10.role true ↔ e.sameCase = true ∧
    e.identity check_20a2868f4a04_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_20a2868f4a04_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_20a2868f4a04_10.office check_20a2868f4a04_10.remit = .yes :=
  seen_iff check_20a2868f4a04_10 e
example : tests check_20a2868f4a04_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《迪庆藏族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0bf1d5a00e3
原文节选
第十三条（节选）　县级古树名木行政主管部门应当根据树木生长状况及原生地实际情况，划定保护范围，设置支撑架、保护栏、避雷装置等保护设施，设立保护标志。
机构身份与应办事项记录
-/
def check_20a2868f4a04_13 : Rule :=
  ⟨"县级古树名木行政主管部门", "根据树木生长状况及原生地实际情况，划定保护范围，设置支撑架、保护栏、避雷装置等保护设施，设立保护标志", .duty⟩
theorem rule_20a2868f4a04_13 (e : Evidence) :
    review check_20a2868f4a04_13 e = finding check_20a2868f4a04_13.role true ↔ e.sameCase = true ∧
    e.identity check_20a2868f4a04_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_20a2868f4a04_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_20a2868f4a04_13.office check_20a2868f4a04_13.remit = .yes :=
  seen_iff check_20a2868f4a04_13 e
example : tests check_20a2868f4a04_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第六条（节选）　乡（镇）人民政府应当做好本辖区内非物质文化遗产保护工作。
机构身份与应办事项记录
-/
def check_5ec0b2def8e8_6 : Rule :=
  ⟨"乡（镇）人民政府", "做好本辖区内非物质文化遗产保护工作", .duty⟩
theorem rule_5ec0b2def8e8_6 (e : Evidence) :
    review check_5ec0b2def8e8_6 e = finding check_5ec0b2def8e8_6.role true ↔ e.sameCase = true ∧
    e.identity check_5ec0b2def8e8_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5ec0b2def8e8_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5ec0b2def8e8_6.office check_5ec0b2def8e8_6.remit = .yes :=
  seen_iff check_5ec0b2def8e8_6 e
example : tests check_5ec0b2def8e8_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第四条（节选）　州、市人民政府应当建立完善与城市管理工作相适应的协调和保障机制，加大投入，加强市政基础设施和公共服务设施建设，提高城市管理服务水平。
机构身份与应办事项记录
-/
def check_1d9ccb0f1607_4 : Rule :=
  ⟨"州、市人民政府", "建立完善与城市管理工作相适应的协调和保障机制，加大投入，加强市政基础设施和公共服务设施建设，提高城市管理服务水平", .duty⟩
theorem rule_1d9ccb0f1607_4 (e : Evidence) :
    review check_1d9ccb0f1607_4 e = finding check_1d9ccb0f1607_4.role true ↔ e.sameCase = true ∧
    e.identity check_1d9ccb0f1607_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d9ccb0f1607_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d9ccb0f1607_4.office check_1d9ccb0f1607_4.remit = .yes :=
  seen_iff check_1d9ccb0f1607_4 e
example : tests check_1d9ccb0f1607_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第四十五条（节选）　市人民政府可以根据本条例制定城市管理的具体实施办法。
机构身份与可选事项记录
-/
def check_1d9ccb0f1607_45 : Rule :=
  ⟨"市人民政府", "根据本条例制定城市管理的具体实施办法", .permission⟩
theorem rule_1d9ccb0f1607_45 (e : Evidence) :
    review check_1d9ccb0f1607_45 e = finding check_1d9ccb0f1607_45.role true ↔ e.sameCase = true ∧
    e.identity check_1d9ccb0f1607_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1d9ccb0f1607_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1d9ccb0f1607_45.office check_1d9ccb0f1607_45.remit = .yes :=
  seen_iff check_1d9ccb0f1607_45 e
example : tests check_1d9ccb0f1607_45 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
