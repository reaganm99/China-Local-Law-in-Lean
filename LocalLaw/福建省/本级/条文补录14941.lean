import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第八条（节选）　省、设区的市人民代表大会常务委员会指导本行政区域内县、乡两级人民代表大会代表的选举工作。
明示公共机构与工作事项核对
-/
def check_27c48bbf3fdd_8 : Rule :=
  ⟨"省、设区的市人民代表大会常务委员会", "指导本行政区域内县、乡两级人民代表大会代表的选举工作", .responsible⟩
theorem rule_27c48bbf3fdd_8 (e : Evidence) :
    review check_27c48bbf3fdd_8 e = finding check_27c48bbf3fdd_8.role true ↔ e.sameCase = true ∧
    e.identity check_27c48bbf3fdd_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_27c48bbf3fdd_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_27c48bbf3fdd_8.office check_27c48bbf3fdd_8.remit = .yes :=
  seen_iff check_27c48bbf3fdd_8 e
example : tests check_27c48bbf3fdd_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第四十九条（节选）　县级人民代表大会常务委员会或者乡镇人民代表大会主席团根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单，发给代表证。
明示公共机构与工作事项核对
-/
def check_27c48bbf3fdd_49 : Rule :=
  ⟨"县级人民代表大会常务委员会或者乡镇人民代表大会主席团", "根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单，发给代表证", .responsible⟩
theorem rule_27c48bbf3fdd_49 (e : Evidence) :
    review check_27c48bbf3fdd_49 e = finding check_27c48bbf3fdd_49.role true ↔ e.sameCase = true ∧
    e.identity check_27c48bbf3fdd_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_27c48bbf3fdd_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_27c48bbf3fdd_49.office check_27c48bbf3fdd_49.remit = .yes :=
  seen_iff check_27c48bbf3fdd_49 e
example : tests check_27c48bbf3fdd_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第九条（节选）　社会治安综合治理部门负责多元化解纠纷工作的具体组织协调、督导检查和考核评估，促进多种纠纷化解途径的有机衔接，提高化解纠纷的效果。
明示公共机构与工作事项核对
-/
def check_9f21feb486e4_9 : Rule :=
  ⟨"社会治安综合治理部门", "负责多元化解纠纷工作的具体组织协调、督导检查和考核评估，促进多种纠纷化解途径的有机衔接，提高化解纠纷的效果", .responsible⟩
theorem rule_9f21feb486e4_9 (e : Evidence) :
    review check_9f21feb486e4_9 e = finding check_9f21feb486e4_9.role true ↔ e.sameCase = true ∧
    e.identity check_9f21feb486e4_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9f21feb486e4_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9f21feb486e4_9.office check_9f21feb486e4_9.remit = .yes :=
  seen_iff check_9f21feb486e4_9 e
example : tests check_9f21feb486e4_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第十六条（节选）　县级以上地方人民政府有关行政部门依据各自职责定期对学校及周边安全状况进行监督检查，建立台账，及时跟踪、指导、监督学校及周边安全隐患整改工作。
明示公共机构与工作事项核对
-/
def check_b5496b09eb24_16 : Rule :=
  ⟨"县级以上地方人民政府有关行政部门", "依据各自职责定期对学校及周边安全状况进行监督检查，建立台账，及时跟踪、指导、监督学校及周边安全隐患整改工作", .responsible⟩
theorem rule_b5496b09eb24_16 (e : Evidence) :
    review check_b5496b09eb24_16 e = finding check_b5496b09eb24_16.role true ↔ e.sameCase = true ∧
    e.identity check_b5496b09eb24_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b5496b09eb24_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b5496b09eb24_16.office check_b5496b09eb24_16.remit = .yes :=
  seen_iff check_b5496b09eb24_16 e
example : tests check_b5496b09eb24_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文节选
第七条（节选）　县级以上地方人民政府人力资源和社会保障部门会同地方总工会以及企业与企业家联合会和工商业联合会等企业方面代表组织，建立健全协调劳动关系三方机制，共同研究解决工会劳动法律监督等方面重大问题，组织开展专题调研督查。
明示公共机构与工作事项核对
-/
def check_65c6174df4a3_7 : Rule :=
  ⟨"县级以上地方人民政府人力资源和社会保障部门", "会同地方总工会以及企业与企业家联合会和工商业联合会等企业方面代表组织，建立健全协调劳动关系三方机制，共同研究解决工会劳动法律监督等方面重大问题，组织开展专题调研督查", .responsible⟩
theorem rule_65c6174df4a3_7 (e : Evidence) :
    review check_65c6174df4a3_7 e = finding check_65c6174df4a3_7.role true ↔ e.sameCase = true ∧
    e.identity check_65c6174df4a3_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_65c6174df4a3_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_65c6174df4a3_7.office check_65c6174df4a3_7.remit = .yes :=
  seen_iff check_65c6174df4a3_7 e
example : tests check_65c6174df4a3_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文节选
第四条（节选）　省无线电管理机构会同省发展改革等有关部门，根据国家无线电管理规划和本省经济社会发展需要，编制全省无线电管理规划和技术设施建设规划，合理布局本行政区域内固定无线电台，按照相关规定落实环境保护要求，支持新技术开发应用，推动相关基础设施共建共享。
明示公共机构与工作事项核对
-/
def check_e46d7b36361b_4 : Rule :=
  ⟨"省无线电管理机构", "会同省发展改革等有关部门，根据国家无线电管理规划和本省经济社会发展需要，编制全省无线电管理规划和技术设施建设规划，合理布局本行政区域内固定无线电台，按照相关规定落实环境保护要求，支持新技术开发应用，推动相关基础设施共建共享", .responsible⟩
theorem rule_e46d7b36361b_4 (e : Evidence) :
    review check_e46d7b36361b_4 e = finding check_e46d7b36361b_4.role true ↔ e.sameCase = true ∧
    e.identity check_e46d7b36361b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e46d7b36361b_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e46d7b36361b_4.office check_e46d7b36361b_4.remit = .yes :=
  seen_iff check_e46d7b36361b_4 e
example : tests check_e46d7b36361b_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第十一条（节选）　县级以上地方人民政府依法颁发的《中华人民共和国林权证》是处理林木林地权属争议的依据。
明示公共机构与工作事项核对
-/
def check_4d05489d519a_11 : Rule :=
  ⟨"县级以上地方人民政府", "依法颁发的《中华人民共和国林权证》是处理林木林地权属争议的依据", .responsible⟩
theorem rule_4d05489d519a_11 (e : Evidence) :
    review check_4d05489d519a_11 e = finding check_4d05489d519a_11.role true ↔ e.sameCase = true ∧
    e.identity check_4d05489d519a_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4d05489d519a_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4d05489d519a_11.office check_4d05489d519a_11.remit = .yes :=
  seen_iff check_4d05489d519a_11 e
example : tests check_4d05489d519a_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文节选
第十一条（节选）　县级以上地方人民政府依法将重要湿地划入生态保护红线，并落实生态保护红线管控要求。
明示公共机构与工作事项核对
-/
def check_34bc449f8e32_11 : Rule :=
  ⟨"县级以上地方人民政府", "依法将重要湿地划入生态保护红线，并落实生态保护红线管控要求", .responsible⟩
theorem rule_34bc449f8e32_11 (e : Evidence) :
    review check_34bc449f8e32_11 e = finding check_34bc449f8e32_11.role true ↔ e.sameCase = true ∧
    e.identity check_34bc449f8e32_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34bc449f8e32_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34bc449f8e32_11.office check_34bc449f8e32_11.remit = .yes :=
  seen_iff check_34bc449f8e32_11 e
example : tests check_34bc449f8e32_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文节选
第十九条（节选）　县级以上地方人民政府及其有关部门根据湿地保护规划和湿地保护需要，将湿地纳入国家公园、自然保护区、自然公园、水利风景区、饮用水水源保护区、水产种质资源保护区等，并在资金、项目安排上给予扶持。
明示公共机构与工作事项核对
-/
def check_34bc449f8e32_19 : Rule :=
  ⟨"县级以上地方人民政府及其有关部门", "根据湿地保护规划和湿地保护需要，将湿地纳入国家公园、自然保护区、自然公园、水利风景区、饮用水水源保护区、水产种质资源保护区等，并在资金、项目安排上给予扶持", .responsible⟩
theorem rule_34bc449f8e32_19 (e : Evidence) :
    review check_34bc449f8e32_19 e = finding check_34bc449f8e32_19.role true ↔ e.sameCase = true ∧
    e.identity check_34bc449f8e32_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34bc449f8e32_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34bc449f8e32_19.office check_34bc449f8e32_19.remit = .yes :=
  seen_iff check_34bc449f8e32_19 e
example : tests check_34bc449f8e32_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2158b4230ab1
原文节选
第二十五条（节选）　县级以上地方人民政府及其监察机关对下级人民政府、本级人民政府统计机构和有关部门执行本条例的情况实施监督。
明示公共机构与工作事项核对
-/
def check_94ec5413429e_25 : Rule :=
  ⟨"县级以上地方人民政府及其监察机关", "对下级人民政府、本级人民政府统计机构和有关部门执行本条例的情况实施监督", .responsible⟩
theorem rule_94ec5413429e_25 (e : Evidence) :
    review check_94ec5413429e_25 e = finding check_94ec5413429e_25.role true ↔ e.sameCase = true ∧
    e.identity check_94ec5413429e_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_94ec5413429e_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_94ec5413429e_25.office check_94ec5413429e_25.remit = .yes :=
  seen_iff check_94ec5413429e_25 e
example : tests check_94ec5413429e_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第二十条（节选）　县级以上地方人民政府建立健全职工基本医疗保险和城乡居民基本医疗保险等制度，依法保障老年人的基本医疗需求。
明示公共机构与工作事项核对
-/
def check_852b3b54a213_20 : Rule :=
  ⟨"县级以上地方人民政府", "建立健全职工基本医疗保险和城乡居民基本医疗保险等制度，依法保障老年人的基本医疗需求", .responsible⟩
theorem rule_852b3b54a213_20 (e : Evidence) :
    review check_852b3b54a213_20 e = finding check_852b3b54a213_20.role true ↔ e.sameCase = true ∧
    e.identity check_852b3b54a213_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_852b3b54a213_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_852b3b54a213_20.office check_852b3b54a213_20.remit = .yes :=
  seen_iff check_852b3b54a213_20 e
example : tests check_852b3b54a213_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第五十五条（节选）　地方各级人民政府统筹规划适宜老年人的居住、出行等设施建设，构建老年宜居环境标准体系，推进老年宜居环境建设。
明示公共机构与工作事项核对
-/
def check_852b3b54a213_55 : Rule :=
  ⟨"地方各级人民政府", "统筹规划适宜老年人的居住、出行等设施建设，构建老年宜居环境标准体系，推进老年宜居环境建设", .responsible⟩
theorem rule_852b3b54a213_55 (e : Evidence) :
    review check_852b3b54a213_55 e = finding check_852b3b54a213_55.role true ↔ e.sameCase = true ∧
    e.identity check_852b3b54a213_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_852b3b54a213_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_852b3b54a213_55.office check_852b3b54a213_55.remit = .yes :=
  seen_iff check_852b3b54a213_55 e
example : tests check_852b3b54a213_55 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第六条（节选）　县级以上地方人民政府有关部门在各自的职责范围内负责节能监督管理工作，并接受同级节能主管部门的指导。
明示公共机构与工作事项核对
-/
def check_d3d7983851b4_6 : Rule :=
  ⟨"县级以上地方人民政府有关部门", "在各自的职责范围内负责节能监督管理工作，并接受同级节能主管部门的指导", .responsible⟩
theorem rule_d3d7983851b4_6 (e : Evidence) :
    review check_d3d7983851b4_6 e = finding check_d3d7983851b4_6.role true ↔ e.sameCase = true ∧
    e.identity check_d3d7983851b4_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d3d7983851b4_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d3d7983851b4_6.office check_d3d7983851b4_6.remit = .yes :=
  seen_iff check_d3d7983851b4_6 e
example : tests check_d3d7983851b4_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
