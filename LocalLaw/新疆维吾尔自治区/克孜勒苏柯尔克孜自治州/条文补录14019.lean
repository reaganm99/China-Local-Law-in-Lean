import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第四条（节选）　州、县（市）人民政府应当加强对供热工作的领导，将供热事业纳入国民经济和社会发展规划。
机构身份与应办事项记录
-/
def check_787e04958ef7_4 : Rule :=
  ⟨"州、县（市）人民政府", "加强对供热工作的领导，将供热事业纳入国民经济和社会发展规划", .duty⟩
theorem rule_787e04958ef7_4 (e : Evidence) :
    review check_787e04958ef7_4 e = finding check_787e04958ef7_4.role true ↔ e.sameCase = true ∧
    e.identity check_787e04958ef7_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_787e04958ef7_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_787e04958ef7_4.office check_787e04958ef7_4.remit = .yes :=
  seen_iff check_787e04958ef7_4 e
example : tests check_787e04958ef7_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第五条（节选）　州、县（市）人民政府住房和城乡建设主管部门负责本行政区域内城市供热用热统一管理和监督工作。
机构身份与职责记录
-/
def check_787e04958ef7_5 : Rule :=
  ⟨"州、县（市）人民政府住房和城乡建设主管部门", "本行政区域内城市供热用热统一管理和监督工作", .responsible⟩
theorem rule_787e04958ef7_5 (e : Evidence) :
    review check_787e04958ef7_5 e = finding check_787e04958ef7_5.role true ↔ e.sameCase = true ∧
    e.identity check_787e04958ef7_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_787e04958ef7_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_787e04958ef7_5.office check_787e04958ef7_5.remit = .yes :=
  seen_iff check_787e04958ef7_5 e
example : tests check_787e04958ef7_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第六条（节选）　发展和改革、自然资源、财政等部门应当对使用清洁能源和可再生能源的供热企业给予支持。
机构身份与应办事项记录
-/
def check_787e04958ef7_6 : Rule :=
  ⟨"发展和改革、自然资源、财政等部门", "对使用清洁能源和可再生能源的供热企业给予支持", .duty⟩
theorem rule_787e04958ef7_6 (e : Evidence) :
    review check_787e04958ef7_6 e = finding check_787e04958ef7_6.role true ↔ e.sameCase = true ∧
    e.identity check_787e04958ef7_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_787e04958ef7_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_787e04958ef7_6.office check_787e04958ef7_6.remit = .yes :=
  seen_iff check_787e04958ef7_6 e
example : tests check_787e04958ef7_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第七条（节选）　县（市）人民政府住房和城乡建设主管部门应当建立供热质量综合评价制度，对供热企业的供热设施运行、维护服务以及安全管理等情况进行检查和考核，并建立诚信档案。
机构身份与应办事项记录
-/
def check_787e04958ef7_7 : Rule :=
  ⟨"县（市）人民政府住房和城乡建设主管部门", "建立供热质量综合评价制度，对供热企业的供热设施运行、维护服务以及安全管理等情况进行检查和考核，并建立诚信档案", .duty⟩
theorem rule_787e04958ef7_7 (e : Evidence) :
    review check_787e04958ef7_7 e = finding check_787e04958ef7_7.role true ↔ e.sameCase = true ∧
    e.identity check_787e04958ef7_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_787e04958ef7_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_787e04958ef7_7.office check_787e04958ef7_7.remit = .yes :=
  seen_iff check_787e04958ef7_7 e
example : tests check_787e04958ef7_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第八条（节选）　州、县（市）人民政府住房和城乡建设主管部门应当建立供热用热举报和投诉制度，公布举报电话和电子信箱，依法调查处理举报和投诉，并将处理结果告知举报人或者投诉人。
机构身份与应办事项记录
-/
def check_787e04958ef7_8 : Rule :=
  ⟨"州、县（市）人民政府住房和城乡建设主管部门", "建立供热用热举报和投诉制度，公布举报电话和电子信箱，依法调查处理举报和投诉，并将处理结果告知举报人或者投诉人", .duty⟩
theorem rule_787e04958ef7_8 (e : Evidence) :
    review check_787e04958ef7_8 e = finding check_787e04958ef7_8.role true ↔ e.sameCase = true ∧
    e.identity check_787e04958ef7_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_787e04958ef7_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_787e04958ef7_8.office check_787e04958ef7_8.remit = .yes :=
  seen_iff check_787e04958ef7_8 e
example : tests check_787e04958ef7_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第十条（节选）　州、县（市）人民政府应当加大对城市公共供热设施建设的投入，鼓励社会资金投资建设供热设施。
机构身份与应办事项记录
-/
def check_787e04958ef7_10 : Rule :=
  ⟨"州、县（市）人民政府", "加大对城市公共供热设施建设的投入，鼓励社会资金投资建设供热设施", .duty⟩
theorem rule_787e04958ef7_10 (e : Evidence) :
    review check_787e04958ef7_10 e = finding check_787e04958ef7_10.role true ↔ e.sameCase = true ∧
    e.identity check_787e04958ef7_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_787e04958ef7_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_787e04958ef7_10.office check_787e04958ef7_10.remit = .yes :=
  seen_iff check_787e04958ef7_10 e
example : tests check_787e04958ef7_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第十四条（节选）　供热企业应当建立供热设施档案。
机构身份与应办事项记录
-/
def check_787e04958ef7_14 : Rule :=
  ⟨"供热企业", "建立供热设施档案", .duty⟩
theorem rule_787e04958ef7_14 (e : Evidence) :
    review check_787e04958ef7_14 e = finding check_787e04958ef7_14.role true ↔ e.sameCase = true ∧
    e.identity check_787e04958ef7_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_787e04958ef7_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_787e04958ef7_14.office check_787e04958ef7_14.remit = .yes :=
  seen_iff check_787e04958ef7_14 e
example : tests check_787e04958ef7_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da
原文节选
第二十九条（节选）　县（市）人民政府价格主管部门应当根据供热成本、国民经济和社会发展要求及社会承受能力，制定或者调整供热价格，报本级人民政府批准后公布实施。
机构身份与应办事项记录
-/
def check_787e04958ef7_29 : Rule :=
  ⟨"县（市）人民政府价格主管部门", "根据供热成本、国民经济和社会发展要求及社会承受能力，制定或者调整供热价格，报本级人民政府批准后公布实施", .duty⟩
theorem rule_787e04958ef7_29 (e : Evidence) :
    review check_787e04958ef7_29 e = finding check_787e04958ef7_29.role true ↔ e.sameCase = true ∧
    e.identity check_787e04958ef7_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_787e04958ef7_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_787e04958ef7_29.office check_787e04958ef7_29.remit = .yes :=
  seen_iff check_787e04958ef7_29 e
example : tests check_787e04958ef7_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e
原文节选
第四条（节选）　州人民政府应当加强对机动车停车场建设管理工作的组织领导，建立综合协调机制，研究解决停车场建设管理工作中的重大问题。
机构身份与应办事项记录
-/
def check_f50eb2e5cae2_4 : Rule :=
  ⟨"州人民政府", "加强对机动车停车场建设管理工作的组织领导，建立综合协调机制，研究解决停车场建设管理工作中的重大问题", .duty⟩
theorem rule_f50eb2e5cae2_4 (e : Evidence) :
    review check_f50eb2e5cae2_4 e = finding check_f50eb2e5cae2_4.role true ↔ e.sameCase = true ∧
    e.identity check_f50eb2e5cae2_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f50eb2e5cae2_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f50eb2e5cae2_4.office check_f50eb2e5cae2_4.remit = .yes :=
  seen_iff check_f50eb2e5cae2_4 e
example : tests check_f50eb2e5cae2_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e
原文节选
第十一条（节选）　县（市）人民政府住房和城乡建设主管部门应当组织制定推进停车资源共享的具体措施，推行错时共享停车。
机构身份与应办事项记录
-/
def check_f50eb2e5cae2_11 : Rule :=
  ⟨"县（市）人民政府住房和城乡建设主管部门", "组织制定推进停车资源共享的具体措施，推行错时共享停车", .duty⟩
theorem rule_f50eb2e5cae2_11 (e : Evidence) :
    review check_f50eb2e5cae2_11 e = finding check_f50eb2e5cae2_11.role true ↔ e.sameCase = true ∧
    e.identity check_f50eb2e5cae2_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f50eb2e5cae2_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f50eb2e5cae2_11.office check_f50eb2e5cae2_11.remit = .yes :=
  seen_iff check_f50eb2e5cae2_11 e
example : tests check_f50eb2e5cae2_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fae908621e
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当协助有关部门做好燃气安全监督检查等相关工作。
机构身份与应办事项记录
-/
def check_3751c6989b44_3 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "协助有关部门做好燃气安全监督检查等相关工作", .duty⟩
theorem rule_3751c6989b44_3 (e : Evidence) :
    review check_3751c6989b44_3 e = finding check_3751c6989b44_3.role true ↔ e.sameCase = true ∧
    e.identity check_3751c6989b44_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3751c6989b44_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3751c6989b44_3.office check_3751c6989b44_3.remit = .yes :=
  seen_iff check_3751c6989b44_3 e
example : tests check_3751c6989b44_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fae908621e
原文节选
第九条（节选）　管道燃气经营者应当配合相关部门做好燃气设施工程的设计、施工、竣工验收工作。
机构身份与应办事项记录
-/
def check_3751c6989b44_9 : Rule :=
  ⟨"管道燃气经营者", "配合相关部门做好燃气设施工程的设计、施工、竣工验收工作", .duty⟩
theorem rule_3751c6989b44_9 (e : Evidence) :
    review check_3751c6989b44_9 e = finding check_3751c6989b44_9.role true ↔ e.sameCase = true ∧
    e.identity check_3751c6989b44_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3751c6989b44_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3751c6989b44_9.office check_3751c6989b44_9.remit = .yes :=
  seen_iff check_3751c6989b44_9 e
example : tests check_3751c6989b44_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州绿色矿山建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05
原文节选
第五条（节选）　州、县（市）人民政府应当加强对绿色矿山建设管理工作的组织领导，将绿色矿山建设纳入国土空间规划和矿产资源总体规划。
机构身份与应办事项记录
-/
def check_fd538ac1607f_5 : Rule :=
  ⟨"州、县（市）人民政府", "加强对绿色矿山建设管理工作的组织领导，将绿色矿山建设纳入国土空间规划和矿产资源总体规划", .duty⟩
theorem rule_fd538ac1607f_5 (e : Evidence) :
    review check_fd538ac1607f_5 e = finding check_fd538ac1607f_5.role true ↔ e.sameCase = true ∧
    e.identity check_fd538ac1607f_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fd538ac1607f_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fd538ac1607f_5.office check_fd538ac1607f_5.remit = .yes :=
  seen_iff check_fd538ac1607f_5 e
example : tests check_fd538ac1607f_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州绿色矿山建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05
原文节选
第六条（节选）　州、县（市）人民政府自然资源主管部门负责本行政区域内绿色矿山统筹协调、监督管理工作。
机构身份与职责记录
-/
def check_fd538ac1607f_6 : Rule :=
  ⟨"州、县（市）人民政府自然资源主管部门", "本行政区域内绿色矿山统筹协调、监督管理工作", .responsible⟩
theorem rule_fd538ac1607f_6 (e : Evidence) :
    review check_fd538ac1607f_6 e = finding check_fd538ac1607f_6.role true ↔ e.sameCase = true ∧
    e.identity check_fd538ac1607f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fd538ac1607f_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fd538ac1607f_6.office check_fd538ac1607f_6.remit = .yes :=
  seen_iff check_fd538ac1607f_6 e
example : tests check_fd538ac1607f_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州绿色矿山建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05
原文节选
第七条（节选）　矿山企业应当承担绿色矿山建设主体责任，按计划开展绿色矿山创建工作，提升创建水平，推进绿色矿山建设。
机构身份与应办事项记录
-/
def check_fd538ac1607f_7 : Rule :=
  ⟨"矿山企业", "承担绿色矿山建设主体责任，按计划开展绿色矿山创建工作，提升创建水平，推进绿色矿山建设", .duty⟩
theorem rule_fd538ac1607f_7 (e : Evidence) :
    review check_fd538ac1607f_7 e = finding check_fd538ac1607f_7.role true ↔ e.sameCase = true ∧
    e.identity check_fd538ac1607f_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fd538ac1607f_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fd538ac1607f_7.office check_fd538ac1607f_7.remit = .yes :=
  seen_iff check_fd538ac1607f_7 e
example : tests check_fd538ac1607f_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州绿色矿山建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05
原文节选
第九条（节选）　矿山企业应当按照标准进行功能分区，健全配套设施，规范管理，因地制宜开展矿区绿化美化，将对矿区及周边生态环境扰动控制在可控范围内。
机构身份与应办事项记录
-/
def check_fd538ac1607f_9 : Rule :=
  ⟨"矿山企业", "按照标准进行功能分区，健全配套设施，规范管理，因地制宜开展矿区绿化美化，将对矿区及周边生态环境扰动控制在可控范围内", .duty⟩
theorem rule_fd538ac1607f_9 (e : Evidence) :
    review check_fd538ac1607f_9 e = finding check_fd538ac1607f_9.role true ↔ e.sameCase = true ∧
    e.identity check_fd538ac1607f_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fd538ac1607f_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fd538ac1607f_9.office check_fd538ac1607f_9.remit = .yes :=
  seen_iff check_fd538ac1607f_9 e
example : tests check_fd538ac1607f_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州绿色矿山建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05
原文节选
第十一条（节选）　矿山企业应当按照减量化、再利用、资源化的原则，综合开发利用共生、伴生矿产资源，科学合理利用废石、尾矿等固体废弃物、废水等，提高资源利用水平。
机构身份与应办事项记录
-/
def check_fd538ac1607f_11 : Rule :=
  ⟨"矿山企业", "按照减量化、再利用、资源化的原则，综合开发利用共生、伴生矿产资源，科学合理利用废石、尾矿等固体废弃物、废水等，提高资源利用水平", .duty⟩
theorem rule_fd538ac1607f_11 (e : Evidence) :
    review check_fd538ac1607f_11 e = finding check_fd538ac1607f_11.role true ↔ e.sameCase = true ∧
    e.identity check_fd538ac1607f_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fd538ac1607f_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fd538ac1607f_11.office check_fd538ac1607f_11.remit = .yes :=
  seen_iff check_fd538ac1607f_11 e
example : tests check_fd538ac1607f_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州绿色矿山建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05
原文节选
第十二条（节选）　矿山企业应当建立生产全过程能耗核算体系，采取节能降耗措施，控制并减少单位产品能耗。
机构身份与应办事项记录
-/
def check_fd538ac1607f_12 : Rule :=
  ⟨"矿山企业", "建立生产全过程能耗核算体系，采取节能降耗措施，控制并减少单位产品能耗", .duty⟩
theorem rule_fd538ac1607f_12 (e : Evidence) :
    review check_fd538ac1607f_12 e = finding check_fd538ac1607f_12.role true ↔ e.sameCase = true ∧
    e.identity check_fd538ac1607f_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fd538ac1607f_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fd538ac1607f_12.office check_fd538ac1607f_12.remit = .yes :=
  seen_iff check_fd538ac1607f_12 e
example : tests check_fd538ac1607f_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州绿色矿山建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05
原文节选
第十五条（节选）　矿山企业应当建立现代企业管理制度，构建企地共建、利益共享、共同发展的矿区社区和谐关系。
机构身份与应办事项记录
-/
def check_fd538ac1607f_15 : Rule :=
  ⟨"矿山企业", "建立现代企业管理制度，构建企地共建、利益共享、共同发展的矿区社区和谐关系", .duty⟩
theorem rule_fd538ac1607f_15 (e : Evidence) :
    review check_fd538ac1607f_15 e = finding check_fd538ac1607f_15.role true ↔ e.sameCase = true ∧
    e.identity check_fd538ac1607f_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fd538ac1607f_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fd538ac1607f_15.office check_fd538ac1607f_15.remit = .yes :=
  seen_iff check_fd538ac1607f_15 e
example : tests check_fd538ac1607f_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州绿色矿山建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05
原文节选
第二十条（节选）　州人民政府应当结合实际组织制定绿色矿山地方标准。
机构身份与应办事项记录
-/
def check_fd538ac1607f_20 : Rule :=
  ⟨"州人民政府", "结合实际组织制定绿色矿山地方标准", .duty⟩
theorem rule_fd538ac1607f_20 (e : Evidence) :
    review check_fd538ac1607f_20 e = finding check_fd538ac1607f_20.role true ↔ e.sameCase = true ∧
    e.identity check_fd538ac1607f_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fd538ac1607f_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fd538ac1607f_20.office check_fd538ac1607f_20.remit = .yes :=
  seen_iff check_fd538ac1607f_20 e
example : tests check_fd538ac1607f_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3aa108f1424c
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当加强对拖欠中小企业款项和农民工工资问题的排查，建立工作台账，及时防范和化解矛盾纠纷。
机构身份与应办事项记录
-/
def check_dc6cc4a09377_4 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "加强对拖欠中小企业款项和农民工工资问题的排查，建立工作台账，及时防范和化解矛盾纠纷", .duty⟩
theorem rule_dc6cc4a09377_4 (e : Evidence) :
    review check_dc6cc4a09377_4 e = finding check_dc6cc4a09377_4.role true ↔ e.sameCase = true ∧
    e.identity check_dc6cc4a09377_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc6cc4a09377_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc6cc4a09377_4.office check_dc6cc4a09377_4.remit = .yes :=
  seen_iff check_dc6cc4a09377_4 e
example : tests check_dc6cc4a09377_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3aa108f1424c
原文节选
第九条（节选）　工程建设领域施工总承包单位应当依法建立并落实农民工工资保证金、农民工工资专用账户、用工实名制登记、代发农民工工资、施工现场维权信息公示制度。
机构身份与应办事项记录
-/
def check_dc6cc4a09377_9 : Rule :=
  ⟨"工程建设领域施工总承包单位", "依法建立并落实农民工工资保证金、农民工工资专用账户、用工实名制登记、代发农民工工资、施工现场维权信息公示制度", .duty⟩
theorem rule_dc6cc4a09377_9 (e : Evidence) :
    review check_dc6cc4a09377_9 e = finding check_dc6cc4a09377_9.role true ↔ e.sameCase = true ∧
    e.identity check_dc6cc4a09377_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc6cc4a09377_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc6cc4a09377_9.office check_dc6cc4a09377_9.remit = .yes :=
  seen_iff check_dc6cc4a09377_9 e
example : tests check_dc6cc4a09377_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3aa108f1424c
原文节选
第十一条（节选）　住房城乡建设、交通运输、水利等相关行业主管部门应当按照各自职责，加强政府投资项目资金监管，督促项目建设单位严格按照相关规定和合同约定支付款项，杜绝截留、挤占、挪用项目资金。
机构身份与应办事项记录
-/
def check_dc6cc4a09377_11 : Rule :=
  ⟨"住房城乡建设、交通运输、水利等相关行业主管部门", "按照各自职责，加强政府投资项目资金监管，督促项目建设单位严格按照相关规定和合同约定支付款项，杜绝截留、挤占、挪用项目资金", .duty⟩
theorem rule_dc6cc4a09377_11 (e : Evidence) :
    review check_dc6cc4a09377_11 e = finding check_dc6cc4a09377_11.role true ↔ e.sameCase = true ∧
    e.identity check_dc6cc4a09377_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc6cc4a09377_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc6cc4a09377_11.office check_dc6cc4a09377_11.remit = .yes :=
  seen_iff check_dc6cc4a09377_11 e
example : tests check_dc6cc4a09377_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904
原文节选
第九条（节选）　阿图什无花果产业主管部门和市场监督管理等部门应当加强阿图什无花果质量监督抽查，并依据有关规定向社会公布监督结果。
机构身份与应办事项记录
-/
def check_db9752601df9_9 : Rule :=
  ⟨"阿图什无花果产业主管部门和市场监督管理等部门", "加强阿图什无花果质量监督抽查，并依据有关规定向社会公布监督结果", .duty⟩
theorem rule_db9752601df9_9 (e : Evidence) :
    review check_db9752601df9_9 e = finding check_db9752601df9_9.role true ↔ e.sameCase = true ∧
    e.identity check_db9752601df9_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_db9752601df9_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_db9752601df9_9.office check_db9752601df9_9.remit = .yes :=
  seen_iff check_db9752601df9_9 e
example : tests check_db9752601df9_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904
原文节选
第十三条（节选）　阿图什无花果产业主管部门应当加强阿图什无花果品牌推介力度，组织生产经营主体参加国内外林果产品展销会、交易会、博览会等展销活动。
机构身份与应办事项记录
-/
def check_db9752601df9_13 : Rule :=
  ⟨"阿图什无花果产业主管部门", "加强阿图什无花果品牌推介力度，组织生产经营主体参加国内外林果产品展销会、交易会、博览会等展销活动", .duty⟩
theorem rule_db9752601df9_13 (e : Evidence) :
    review check_db9752601df9_13 e = finding check_db9752601df9_13.role true ↔ e.sameCase = true ∧
    e.identity check_db9752601df9_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_db9752601df9_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_db9752601df9_13.office check_db9752601df9_13.remit = .yes :=
  seen_iff check_db9752601df9_13 e
example : tests check_db9752601df9_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019402418b392069
原文节选
第八条（节选）　餐饮服务业经营者应当科学合理安装排风机、鼓风机、空调器、冷却塔等产生噪声的设备，安装防止环境噪声超标的隔音、降噪、减震设施，并定期保养维护。
机构身份与应办事项记录
-/
def check_fe5cde4812da_8 : Rule :=
  ⟨"餐饮服务业经营者", "科学合理安装排风机、鼓风机、空调器、冷却塔等产生噪声的设备，安装防止环境噪声超标的隔音、降噪、减震设施，并定期保养维护", .duty⟩
theorem rule_fe5cde4812da_8 (e : Evidence) :
    review check_fe5cde4812da_8 e = finding check_fe5cde4812da_8.role true ↔ e.sameCase = true ∧
    e.identity check_fe5cde4812da_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fe5cde4812da_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fe5cde4812da_8.office check_fe5cde4812da_8.remit = .yes :=
  seen_iff check_fe5cde4812da_8 e
example : tests check_fe5cde4812da_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019402418b392069
原文节选
第九条（节选）　餐饮服务业经营者不得向周边环境或者通过城镇公共雨水、公共污水管道倾倒厨余垃圾。
机构身份与禁止事项记录
-/
def check_fe5cde4812da_9 : Rule :=
  ⟨"餐饮服务业经营者", "向周边环境或者通过城镇公共雨水、公共污水管道倾倒厨余垃圾", .prohibition⟩
theorem rule_fe5cde4812da_9 (e : Evidence) :
    review check_fe5cde4812da_9 e = finding check_fe5cde4812da_9.role true ↔ e.sameCase = true ∧
    e.identity check_fe5cde4812da_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fe5cde4812da_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fe5cde4812da_9.office check_fe5cde4812da_9.remit = .yes :=
  seen_iff check_fe5cde4812da_9 e
example : tests check_fe5cde4812da_9 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
