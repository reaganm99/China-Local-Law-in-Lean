import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第四条（节选）　乡（镇）人民政府应当加强对库尔勒香梨产业高质量发展相关工作的指导、服务和日常监督。
机构身份与应办事项记录
-/
def check_4649d597b744_4 : Rule :=
  ⟨"乡（镇）人民政府", "加强对库尔勒香梨产业高质量发展相关工作的指导、服务和日常监督", .duty⟩
theorem rule_4649d597b744_4 (e : Evidence) :
    review check_4649d597b744_4 e = finding check_4649d597b744_4.role true ↔ e.sameCase = true ∧
    e.identity check_4649d597b744_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4649d597b744_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4649d597b744_4.office check_4649d597b744_4.remit = .yes :=
  seen_iff check_4649d597b744_4 e
example : tests check_4649d597b744_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015
原文节选
第三十二条（节选）　库尔勒香梨产区县（市）人民政府可以根据当地实际开展香梨节等文化旅游活动。
机构身份与可选事项记录
-/
def check_4649d597b744_32 : Rule :=
  ⟨"库尔勒香梨产区县（市）人民政府", "根据当地实际开展香梨节等文化旅游活动", .permission⟩
theorem rule_4649d597b744_32 (e : Evidence) :
    review check_4649d597b744_32 e = finding check_4649d597b744_32.role true ↔ e.sameCase = true ∧
    e.identity check_4649d597b744_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4649d597b744_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4649d597b744_32.office check_4649d597b744_32.remit = .yes :=
  seen_iff check_4649d597b744_32 e
example : tests check_4649d597b744_32 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《巴音郭楞蒙古自治州文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当配合有关部门做好辖区内文化旅游资源保护和利用、基础设施维护、安全监管、秩序维护、纠纷处理、数据统计、文明旅游宣传等相关工作。
机构身份与应办事项记录
-/
def check_8d5572ddccb9_4 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "配合有关部门做好辖区内文化旅游资源保护和利用、基础设施维护、安全监管、秩序维护、纠纷处理、数据统计、文明旅游宣传等相关工作", .duty⟩
theorem rule_8d5572ddccb9_4 (e : Evidence) :
    review check_8d5572ddccb9_4 e = finding check_8d5572ddccb9_4.role true ↔ e.sameCase = true ∧
    e.identity check_8d5572ddccb9_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8d5572ddccb9_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8d5572ddccb9_4.office check_8d5572ddccb9_4.remit = .yes :=
  seen_iff check_8d5572ddccb9_4 e
example : tests check_8d5572ddccb9_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第八条（节选）　燃气行业协会应当加强行业自律管理，促进燃气经营者提高服务质量和技术水平。
机构身份与应办事项记录
-/
def check_c0fb7ef6d5ce_8 : Rule :=
  ⟨"燃气行业协会", "加强行业自律管理，促进燃气经营者提高服务质量和技术水平", .duty⟩
theorem rule_c0fb7ef6d5ce_8 (e : Evidence) :
    review check_c0fb7ef6d5ce_8 e = finding check_c0fb7ef6d5ce_8.role true ↔ e.sameCase = true ∧
    e.identity check_c0fb7ef6d5ce_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c0fb7ef6d5ce_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c0fb7ef6d5ce_8.office check_c0fb7ef6d5ce_8.remit = .yes :=
  seen_iff check_c0fb7ef6d5ce_8 e
example : tests check_c0fb7ef6d5ce_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第二十一条（节选）　燃气燃烧器具生产单位、销售单位应当设立或者委托设立售后服务站点，配备经考核合格的燃气燃烧器具安装、维修人员，负责售后的安装、维修服务。
机构身份与应办事项记录
-/
def check_c0fb7ef6d5ce_21 : Rule :=
  ⟨"燃气燃烧器具生产单位、销售单位", "设立或者委托设立售后服务站点，配备经考核合格的燃气燃烧器具安装、维修人员，负责售后的安装、维修服务", .duty⟩
theorem rule_c0fb7ef6d5ce_21 (e : Evidence) :
    review check_c0fb7ef6d5ce_21 e = finding check_c0fb7ef6d5ce_21.role true ↔ e.sameCase = true ∧
    e.identity check_c0fb7ef6d5ce_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c0fb7ef6d5ce_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c0fb7ef6d5ce_21.office check_c0fb7ef6d5ce_21.remit = .yes :=
  seen_iff check_c0fb7ef6d5ce_21 e
example : tests check_c0fb7ef6d5ce_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第二十三条（节选）　燃气管理部门应当会同相关部门制定供用气合同示范文本，并向社会公布。
机构身份与应办事项记录
-/
def check_c0fb7ef6d5ce_23 : Rule :=
  ⟨"燃气管理部门", "会同相关部门制定供用气合同示范文本，并向社会公布", .duty⟩
theorem rule_c0fb7ef6d5ce_23 (e : Evidence) :
    review check_c0fb7ef6d5ce_23 e = finding check_c0fb7ef6d5ce_23.role true ↔ e.sameCase = true ∧
    e.identity check_c0fb7ef6d5ce_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c0fb7ef6d5ce_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c0fb7ef6d5ce_23.office check_c0fb7ef6d5ce_23.remit = .yes :=
  seen_iff check_c0fb7ef6d5ce_23 e
example : tests check_c0fb7ef6d5ce_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第三十四条（节选）　县（市）燃气管理部门应当会同有关部门按照国家和自治区有关规定划定燃气设施保护范围，并向社会公布。
机构身份与应办事项记录
-/
def check_c0fb7ef6d5ce_34 : Rule :=
  ⟨"县（市）燃气管理部门", "会同有关部门按照国家和自治区有关规定划定燃气设施保护范围，并向社会公布", .duty⟩
theorem rule_c0fb7ef6d5ce_34 (e : Evidence) :
    review check_c0fb7ef6d5ce_34 e = finding check_c0fb7ef6d5ce_34.role true ↔ e.sameCase = true ∧
    e.identity check_c0fb7ef6d5ce_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c0fb7ef6d5ce_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c0fb7ef6d5ce_34.office check_c0fb7ef6d5ce_34.remit = .yes :=
  seen_iff check_c0fb7ef6d5ce_34 e
example : tests check_c0fb7ef6d5ce_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《巴音郭楞蒙古自治州燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
原文节选
第三十五条（节选）　燃气经营者应当派专业人员进行现场指导。
机构身份与应办事项记录
-/
def check_c0fb7ef6d5ce_35 : Rule :=
  ⟨"燃气经营者", "派专业人员进行现场指导", .duty⟩
theorem rule_c0fb7ef6d5ce_35 (e : Evidence) :
    review check_c0fb7ef6d5ce_35 e = finding check_c0fb7ef6d5ce_35.role true ↔ e.sameCase = true ∧
    e.identity check_c0fb7ef6d5ce_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c0fb7ef6d5ce_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c0fb7ef6d5ce_35.office check_c0fb7ef6d5ce_35.remit = .yes :=
  seen_iff check_c0fb7ef6d5ce_35 e
example : tests check_c0fb7ef6d5ce_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第三条（节选）　县级以上人民政府应当将物业管理纳入本地现代服务业发展规划、城乡建设和社会治理体系，建立物业管理综合协调机制，促进物业服务发展，加强民族团结、平安和谐社区建设。
机构身份与应办事项记录
-/
def check_7544b42e8e33_3 : Rule :=
  ⟨"县级以上人民政府", "将物业管理纳入本地现代服务业发展规划、城乡建设和社会治理体系，建立物业管理综合协调机制，促进物业服务发展，加强民族团结、平安和谐社区建设", .duty⟩
theorem rule_7544b42e8e33_3 (e : Evidence) :
    review check_7544b42e8e33_3 e = finding check_7544b42e8e33_3.role true ↔ e.sameCase = true ∧
    e.identity check_7544b42e8e33_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7544b42e8e33_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7544b42e8e33_3.office check_7544b42e8e33_3.remit = .yes :=
  seen_iff check_7544b42e8e33_3 e
example : tests check_7544b42e8e33_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第五条（节选）　有条件的村民委员会可以选聘物业服务企业提供物业服务。
机构身份与可选事项记录
-/
def check_7544b42e8e33_5 : Rule :=
  ⟨"有条件的村民委员会", "选聘物业服务企业提供物业服务", .permission⟩
theorem rule_7544b42e8e33_5 (e : Evidence) :
    review check_7544b42e8e33_5 e = finding check_7544b42e8e33_5.role true ↔ e.sameCase = true ∧
    e.identity check_7544b42e8e33_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7544b42e8e33_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7544b42e8e33_5.office check_7544b42e8e33_5.remit = .yes :=
  seen_iff check_7544b42e8e33_5 e
example : tests check_7544b42e8e33_5 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第七条（节选）　县市人民政府房地产行政主管部门应当加强物业服务行业信用体系建设，建立守信联合激励和失信联合惩戒机制。
机构身份与应办事项记录
-/
def check_7544b42e8e33_7 : Rule :=
  ⟨"县市人民政府房地产行政主管部门", "加强物业服务行业信用体系建设，建立守信联合激励和失信联合惩戒机制", .duty⟩
theorem rule_7544b42e8e33_7 (e : Evidence) :
    review check_7544b42e8e33_7 e = finding check_7544b42e8e33_7.role true ↔ e.sameCase = true ∧
    e.identity check_7544b42e8e33_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7544b42e8e33_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7544b42e8e33_7.office check_7544b42e8e33_7.remit = .yes :=
  seen_iff check_7544b42e8e33_7 e
example : tests check_7544b42e8e33_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第八条（节选）　物业服务行业组织应当加强行业自律管理，建立和完善诚信物业、智慧物业信息平台。
机构身份与应办事项记录
-/
def check_7544b42e8e33_8 : Rule :=
  ⟨"物业服务行业组织", "加强行业自律管理，建立和完善诚信物业、智慧物业信息平台", .duty⟩
theorem rule_7544b42e8e33_8 (e : Evidence) :
    review check_7544b42e8e33_8 e = finding check_7544b42e8e33_8.role true ↔ e.sameCase = true ∧
    e.identity check_7544b42e8e33_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7544b42e8e33_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7544b42e8e33_8.office check_7544b42e8e33_8.remit = .yes :=
  seen_iff check_7544b42e8e33_8 e
example : tests check_7544b42e8e33_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第二十八条（节选）　建设单位应当依照法律法规的规定对保修期内的建设工程质量承担保修义务，按照国家有关规定缴纳建设工程质量保证金。
机构身份与应办事项记录
-/
def check_7544b42e8e33_28 : Rule :=
  ⟨"建设单位", "依照法律法规的规定对保修期内的建设工程质量承担保修义务，按照国家有关规定缴纳建设工程质量保证金", .duty⟩
theorem rule_7544b42e8e33_28 (e : Evidence) :
    review check_7544b42e8e33_28 e = finding check_7544b42e8e33_28.role true ↔ e.sameCase = true ∧
    e.identity check_7544b42e8e33_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7544b42e8e33_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7544b42e8e33_28.office check_7544b42e8e33_28.remit = .yes :=
  seen_iff check_7544b42e8e33_28 e
example : tests check_7544b42e8e33_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第六条（节选）　红枣产业行业协会应当加强行业自律，发挥协调、监督作用，依法依规为红枣生产经营者提供服务。
机构身份与应办事项记录
-/
def check_81d2a4ff27d0_6 : Rule :=
  ⟨"红枣产业行业协会", "加强行业自律，发挥协调、监督作用，依法依规为红枣生产经营者提供服务", .duty⟩
theorem rule_81d2a4ff27d0_6 (e : Evidence) :
    review check_81d2a4ff27d0_6 e = finding check_81d2a4ff27d0_6.role true ↔ e.sameCase = true ∧
    e.identity check_81d2a4ff27d0_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81d2a4ff27d0_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81d2a4ff27d0_6.office check_81d2a4ff27d0_6.remit = .yes :=
  seen_iff check_81d2a4ff27d0_6 e
example : tests check_81d2a4ff27d0_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第十六条（节选）　优势红枣产区县级人民政府应当执行红枣标准化种植、加工等技术规程，实行标准化生产。
机构身份与应办事项记录
-/
def check_81d2a4ff27d0_16 : Rule :=
  ⟨"优势红枣产区县级人民政府", "执行红枣标准化种植、加工等技术规程，实行标准化生产", .duty⟩
theorem rule_81d2a4ff27d0_16 (e : Evidence) :
    review check_81d2a4ff27d0_16 e = finding check_81d2a4ff27d0_16.role true ↔ e.sameCase = true ∧
    e.identity check_81d2a4ff27d0_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81d2a4ff27d0_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81d2a4ff27d0_16.office check_81d2a4ff27d0_16.remit = .yes :=
  seen_iff check_81d2a4ff27d0_16 e
example : tests check_81d2a4ff27d0_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第三十条（节选）　红枣产业主管部门应当建立健全红枣及其产品综合信息发布平台，定期向社会发布相关信息，提供资讯服务。
机构身份与应办事项记录
-/
def check_81d2a4ff27d0_30 : Rule :=
  ⟨"红枣产业主管部门", "建立健全红枣及其产品综合信息发布平台，定期向社会发布相关信息，提供资讯服务", .duty⟩
theorem rule_81d2a4ff27d0_30 (e : Evidence) :
    review check_81d2a4ff27d0_30 e = finding check_81d2a4ff27d0_30.role true ↔ e.sameCase = true ∧
    e.identity check_81d2a4ff27d0_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81d2a4ff27d0_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81d2a4ff27d0_30.office check_81d2a4ff27d0_30.remit = .yes :=
  seen_iff check_81d2a4ff27d0_30 e
example : tests check_81d2a4ff27d0_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《巴音郭楞蒙古自治州红枣产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4
原文节选
第三十四条（节选）　县级以上人民政府应当加强“若羌红枣”、“且末红枣”等获得地理标志证明商标、地理标志保护产品和红枣区域公用品牌的保护。
机构身份与应办事项记录
-/
def check_81d2a4ff27d0_34 : Rule :=
  ⟨"县级以上人民政府", "加强“若羌红枣”、“且末红枣”等获得地理标志证明商标、地理标志保护产品和红枣区域公用品牌的保护", .duty⟩
theorem rule_81d2a4ff27d0_34 (e : Evidence) :
    review check_81d2a4ff27d0_34 e = finding check_81d2a4ff27d0_34.role true ↔ e.sameCase = true ∧
    e.identity check_81d2a4ff27d0_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81d2a4ff27d0_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81d2a4ff27d0_34.office check_81d2a4ff27d0_34.remit = .yes :=
  seen_iff check_81d2a4ff27d0_34 e
example : tests check_81d2a4ff27d0_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第六条（节选）　居（村）民委员会、业主委员会、物业服务企业应当协助有关部门开展养犬管理工作，对居（村）民进行宣传教育，调解养犬纠纷，引导和督促养犬人履行法定义务，劝阻违法养犬行为，劝阻无效的及时向有关部门报告。
机构身份与应办事项记录
-/
def check_abde26052107_6 : Rule :=
  ⟨"居（村）民委员会、业主委员会、物业服务企业", "协助有关部门开展养犬管理工作，对居（村）民进行宣传教育，调解养犬纠纷，引导和督促养犬人履行法定义务，劝阻违法养犬行为，劝阻无效的及时向有关部门报告", .duty⟩
theorem rule_abde26052107_6 (e : Evidence) :
    review check_abde26052107_6 e = finding check_abde26052107_6.role true ↔ e.sameCase = true ∧
    e.identity check_abde26052107_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_abde26052107_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_abde26052107_6.office check_abde26052107_6.remit = .yes :=
  seen_iff check_abde26052107_6 e
example : tests check_abde26052107_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第五条（节选）　流域内各级审计机关应当对各县、乡镇人民政府和各有关部门履行自然资源管理开发利用和生态环境保护责任进行审计监督。
机构身份与应办事项记录
-/
def check_573fad5025a7_5 : Rule :=
  ⟨"流域内各级审计机关", "对各县、乡镇人民政府和各有关部门履行自然资源管理开发利用和生态环境保护责任进行审计监督", .duty⟩
theorem rule_573fad5025a7_5 (e : Evidence) :
    review check_573fad5025a7_5 e = finding check_573fad5025a7_5.role true ↔ e.sameCase = true ∧
    e.identity check_573fad5025a7_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_573fad5025a7_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_573fad5025a7_5.office check_573fad5025a7_5.remit = .yes :=
  seen_iff check_573fad5025a7_5 e
example : tests check_573fad5025a7_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第十三条（节选）　县级以上水行政主管部门和流域管理机构应当按照水污染防治规划要求，核定本行政区域水域的纳污能力，向生态环境保护行政主管部门提出该水域的限制排污总量意见。
机构身份与应办事项记录
-/
def check_573fad5025a7_13 : Rule :=
  ⟨"县级以上水行政主管部门和流域管理机构", "按照水污染防治规划要求，核定本行政区域水域的纳污能力，向生态环境保护行政主管部门提出该水域的限制排污总量意见", .duty⟩
theorem rule_573fad5025a7_13 (e : Evidence) :
    review check_573fad5025a7_13 e = finding check_573fad5025a7_13.role true ↔ e.sameCase = true ∧
    e.identity check_573fad5025a7_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_573fad5025a7_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_573fad5025a7_13.office check_573fad5025a7_13.remit = .yes :=
  seen_iff check_573fad5025a7_13 e
example : tests check_573fad5025a7_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《开都河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61
原文节选
第二十五条（节选）　流域内文化体育广播电视和旅游主管部门应当做好本行政区域内的旅游资源调查、评价工作，合理利用生态资源和旅游资源。
机构身份与应办事项记录
-/
def check_573fad5025a7_25 : Rule :=
  ⟨"流域内文化体育广播电视和旅游主管部门", "做好本行政区域内的旅游资源调查、评价工作，合理利用生态资源和旅游资源", .duty⟩
theorem rule_573fad5025a7_25 (e : Evidence) :
    review check_573fad5025a7_25 e = finding check_573fad5025a7_25.role true ↔ e.sameCase = true ∧
    e.identity check_573fad5025a7_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_573fad5025a7_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_573fad5025a7_25.office check_573fad5025a7_25.remit = .yes :=
  seen_iff check_573fad5025a7_25 e
example : tests check_573fad5025a7_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
