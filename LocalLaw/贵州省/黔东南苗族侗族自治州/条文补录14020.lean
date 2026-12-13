import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第五条（节选）　州人民政府应当建立流域管理保护工作联席会议制度，强化与邻市（州）、县的跨区域工作协调，及时协调解决流域管理保护重大问题，督促落实管理保护措施。
机构身份与应办事项记录
-/
def check_5a1b3fc336a1_5 : Rule :=
  ⟨"州人民政府", "建立流域管理保护工作联席会议制度，强化与邻市（州）、县的跨区域工作协调，及时协调解决流域管理保护重大问题，督促落实管理保护措施", .duty⟩
theorem rule_5a1b3fc336a1_5 (e : Evidence) :
    review check_5a1b3fc336a1_5 e = finding check_5a1b3fc336a1_5.role true ↔ e.sameCase = true ∧
    e.identity check_5a1b3fc336a1_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5a1b3fc336a1_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5a1b3fc336a1_5.office check_5a1b3fc336a1_5.remit = .yes :=
  seen_iff check_5a1b3fc336a1_5 e
example : tests check_5a1b3fc336a1_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第十条（节选）　州、流域内县级人民政府应当积极探索建立多元化生态保护补偿机制，合理确定补偿范围及补偿标准。
机构身份与应办事项记录
-/
def check_5a1b3fc336a1_10 : Rule :=
  ⟨"州、流域内县级人民政府", "积极探索建立多元化生态保护补偿机制，合理确定补偿范围及补偿标准", .duty⟩
theorem rule_5a1b3fc336a1_10 (e : Evidence) :
    review check_5a1b3fc336a1_10 e = finding check_5a1b3fc336a1_10.role true ↔ e.sameCase = true ∧
    e.identity check_5a1b3fc336a1_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5a1b3fc336a1_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5a1b3fc336a1_10.office check_5a1b3fc336a1_10.remit = .yes :=
  seen_iff check_5a1b3fc336a1_10 e
example : tests check_5a1b3fc336a1_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第十一条（节选）　州、流域内县级人民政府应当每年向同级人民代表大会常务委员会报告㵲阳河流域管理保护工作情况。
机构身份与应办事项记录
-/
def check_5a1b3fc336a1_11 : Rule :=
  ⟨"州、流域内县级人民政府", "每年向同级人民代表大会常务委员会报告㵲阳河流域管理保护工作情况", .duty⟩
theorem rule_5a1b3fc336a1_11 (e : Evidence) :
    review check_5a1b3fc336a1_11 e = finding check_5a1b3fc336a1_11.role true ↔ e.sameCase = true ∧
    e.identity check_5a1b3fc336a1_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5a1b3fc336a1_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5a1b3fc336a1_11.office check_5a1b3fc336a1_11.remit = .yes :=
  seen_iff check_5a1b3fc336a1_11 e
example : tests check_5a1b3fc336a1_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第十七条（节选）　流域内县级水行政主管部门负责本辖区内的水资源管理保护工作。
机构身份与职责记录
-/
def check_5a1b3fc336a1_17 : Rule :=
  ⟨"流域内县级水行政主管部门", "本辖区内的水资源管理保护工作", .responsible⟩
theorem rule_5a1b3fc336a1_17 (e : Evidence) :
    review check_5a1b3fc336a1_17 e = finding check_5a1b3fc336a1_17.role true ↔ e.sameCase = true ∧
    e.identity check_5a1b3fc336a1_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5a1b3fc336a1_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5a1b3fc336a1_17.office check_5a1b3fc336a1_17.remit = .yes :=
  seen_iff check_5a1b3fc336a1_17 e
example : tests check_5a1b3fc336a1_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第十八条（节选）　州水行政主管部门应当会同有关行政管理部门根据国家、省、州的有关规定，提出确立水资源开发利用控制红线、用水效率控制红线、水功能区限制纳污红线的方案，报经有审批权限的政府部门批准后公布施行。
机构身份与应办事项记录
-/
def check_5a1b3fc336a1_18 : Rule :=
  ⟨"州水行政主管部门", "会同有关行政管理部门根据国家、省、州的有关规定，提出确立水资源开发利用控制红线、用水效率控制红线、水功能区限制纳污红线的方案，报经有审批权限的政府部门批准后公布施行", .duty⟩
theorem rule_5a1b3fc336a1_18 (e : Evidence) :
    review check_5a1b3fc336a1_18 e = finding check_5a1b3fc336a1_18.role true ↔ e.sameCase = true ∧
    e.identity check_5a1b3fc336a1_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5a1b3fc336a1_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5a1b3fc336a1_18.office check_5a1b3fc336a1_18.remit = .yes :=
  seen_iff check_5a1b3fc336a1_18 e
example : tests check_5a1b3fc336a1_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第二十二条（节选）　（二）涉河项目建设单位应当编制施工度汛方案，承担施工范围内河道的防汛安全责任。
机构身份与应办事项记录
-/
def check_5a1b3fc336a1_22 : Rule :=
  ⟨"（二）涉河项目建设单位", "编制施工度汛方案，承担施工范围内河道的防汛安全责任", .duty⟩
theorem rule_5a1b3fc336a1_22 (e : Evidence) :
    review check_5a1b3fc336a1_22 e = finding check_5a1b3fc336a1_22.role true ↔ e.sameCase = true ∧
    e.identity check_5a1b3fc336a1_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5a1b3fc336a1_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5a1b3fc336a1_22.office check_5a1b3fc336a1_22.remit = .yes :=
  seen_iff check_5a1b3fc336a1_22 e
example : tests check_5a1b3fc336a1_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第三十二条（节选）　流域内县级人民政府应当依法划定㵲阳河饮用水水源保护区，报省级人民政府批准。
机构身份与应办事项记录
-/
def check_5a1b3fc336a1_32 : Rule :=
  ⟨"流域内县级人民政府", "依法划定㵲阳河饮用水水源保护区，报省级人民政府批准", .duty⟩
theorem rule_5a1b3fc336a1_32 (e : Evidence) :
    review check_5a1b3fc336a1_32 e = finding check_5a1b3fc336a1_32.role true ↔ e.sameCase = true ∧
    e.identity check_5a1b3fc336a1_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5a1b3fc336a1_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5a1b3fc336a1_32.office check_5a1b3fc336a1_32.remit = .yes :=
  seen_iff check_5a1b3fc336a1_32 e
example : tests check_5a1b3fc336a1_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第三十五条（节选）　排污单位应当依法持有排污许可证，并按照排污许可证的规定排放污染物。
机构身份与应办事项记录
-/
def check_5a1b3fc336a1_35 : Rule :=
  ⟨"排污单位", "依法持有排污许可证，并按照排污许可证的规定排放污染物", .duty⟩
theorem rule_5a1b3fc336a1_35 (e : Evidence) :
    review check_5a1b3fc336a1_35 e = finding check_5a1b3fc336a1_35.role true ↔ e.sameCase = true ∧
    e.identity check_5a1b3fc336a1_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5a1b3fc336a1_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5a1b3fc336a1_35.office check_5a1b3fc336a1_35.remit = .yes :=
  seen_iff check_5a1b3fc336a1_35 e
example : tests check_5a1b3fc336a1_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第三十九条（节选）　流域内县级人民政府应当组织建设城乡生活污水、垃圾集中处理等环境基础设施，对城乡生活污水、垃圾进行资源化利用和无害化处理，并保障其正常运行。
机构身份与应办事项记录
-/
def check_5a1b3fc336a1_39 : Rule :=
  ⟨"流域内县级人民政府", "组织建设城乡生活污水、垃圾集中处理等环境基础设施，对城乡生活污水、垃圾进行资源化利用和无害化处理，并保障其正常运行", .duty⟩
theorem rule_5a1b3fc336a1_39 (e : Evidence) :
    review check_5a1b3fc336a1_39 e = finding check_5a1b3fc336a1_39.role true ↔ e.sameCase = true ∧
    e.identity check_5a1b3fc336a1_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5a1b3fc336a1_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5a1b3fc336a1_39.office check_5a1b3fc336a1_39.remit = .yes :=
  seen_iff check_5a1b3fc336a1_39 e
example : tests check_5a1b3fc336a1_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第四十一条（节选）　州、流域内县级人民政府应当按照国家规定和流域保护的需要，限期淘汰本行政区域内落后的生产技术、工艺、设备、产能。
机构身份与应办事项记录
-/
def check_5a1b3fc336a1_41 : Rule :=
  ⟨"州、流域内县级人民政府", "按照国家规定和流域保护的需要，限期淘汰本行政区域内落后的生产技术、工艺、设备、产能", .duty⟩
theorem rule_5a1b3fc336a1_41 (e : Evidence) :
    review check_5a1b3fc336a1_41 e = finding check_5a1b3fc336a1_41.role true ↔ e.sameCase = true ∧
    e.identity check_5a1b3fc336a1_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5a1b3fc336a1_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5a1b3fc336a1_41.office check_5a1b3fc336a1_41.remit = .yes :=
  seen_iff check_5a1b3fc336a1_41 e
example : tests check_5a1b3fc336a1_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第四十二条（节选）　州、流域内县级人民政府应当推进企业向工业园区集中，加强对工业园区企业污染物的处理，确保工业园区污染物达标排放。
机构身份与应办事项记录
-/
def check_5a1b3fc336a1_42 : Rule :=
  ⟨"州、流域内县级人民政府", "推进企业向工业园区集中，加强对工业园区企业污染物的处理，确保工业园区污染物达标排放", .duty⟩
theorem rule_5a1b3fc336a1_42 (e : Evidence) :
    review check_5a1b3fc336a1_42 e = finding check_5a1b3fc336a1_42.role true ↔ e.sameCase = true ∧
    e.identity check_5a1b3fc336a1_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5a1b3fc336a1_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5a1b3fc336a1_42.office check_5a1b3fc336a1_42.remit = .yes :=
  seen_iff check_5a1b3fc336a1_42 e
example : tests check_5a1b3fc336a1_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第四十九条（节选）　流域内县级人民政府应当对本行政区域内的河流漂浮物、有害藻类等进行打捞清理，并进行无害化处理。
机构身份与应办事项记录
-/
def check_5a1b3fc336a1_49 : Rule :=
  ⟨"流域内县级人民政府", "对本行政区域内的河流漂浮物、有害藻类等进行打捞清理，并进行无害化处理", .duty⟩
theorem rule_5a1b3fc336a1_49 (e : Evidence) :
    review check_5a1b3fc336a1_49 e = finding check_5a1b3fc336a1_49.role true ↔ e.sameCase = true ∧
    e.identity check_5a1b3fc336a1_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5a1b3fc336a1_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5a1b3fc336a1_49.office check_5a1b3fc336a1_49.remit = .yes :=
  seen_iff check_5a1b3fc336a1_49 e
example : tests check_5a1b3fc336a1_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第四条（节选）　州、县（市）人民政府应当加强对乡村清洁工作的组织领导，统筹规划、因地制宜建设乡村清洁设施，鼓励和支持社会主体参与乡村清洁设施建设与管理。
机构身份与应办事项记录
-/
def check_1b92b0c33d88_4 : Rule :=
  ⟨"州、县（市）人民政府", "加强对乡村清洁工作的组织领导，统筹规划、因地制宜建设乡村清洁设施，鼓励和支持社会主体参与乡村清洁设施建设与管理", .duty⟩
theorem rule_1b92b0c33d88_4 (e : Evidence) :
    review check_1b92b0c33d88_4 e = finding check_1b92b0c33d88_4.role true ↔ e.sameCase = true ∧
    e.identity check_1b92b0c33d88_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1b92b0c33d88_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1b92b0c33d88_4.office check_1b92b0c33d88_4.remit = .yes :=
  seen_iff check_1b92b0c33d88_4 e
example : tests check_1b92b0c33d88_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处负责组织实施辖区范围内的乡村清洁工作，指导和督促村（居）民委员会履行好相关职责。
机构身份与职责记录
-/
def check_1b92b0c33d88_5 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "组织实施辖区范围内的乡村清洁工作，指导和督促村（居）民委员会履行好相关职责", .responsible⟩
theorem rule_1b92b0c33d88_5 (e : Evidence) :
    review check_1b92b0c33d88_5 e = finding check_1b92b0c33d88_5.role true ↔ e.sameCase = true ∧
    e.identity check_1b92b0c33d88_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1b92b0c33d88_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1b92b0c33d88_5.office check_1b92b0c33d88_5.remit = .yes :=
  seen_iff check_1b92b0c33d88_5 e
example : tests check_1b92b0c33d88_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第九条（节选）　各级人民政府应当建立政府扶持、村集体经济组织投入、村民自筹、产生者付费、社会资金支持的乡村清洁经费多元化投入机制。
机构身份与应办事项记录
-/
def check_1b92b0c33d88_9 : Rule :=
  ⟨"各级人民政府", "建立政府扶持、村集体经济组织投入、村民自筹、产生者付费、社会资金支持的乡村清洁经费多元化投入机制", .duty⟩
theorem rule_1b92b0c33d88_9 (e : Evidence) :
    review check_1b92b0c33d88_9 e = finding check_1b92b0c33d88_9.role true ↔ e.sameCase = true ∧
    e.identity check_1b92b0c33d88_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1b92b0c33d88_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1b92b0c33d88_9.office check_1b92b0c33d88_9.remit = .yes :=
  seen_iff check_1b92b0c33d88_9 e
example : tests check_1b92b0c33d88_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第十条（节选）　各级人民政府应当按照乡村清洁的要求，规划、建设和配备生产生活垃圾、污水、人畜粪污、农业废弃物的收集、清运、处理等清洁设施、设备，完善区域性集中处置设施场所。
机构身份与应办事项记录
-/
def check_1b92b0c33d88_10 : Rule :=
  ⟨"各级人民政府", "按照乡村清洁的要求，规划、建设和配备生产生活垃圾、污水、人畜粪污、农业废弃物的收集、清运、处理等清洁设施、设备，完善区域性集中处置设施场所", .duty⟩
theorem rule_1b92b0c33d88_10 (e : Evidence) :
    review check_1b92b0c33d88_10 e = finding check_1b92b0c33d88_10.role true ↔ e.sameCase = true ∧
    e.identity check_1b92b0c33d88_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1b92b0c33d88_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1b92b0c33d88_10.office check_1b92b0c33d88_10.remit = .yes :=
  seen_iff check_1b92b0c33d88_10 e
example : tests check_1b92b0c33d88_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第十五条（节选）　县（市）人民政府应当建立和完善乡村生产生活垃圾城乡统筹收运处置机制，实现减量化、资源化、无害化处理。
机构身份与应办事项记录
-/
def check_1b92b0c33d88_15 : Rule :=
  ⟨"县（市）人民政府", "建立和完善乡村生产生活垃圾城乡统筹收运处置机制，实现减量化、资源化、无害化处理", .duty⟩
theorem rule_1b92b0c33d88_15 (e : Evidence) :
    review check_1b92b0c33d88_15 e = finding check_1b92b0c33d88_15.role true ↔ e.sameCase = true ∧
    e.identity check_1b92b0c33d88_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1b92b0c33d88_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1b92b0c33d88_15.office check_1b92b0c33d88_15.remit = .yes :=
  seen_iff check_1b92b0c33d88_15 e
example : tests check_1b92b0c33d88_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第二十二条（节选）　乡村生产生活垃圾、污水处理等清洁设备、设施和卫生公厕的产权人、管理人应当加强设备、设施的日常管理和维护，确保正常运行。
机构身份与应办事项记录
-/
def check_1b92b0c33d88_22 : Rule :=
  ⟨"乡村生产生活垃圾、污水处理等清洁设备、设施和卫生公厕的产权人、管理人", "加强设备、设施的日常管理和维护，确保正常运行", .duty⟩
theorem rule_1b92b0c33d88_22 (e : Evidence) :
    review check_1b92b0c33d88_22 e = finding check_1b92b0c33d88_22.role true ↔ e.sameCase = true ∧
    e.identity check_1b92b0c33d88_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1b92b0c33d88_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1b92b0c33d88_22.office check_1b92b0c33d88_22.remit = .yes :=
  seen_iff check_1b92b0c33d88_22 e
example : tests check_1b92b0c33d88_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第二十六条（节选）　村（居）民委员会可以根据条件聘用保洁员，负责公共区域清扫保洁和清洁设施日常维护。
机构身份与可选事项记录
-/
def check_1b92b0c33d88_26 : Rule :=
  ⟨"村（居）民委员会", "根据条件聘用保洁员，负责公共区域清扫保洁和清洁设施日常维护", .permission⟩
theorem rule_1b92b0c33d88_26 (e : Evidence) :
    review check_1b92b0c33d88_26 e = finding check_1b92b0c33d88_26.role true ↔ e.sameCase = true ∧
    e.identity check_1b92b0c33d88_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1b92b0c33d88_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1b92b0c33d88_26.office check_1b92b0c33d88_26.remit = .yes :=
  seen_iff check_1b92b0c33d88_26 e
example : tests check_1b92b0c33d88_26 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州月亮山梯田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d90b6325cd
原文节选
第七条（节选）　有关乡镇人民政府应当按照相关法律法规和本条例的规定，做好保护管理工作。
机构身份与应办事项记录
-/
def check_97375c274624_7 : Rule :=
  ⟨"有关乡镇人民政府", "按照相关法律法规和本条例的规定，做好保护管理工作", .duty⟩
theorem rule_97375c274624_7 (e : Evidence) :
    review check_97375c274624_7 e = finding check_97375c274624_7.role true ↔ e.sameCase = true ∧
    e.identity check_97375c274624_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_97375c274624_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_97375c274624_7.office check_97375c274624_7.remit = .yes :=
  seen_iff check_97375c274624_7 e
example : tests check_97375c274624_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第四条（节选）　锦屏县人民政府负责隆里古城的保护和监督管理工作，将古城保护纳入国民经济和社会发展规划并组织实施。
机构身份与职责记录
-/
def check_7f70057ee054_4 : Rule :=
  ⟨"锦屏县人民政府", "隆里古城的保护和监督管理工作，将古城保护纳入国民经济和社会发展规划并组织实施", .responsible⟩
theorem rule_7f70057ee054_4 (e : Evidence) :
    review check_7f70057ee054_4 e = finding check_7f70057ee054_4.role true ↔ e.sameCase = true ∧
    e.identity check_7f70057ee054_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7f70057ee054_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7f70057ee054_4.office check_7f70057ee054_4.remit = .yes :=
  seen_iff check_7f70057ee054_4 e
example : tests check_7f70057ee054_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第八条（节选）　锦屏县人民政府应当依法编制隆里古城保护规划，按照规定程序报经批准后向社会公布。
机构身份与应办事项记录
-/
def check_7f70057ee054_8 : Rule :=
  ⟨"锦屏县人民政府", "依法编制隆里古城保护规划，按照规定程序报经批准后向社会公布", .duty⟩
theorem rule_7f70057ee054_8 (e : Evidence) :
    review check_7f70057ee054_8 e = finding check_7f70057ee054_8.role true ↔ e.sameCase = true ∧
    e.identity check_7f70057ee054_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7f70057ee054_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7f70057ee054_8.office check_7f70057ee054_8.remit = .yes :=
  seen_iff check_7f70057ee054_8 e
example : tests check_7f70057ee054_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第十八条（节选）　锦屏县人民政府应当根据隆里古城保护需要，疏解核心保护区内居住人口，改善居民居住条件。
机构身份与应办事项记录
-/
def check_7f70057ee054_18 : Rule :=
  ⟨"锦屏县人民政府", "根据隆里古城保护需要，疏解核心保护区内居住人口，改善居民居住条件", .duty⟩
theorem rule_7f70057ee054_18 (e : Evidence) :
    review check_7f70057ee054_18 e = finding check_7f70057ee054_18.role true ↔ e.sameCase = true ∧
    e.identity check_7f70057ee054_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7f70057ee054_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7f70057ee054_18.office check_7f70057ee054_18.remit = .yes :=
  seen_iff check_7f70057ee054_18 e
example : tests check_7f70057ee054_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第二十一条（节选）　锦屏县人民政府应当统筹隆里古城资源，根据功能规划布局，明确区块业态，培育以乡土文化、乡村物产、乡间手艺、乡居生活为依托的自然生态农业和传统手工文化创意产业，支持隆里古城文化、旅游、商贸等产业发展。
机构身份与应办事项记录
-/
def check_7f70057ee054_21 : Rule :=
  ⟨"锦屏县人民政府", "统筹隆里古城资源，根据功能规划布局，明确区块业态，培育以乡土文化、乡村物产、乡间手艺、乡居生活为依托的自然生态农业和传统手工文化创意产业，支持隆里古城文化、旅游、商贸等产业发展", .duty⟩
theorem rule_7f70057ee054_21 (e : Evidence) :
    review check_7f70057ee054_21 e = finding check_7f70057ee054_21.role true ↔ e.sameCase = true ∧
    e.identity check_7f70057ee054_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7f70057ee054_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7f70057ee054_21.office check_7f70057ee054_21.remit = .yes :=
  seen_iff check_7f70057ee054_21 e
example : tests check_7f70057ee054_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第二十三条（节选）　隆里乡人民政府、隆里古城保护管理机构应当按照安全规范、干净整洁、文明有序、便民利民的要求，做好隆里古城内公共秩序、环境卫生的监督管理，完善垃圾站点、公共厕所等设施建设，督促责任人落实环境卫生责任，保持古城干净整洁。
机构身份与应办事项记录
-/
def check_7f70057ee054_23 : Rule :=
  ⟨"隆里乡人民政府、隆里古城保护管理机构", "按照安全规范、干净整洁、文明有序、便民利民的要求，做好隆里古城内公共秩序、环境卫生的监督管理，完善垃圾站点、公共厕所等设施建设，督促责任人落实环境卫生责任，保持古城干净整洁", .duty⟩
theorem rule_7f70057ee054_23 (e : Evidence) :
    review check_7f70057ee054_23 e = finding check_7f70057ee054_23.role true ↔ e.sameCase = true ∧
    e.identity check_7f70057ee054_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7f70057ee054_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7f70057ee054_23.office check_7f70057ee054_23.remit = .yes :=
  seen_iff check_7f70057ee054_23 e
example : tests check_7f70057ee054_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
