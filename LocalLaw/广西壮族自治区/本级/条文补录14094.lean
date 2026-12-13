import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第五十八条（节选）　河池市人民政府、巴马盘阳河流域县级人民政府及其有关主管部门应当加强对巴马盘阳河流域生态环境保护范围内天然饮用泉水资源的保护。
机构身份与应办事项记录
-/
def check_43f787d9297f_58 : Rule :=
  ⟨"河池市人民政府、巴马盘阳河流域县级人民政府及其有关主管部门", "加强对巴马盘阳河流域生态环境保护范围内天然饮用泉水资源的保护", .duty⟩
theorem rule_43f787d9297f_58 (e : Evidence) :
    review check_43f787d9297f_58 e = finding check_43f787d9297f_58.role true ↔ e.sameCase = true ∧
    e.identity check_43f787d9297f_58.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_43f787d9297f_58.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_43f787d9297f_58.office check_43f787d9297f_58.remit = .yes :=
  seen_iff check_43f787d9297f_58 e
example : tests check_43f787d9297f_58 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区巴马盘阳河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7cb5516c3
原文节选
第五十九条（节选）　巴马盘阳河流域县级以上人民政府及其有关主管部门应当以生态环境承载力为前提，合理开发长寿养生旅游、乡村旅游等旅游项目。
机构身份与应办事项记录
-/
def check_43f787d9297f_59 : Rule :=
  ⟨"巴马盘阳河流域县级以上人民政府及其有关主管部门", "以生态环境承载力为前提，合理开发长寿养生旅游、乡村旅游等旅游项目", .duty⟩
theorem rule_43f787d9297f_59 (e : Evidence) :
    review check_43f787d9297f_59 e = finding check_43f787d9297f_59.role true ↔ e.sameCase = true ∧
    e.identity check_43f787d9297f_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_43f787d9297f_59.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_43f787d9297f_59.office check_43f787d9297f_59.remit = .yes :=
  seen_iff check_43f787d9297f_59 e
example : tests check_43f787d9297f_59 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第四条（节选）　县级以上人民政府应当保障广播电视事业发展的财政投入，促进广播电视事业持续发展，并对农村、少数民族、边境地区和边远贫困地区广播电视事业予以重点扶持。
机构身份与应办事项记录
-/
def check_8980488282e3_4 : Rule :=
  ⟨"县级以上人民政府", "保障广播电视事业发展的财政投入，促进广播电视事业持续发展，并对农村、少数民族、边境地区和边远贫困地区广播电视事业予以重点扶持", .duty⟩
theorem rule_8980488282e3_4 (e : Evidence) :
    review check_8980488282e3_4 e = finding check_8980488282e3_4.role true ↔ e.sameCase = true ∧
    e.identity check_8980488282e3_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8980488282e3_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8980488282e3_4.office check_8980488282e3_4.remit = .yes :=
  seen_iff check_8980488282e3_4 e
example : tests check_8980488282e3_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第六条（节选）　县级以上人民政府广播电视行政主管部门应当建立健全监督举报制度，通过互联网、电话、来信来访等多种形式，接受并处理社会公众的投诉。
机构身份与应办事项记录
-/
def check_8980488282e3_6 : Rule :=
  ⟨"县级以上人民政府广播电视行政主管部门", "建立健全监督举报制度，通过互联网、电话、来信来访等多种形式，接受并处理社会公众的投诉", .duty⟩
theorem rule_8980488282e3_6 (e : Evidence) :
    review check_8980488282e3_6 e = finding check_8980488282e3_6.role true ↔ e.sameCase = true ∧
    e.identity check_8980488282e3_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8980488282e3_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8980488282e3_6.office check_8980488282e3_6.remit = .yes :=
  seen_iff check_8980488282e3_6 e
example : tests check_8980488282e3_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第七条（节选）　县级以上人民政府广播电视行政主管部门应当坚持合理和节约原则，充分利用现有的公用通信等各种网络资源，加强广播电视传输覆盖网的建设和管理，保障广播电视的安全传输和播出。
机构身份与应办事项记录
-/
def check_8980488282e3_7 : Rule :=
  ⟨"县级以上人民政府广播电视行政主管部门", "坚持合理和节约原则，充分利用现有的公用通信等各种网络资源，加强广播电视传输覆盖网的建设和管理，保障广播电视的安全传输和播出", .duty⟩
theorem rule_8980488282e3_7 (e : Evidence) :
    review check_8980488282e3_7 e = finding check_8980488282e3_7.role true ↔ e.sameCase = true ∧
    e.identity check_8980488282e3_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8980488282e3_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8980488282e3_7.office check_8980488282e3_7.remit = .yes :=
  seen_iff check_8980488282e3_7 e
example : tests check_8980488282e3_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第十三条（节选）　互联网视听节目服务单位应当按照网上传播视听节目许可证载明或者备案的事项开展互联网视听节目服务。
机构身份与应办事项记录
-/
def check_8980488282e3_13 : Rule :=
  ⟨"互联网视听节目服务单位", "按照网上传播视听节目许可证载明或者备案的事项开展互联网视听节目服务", .duty⟩
theorem rule_8980488282e3_13 (e : Evidence) :
    review check_8980488282e3_13 e = finding check_8980488282e3_13.role true ↔ e.sameCase = true ∧
    e.identity check_8980488282e3_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8980488282e3_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8980488282e3_13.office check_8980488282e3_13.remit = .yes :=
  seen_iff check_8980488282e3_13 e
example : tests check_8980488282e3_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb523e50b224a
原文节选
第四条（节选）　工业、交通、水利等有关行政主管部门应当按照本条例的规定，协助建设行政主管部门做好专业工程的建筑市场管理工作。
机构身份与应办事项记录
-/
def check_6dcfe50c32d3_4 : Rule :=
  ⟨"工业、交通、水利等有关行政主管部门", "按照本条例的规定，协助建设行政主管部门做好专业工程的建筑市场管理工作", .duty⟩
theorem rule_6dcfe50c32d3_4 (e : Evidence) :
    review check_6dcfe50c32d3_4 e = finding check_6dcfe50c32d3_4.role true ↔ e.sameCase = true ∧
    e.identity check_6dcfe50c32d3_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6dcfe50c32d3_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6dcfe50c32d3_4.office check_6dcfe50c32d3_4.remit = .yes :=
  seen_iff check_6dcfe50c32d3_4 e
example : tests check_6dcfe50c32d3_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第十三条（节选）　建设单位应当实行工程勘察设计项目招标投标。
机构身份与应办事项记录
-/
def check_992dd5d68951_13 : Rule :=
  ⟨"建设单位", "实行工程勘察设计项目招标投标", .duty⟩
theorem rule_992dd5d68951_13 (e : Evidence) :
    review check_992dd5d68951_13 e = finding check_992dd5d68951_13.role true ↔ e.sameCase = true ∧
    e.identity check_992dd5d68951_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_992dd5d68951_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_992dd5d68951_13.office check_992dd5d68951_13.remit = .yes :=
  seen_iff check_992dd5d68951_13 e
example : tests check_992dd5d68951_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第十五条（节选）　工程勘察设计单位必须在其持有的资格证书规定的资格等级或者业务范围内承包工程勘察设计业务。
机构身份与应办事项记录
-/
def check_992dd5d68951_15 : Rule :=
  ⟨"工程勘察设计单位", "在其持有的资格证书规定的资格等级或者业务范围内承包工程勘察设计业务", .duty⟩
theorem rule_992dd5d68951_15 (e : Evidence) :
    review check_992dd5d68951_15 e = finding check_992dd5d68951_15.role true ↔ e.sameCase = true ∧
    e.identity check_992dd5d68951_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_992dd5d68951_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_992dd5d68951_15.office check_992dd5d68951_15.remit = .yes :=
  seen_iff check_992dd5d68951_15 e
example : tests check_992dd5d68951_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第十七条（节选）　工程勘察设计单位不得以任何形式将其承包的工程勘察设计业务转包给其他工程勘察设计单位。
机构身份与禁止事项记录
-/
def check_992dd5d68951_17 : Rule :=
  ⟨"工程勘察设计单位", "以任何形式将其承包的工程勘察设计业务转包给其他工程勘察设计单位", .prohibition⟩
theorem rule_992dd5d68951_17 (e : Evidence) :
    review check_992dd5d68951_17 e = finding check_992dd5d68951_17.role true ↔ e.sameCase = true ∧
    e.identity check_992dd5d68951_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_992dd5d68951_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_992dd5d68951_17.office check_992dd5d68951_17.remit = .yes :=
  seen_iff check_992dd5d68951_17 e
example : tests check_992dd5d68951_17 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第十九条（节选）　工程勘察设计单位不得利用向建设单位及其工作人员行贿或者给予回扣、手续费等其他好处承揽工程勘察设计业务。
机构身份与禁止事项记录
-/
def check_992dd5d68951_19 : Rule :=
  ⟨"工程勘察设计单位", "利用向建设单位及其工作人员行贿或者给予回扣、手续费等其他好处承揽工程勘察设计业务", .prohibition⟩
theorem rule_992dd5d68951_19 (e : Evidence) :
    review check_992dd5d68951_19 e = finding check_992dd5d68951_19.role true ↔ e.sameCase = true ∧
    e.identity check_992dd5d68951_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_992dd5d68951_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_992dd5d68951_19.office check_992dd5d68951_19.remit = .yes :=
  seen_iff check_992dd5d68951_19 e
example : tests check_992dd5d68951_19 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第二十条（节选）　工程勘察设计单位必须对其勘察设计的质量负责，承担相应的质量责任。
机构身份与应办事项记录
-/
def check_992dd5d68951_20 : Rule :=
  ⟨"工程勘察设计单位", "对其勘察设计的质量负责，承担相应的质量责任", .duty⟩
theorem rule_992dd5d68951_20 (e : Evidence) :
    review check_992dd5d68951_20 e = finding check_992dd5d68951_20.role true ↔ e.sameCase = true ∧
    e.identity check_992dd5d68951_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_992dd5d68951_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_992dd5d68951_20.office check_992dd5d68951_20.remit = .yes :=
  seen_iff check_992dd5d68951_20 e
example : tests check_992dd5d68951_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第二十六条（节选）　工程勘察设计单位应当配合工程施工，说明工程勘察设计意图，解释工程勘察设计文件，解决施工中因工程勘察设计而引起的技术问题，参加投产试运行、工程竣工验收。
机构身份与应办事项记录
-/
def check_992dd5d68951_26 : Rule :=
  ⟨"工程勘察设计单位", "配合工程施工，说明工程勘察设计意图，解释工程勘察设计文件，解决施工中因工程勘察设计而引起的技术问题，参加投产试运行、工程竣工验收", .duty⟩
theorem rule_992dd5d68951_26 (e : Evidence) :
    review check_992dd5d68951_26 e = finding check_992dd5d68951_26.role true ↔ e.sameCase = true ∧
    e.identity check_992dd5d68951_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_992dd5d68951_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_992dd5d68951_26.office check_992dd5d68951_26.remit = .yes :=
  seen_iff check_992dd5d68951_26 e
example : tests check_992dd5d68951_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb50f14b020cd
原文节选
第二十八条（节选）　建设行政主管部门应当会同有关部门加强对工程勘察设计质量的监督检查，并向社会公布检查结果。
机构身份与应办事项记录
-/
def check_992dd5d68951_28 : Rule :=
  ⟨"建设行政主管部门", "会同有关部门加强对工程勘察设计质量的监督检查，并向社会公布检查结果", .duty⟩
theorem rule_992dd5d68951_28 (e : Evidence) :
    review check_992dd5d68951_28 e = finding check_992dd5d68951_28.role true ↔ e.sameCase = true ∧
    e.identity check_992dd5d68951_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_992dd5d68951_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_992dd5d68951_28.office check_992dd5d68951_28.remit = .yes :=
  seen_iff check_992dd5d68951_28 e
example : tests check_992dd5d68951_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第六条（节选）　建设行政主管部门或者有关主管部门可以委托建设工程质量监督机构，实施建设工程质量监督管理。
机构身份与可选事项记录
-/
def check_e8d6f1c2289c_6 : Rule :=
  ⟨"建设行政主管部门或者有关主管部门", "委托建设工程质量监督机构，实施建设工程质量监督管理", .permission⟩
theorem rule_e8d6f1c2289c_6 (e : Evidence) :
    review check_e8d6f1c2289c_6 e = finding check_e8d6f1c2289c_6.role true ↔ e.sameCase = true ∧
    e.identity check_e8d6f1c2289c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e8d6f1c2289c_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e8d6f1c2289c_6.office check_e8d6f1c2289c_6.remit = .yes :=
  seen_iff check_e8d6f1c2289c_6 e
example : tests check_e8d6f1c2289c_6 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第八条（节选）　建设工程质量监督机构应当按国务院《建设工程质量管理条例》规定考核合格后，方可承担工程质量监督任务。
机构身份与应办事项记录
-/
def check_e8d6f1c2289c_8 : Rule :=
  ⟨"建设工程质量监督机构", "按国务院《建设工程质量管理条例》规定考核合格后，方可承担工程质量监督任务", .duty⟩
theorem rule_e8d6f1c2289c_8 (e : Evidence) :
    review check_e8d6f1c2289c_8 e = finding check_e8d6f1c2289c_8.role true ↔ e.sameCase = true ∧
    e.identity check_e8d6f1c2289c_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e8d6f1c2289c_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e8d6f1c2289c_8.office check_e8d6f1c2289c_8.remit = .yes :=
  seen_iff check_e8d6f1c2289c_8 e
example : tests check_e8d6f1c2289c_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第十五条（节选）　工程监理单位应当与业主签定监理合同，并依合同对工程实施监理。
机构身份与应办事项记录
-/
def check_e8d6f1c2289c_15 : Rule :=
  ⟨"工程监理单位", "与业主签定监理合同，并依合同对工程实施监理", .duty⟩
theorem rule_e8d6f1c2289c_15 (e : Evidence) :
    review check_e8d6f1c2289c_15 e = finding check_e8d6f1c2289c_15.role true ↔ e.sameCase = true ∧
    e.identity check_e8d6f1c2289c_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e8d6f1c2289c_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e8d6f1c2289c_15.office check_e8d6f1c2289c_15.remit = .yes :=
  seen_iff check_e8d6f1c2289c_15 e
example : tests check_e8d6f1c2289c_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第十八条（节选）　勘察、设计单位应当参与图纸会审，做好技术交底，并参加地基基础、主体结构和工程竣工验收。
机构身份与应办事项记录
-/
def check_e8d6f1c2289c_18 : Rule :=
  ⟨"勘察、设计单位", "参与图纸会审，做好技术交底，并参加地基基础、主体结构和工程竣工验收", .duty⟩
theorem rule_e8d6f1c2289c_18 (e : Evidence) :
    review check_e8d6f1c2289c_18 e = finding check_e8d6f1c2289c_18.role true ↔ e.sameCase = true ∧
    e.identity check_e8d6f1c2289c_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e8d6f1c2289c_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e8d6f1c2289c_18.office check_e8d6f1c2289c_18.remit = .yes :=
  seen_iff check_e8d6f1c2289c_18 e
example : tests check_e8d6f1c2289c_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第十九条（节选）　勘察设计单位不得再向业主收取勘察、设计费。
机构身份与禁止事项记录
-/
def check_e8d6f1c2289c_19 : Rule :=
  ⟨"勘察设计单位", "再向业主收取勘察、设计费", .prohibition⟩
theorem rule_e8d6f1c2289c_19 (e : Evidence) :
    review check_e8d6f1c2289c_19 e = finding check_e8d6f1c2289c_19.role true ↔ e.sameCase = true ∧
    e.identity check_e8d6f1c2289c_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e8d6f1c2289c_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e8d6f1c2289c_19.office check_e8d6f1c2289c_19.remit = .yes :=
  seen_iff check_e8d6f1c2289c_19 e
example : tests check_e8d6f1c2289c_19 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第二十条（节选）　施工单位应当建立健全质量保证体系，加强施工质量管理，严格按有关工程技术标准施工，并建立内部质量责任制，其法定代表人对施工质量全面负责。
机构身份与应办事项记录
-/
def check_e8d6f1c2289c_20 : Rule :=
  ⟨"施工单位", "建立健全质量保证体系，加强施工质量管理，严格按有关工程技术标准施工，并建立内部质量责任制，其法定代表人对施工质量全面负责", .duty⟩
theorem rule_e8d6f1c2289c_20 (e : Evidence) :
    review check_e8d6f1c2289c_20 e = finding check_e8d6f1c2289c_20.role true ↔ e.sameCase = true ∧
    e.identity check_e8d6f1c2289c_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e8d6f1c2289c_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e8d6f1c2289c_20.office check_e8d6f1c2289c_20.remit = .yes :=
  seen_iff check_e8d6f1c2289c_20 e
example : tests check_e8d6f1c2289c_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第二十一条（节选）　施工单位应当配备专职质量检查员，设立测试机构或者配备测试员。
机构身份与应办事项记录
-/
def check_e8d6f1c2289c_21 : Rule :=
  ⟨"施工单位", "配备专职质量检查员，设立测试机构或者配备测试员", .duty⟩
theorem rule_e8d6f1c2289c_21 (e : Evidence) :
    review check_e8d6f1c2289c_21 e = finding check_e8d6f1c2289c_21.role true ↔ e.sameCase = true ∧
    e.identity check_e8d6f1c2289c_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e8d6f1c2289c_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e8d6f1c2289c_21.office check_e8d6f1c2289c_21.remit = .yes :=
  seen_iff check_e8d6f1c2289c_21 e
example : tests check_e8d6f1c2289c_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第二十三条（节选）　施工单位应当在隐蔽工程隐蔽前48小时，通知业主或者监理单位，并通知建设行政主管部门、有关主管部门或者受委托的建设工程质量监督机构。
机构身份与应办事项记录
-/
def check_e8d6f1c2289c_23 : Rule :=
  ⟨"施工单位", "在隐蔽工程隐蔽前48小时，通知业主或者监理单位，并通知建设行政主管部门、有关主管部门或者受委托的建设工程质量监督机构", .duty⟩
theorem rule_e8d6f1c2289c_23 (e : Evidence) :
    review check_e8d6f1c2289c_23 e = finding check_e8d6f1c2289c_23.role true ↔ e.sameCase = true ∧
    e.identity check_e8d6f1c2289c_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e8d6f1c2289c_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e8d6f1c2289c_23.office check_e8d6f1c2289c_23.remit = .yes :=
  seen_iff check_e8d6f1c2289c_23 e
example : tests check_e8d6f1c2289c_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第二十四条（节选）　施工单位应当建立技术资料档案信息库，并配备专职档案员负责收集、保存永久性竣工资料和竣工图。
机构身份与应办事项记录
-/
def check_e8d6f1c2289c_24 : Rule :=
  ⟨"施工单位", "建立技术资料档案信息库，并配备专职档案员负责收集、保存永久性竣工资料和竣工图", .duty⟩
theorem rule_e8d6f1c2289c_24 (e : Evidence) :
    review check_e8d6f1c2289c_24 e = finding check_e8d6f1c2289c_24.role true ↔ e.sameCase = true ∧
    e.identity check_e8d6f1c2289c_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e8d6f1c2289c_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e8d6f1c2289c_24.office check_e8d6f1c2289c_24.remit = .yes :=
  seen_iff check_e8d6f1c2289c_24 e
example : tests check_e8d6f1c2289c_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第二十九条（节选）　建设行政主管部门或者有关主管部门负责受理业主的工程竣工验收备案。
机构身份与职责记录
-/
def check_e8d6f1c2289c_29 : Rule :=
  ⟨"建设行政主管部门或者有关主管部门", "受理业主的工程竣工验收备案", .responsible⟩
theorem rule_e8d6f1c2289c_29 (e : Evidence) :
    review check_e8d6f1c2289c_29 e = finding check_e8d6f1c2289c_29.role true ↔ e.sameCase = true ∧
    e.identity check_e8d6f1c2289c_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e8d6f1c2289c_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e8d6f1c2289c_29.office check_e8d6f1c2289c_29.remit = .yes :=
  seen_iff check_e8d6f1c2289c_29 e
example : tests check_e8d6f1c2289c_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第四条（节选）　县级以上人民政府应当加强对开发区工作的领导，将开发区的建设和发展纳入国民经济和社会发展规划，制定促进开发区发展的政策措施，建立重大问题议事协调机制，落实目标责任制和奖惩制度，推动开发区健康有序发展。
机构身份与应办事项记录
-/
def check_be749c895b3d_4 : Rule :=
  ⟨"县级以上人民政府", "加强对开发区工作的领导，将开发区的建设和发展纳入国民经济和社会发展规划，制定促进开发区发展的政策措施，建立重大问题议事协调机制，落实目标责任制和奖惩制度，推动开发区健康有序发展", .duty⟩
theorem rule_be749c895b3d_4 (e : Evidence) :
    review check_be749c895b3d_4 e = finding check_be749c895b3d_4.role true ↔ e.sameCase = true ∧
    e.identity check_be749c895b3d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be749c895b3d_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be749c895b3d_4.office check_be749c895b3d_4.remit = .yes :=
  seen_iff check_be749c895b3d_4 e
example : tests check_be749c895b3d_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第六条（节选）　县级以上人民政府和有关单位应当支持开发区开展创新实践，并提供必要的条件。
机构身份与应办事项记录
-/
def check_be749c895b3d_6 : Rule :=
  ⟨"县级以上人民政府和有关单位", "支持开发区开展创新实践，并提供必要的条件", .duty⟩
theorem rule_be749c895b3d_6 (e : Evidence) :
    review check_be749c895b3d_6 e = finding check_be749c895b3d_6.role true ↔ e.sameCase = true ∧
    e.identity check_be749c895b3d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be749c895b3d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be749c895b3d_6.office check_be749c895b3d_6.remit = .yes :=
  seen_iff check_be749c895b3d_6 e
example : tests check_be749c895b3d_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第七条（节选）　设区的市人民政府应当依据自治区开发区总体发展规划，结合本市经济发展现状、产业基础和特点、资源和生态环境条件，组织编制本市开发区总体发展规划，科学确定开发区的空间布局、产业定位和建设运营模式。
机构身份与应办事项记录
-/
def check_be749c895b3d_7 : Rule :=
  ⟨"设区的市人民政府", "依据自治区开发区总体发展规划，结合本市经济发展现状、产业基础和特点、资源和生态环境条件，组织编制本市开发区总体发展规划，科学确定开发区的空间布局、产业定位和建设运营模式", .duty⟩
theorem rule_be749c895b3d_7 (e : Evidence) :
    review check_be749c895b3d_7 e = finding check_be749c895b3d_7.role true ↔ e.sameCase = true ∧
    e.identity check_be749c895b3d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be749c895b3d_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be749c895b3d_7.office check_be749c895b3d_7.remit = .yes :=
  seen_iff check_be749c895b3d_7 e
example : tests check_be749c895b3d_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第八条（节选）　开发区管理机构应当根据自治区、设区的市开发区总体发展规划，编制本开发区总体规划，明确战略目标、产业特色、空间布局和生态环境保护等内容，实行多规合一，并按照程序报自治区、设区的市人民政府审批。
机构身份与应办事项记录
-/
def check_be749c895b3d_8 : Rule :=
  ⟨"开发区管理机构", "根据自治区、设区的市开发区总体发展规划，编制本开发区总体规划，明确战略目标、产业特色、空间布局和生态环境保护等内容，实行多规合一，并按照程序报自治区、设区的市人民政府审批", .duty⟩
theorem rule_be749c895b3d_8 (e : Evidence) :
    review check_be749c895b3d_8 e = finding check_be749c895b3d_8.role true ↔ e.sameCase = true ∧
    e.identity check_be749c895b3d_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be749c895b3d_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be749c895b3d_8.office check_be749c895b3d_8.remit = .yes :=
  seen_iff check_be749c895b3d_8 e
example : tests check_be749c895b3d_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第九条（节选）　县级以上人民政府应当建立产业园区用地保障机制，对本行政区域内开发区重点项目落地所需建设用地予以优先保障，对开发区基础设施和公共服务设施建设用地予以统筹安排，对开发区主导产业和新兴产业、先进制造业、现代服务业项目的合理用地和科技创新、民生等新型产业用地，以及国家级开发区主导产业引进外资、促进转型升级等用地给予倾斜支持。
机构身份与应办事项记录
-/
def check_be749c895b3d_9 : Rule :=
  ⟨"县级以上人民政府", "建立产业园区用地保障机制，对本行政区域内开发区重点项目落地所需建设用地予以优先保障，对开发区基础设施和公共服务设施建设用地予以统筹安排，对开发区主导产业和新兴产业、先进制造业、现代服务业项目的合理用地和科技创新、民生等新型产业用地，以及国家级开发区主导产业引进外资、促进转型升级等用地给予倾斜支持", .duty⟩
theorem rule_be749c895b3d_9 (e : Evidence) :
    review check_be749c895b3d_9 e = finding check_be749c895b3d_9.role true ↔ e.sameCase = true ∧
    e.identity check_be749c895b3d_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be749c895b3d_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be749c895b3d_9.office check_be749c895b3d_9.remit = .yes :=
  seen_iff check_be749c895b3d_9 e
example : tests check_be749c895b3d_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第十三条（节选）　县级以上人民政府、开发区管理机构应当建立健全开发区征地拆迁工作机制，依法对开发区内的土地进行管理，开展土地及地上附着物的征收和补偿、被征地农民社会保障工作。
机构身份与应办事项记录
-/
def check_be749c895b3d_13 : Rule :=
  ⟨"县级以上人民政府、开发区管理机构", "建立健全开发区征地拆迁工作机制，依法对开发区内的土地进行管理，开展土地及地上附着物的征收和补偿、被征地农民社会保障工作", .duty⟩
theorem rule_be749c895b3d_13 (e : Evidence) :
    review check_be749c895b3d_13 e = finding check_be749c895b3d_13.role true ↔ e.sameCase = true ∧
    e.identity check_be749c895b3d_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be749c895b3d_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be749c895b3d_13.office check_be749c895b3d_13.remit = .yes :=
  seen_iff check_be749c895b3d_13 e
example : tests check_be749c895b3d_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第十六条（节选）　开发区所在地县级以上人民政府应当根据国土空间规划、产业发展规划、区域一体化发展规划以及当地经济和社会发展需要等，开展开发区整合优化工作，推动开发区空间整合、资源整合和产业调整，优化开发区空间布局和产业结构。
机构身份与应办事项记录
-/
def check_be749c895b3d_16 : Rule :=
  ⟨"开发区所在地县级以上人民政府", "根据国土空间规划、产业发展规划、区域一体化发展规划以及当地经济和社会发展需要等，开展开发区整合优化工作，推动开发区空间整合、资源整合和产业调整，优化开发区空间布局和产业结构", .duty⟩
theorem rule_be749c895b3d_16 (e : Evidence) :
    review check_be749c895b3d_16 e = finding check_be749c895b3d_16.role true ↔ e.sameCase = true ∧
    e.identity check_be749c895b3d_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be749c895b3d_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be749c895b3d_16.office check_be749c895b3d_16.remit = .yes :=
  seen_iff check_be749c895b3d_16 e
example : tests check_be749c895b3d_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第二十七条（节选）　县级以上人民政府及其有关部门应当支持开发区创新人事管理方式。
机构身份与应办事项记录
-/
def check_be749c895b3d_27 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "支持开发区创新人事管理方式", .duty⟩
theorem rule_be749c895b3d_27 (e : Evidence) :
    review check_be749c895b3d_27 e = finding check_be749c895b3d_27.role true ↔ e.sameCase = true ∧
    e.identity check_be749c895b3d_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be749c895b3d_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be749c895b3d_27.office check_be749c895b3d_27.remit = .yes :=
  seen_iff check_be749c895b3d_27 e
example : tests check_be749c895b3d_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第二十八条（节选）　县级以上人民政府应当明确开发区财政体制，完善开发区财政预算管理制度，促进开发区高效运转，并加大对开发区的财政支持。
机构身份与应办事项记录
-/
def check_be749c895b3d_28 : Rule :=
  ⟨"县级以上人民政府", "明确开发区财政体制，完善开发区财政预算管理制度，促进开发区高效运转，并加大对开发区的财政支持", .duty⟩
theorem rule_be749c895b3d_28 (e : Evidence) :
    review check_be749c895b3d_28 e = finding check_be749c895b3d_28.role true ↔ e.sameCase = true ∧
    e.identity check_be749c895b3d_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be749c895b3d_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be749c895b3d_28.office check_be749c895b3d_28.remit = .yes :=
  seen_iff check_be749c895b3d_28 e
example : tests check_be749c895b3d_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第三十条（节选）　开发区管理机构应当完善公共服务体系，支持具备条件的开发区建立政务服务平台，实行相对集中行政许可制度。
机构身份与应办事项记录
-/
def check_be749c895b3d_30 : Rule :=
  ⟨"开发区管理机构", "完善公共服务体系，支持具备条件的开发区建立政务服务平台，实行相对集中行政许可制度", .duty⟩
theorem rule_be749c895b3d_30 (e : Evidence) :
    review check_be749c895b3d_30 e = finding check_be749c895b3d_30.role true ↔ e.sameCase = true ∧
    e.identity check_be749c895b3d_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be749c895b3d_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be749c895b3d_30.office check_be749c895b3d_30.remit = .yes :=
  seen_iff check_be749c895b3d_30 e
example : tests check_be749c895b3d_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第三十一条（节选）　开发区管理机构可以根据需要整合内部执法职能和机构，按照国家和自治区综合行政执法体制改革的有关规定，在开发区内实施综合执法，提高执法效率和管理水平。
机构身份与可选事项记录
-/
def check_be749c895b3d_31 : Rule :=
  ⟨"开发区管理机构", "根据需要整合内部执法职能和机构，按照国家和自治区综合行政执法体制改革的有关规定，在开发区内实施综合执法，提高执法效率和管理水平", .permission⟩
theorem rule_be749c895b3d_31 (e : Evidence) :
    review check_be749c895b3d_31 e = finding check_be749c895b3d_31.role true ↔ e.sameCase = true ∧
    e.identity check_be749c895b3d_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be749c895b3d_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be749c895b3d_31.office check_be749c895b3d_31.remit = .yes :=
  seen_iff check_be749c895b3d_31 e
example : tests check_be749c895b3d_31 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第三十二条（节选）　开发区管理机构应当依法公开进入园区的市场主体信用情况，推行守信激励和失信惩戒联动机制。
机构身份与应办事项记录
-/
def check_be749c895b3d_32 : Rule :=
  ⟨"开发区管理机构", "依法公开进入园区的市场主体信用情况，推行守信激励和失信惩戒联动机制", .duty⟩
theorem rule_be749c895b3d_32 (e : Evidence) :
    review check_be749c895b3d_32 e = finding check_be749c895b3d_32.role true ↔ e.sameCase = true ∧
    e.identity check_be749c895b3d_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be749c895b3d_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be749c895b3d_32.office check_be749c895b3d_32.remit = .yes :=
  seen_iff check_be749c895b3d_32 e
example : tests check_be749c895b3d_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第三十五条（节选）　开发区所在地县级以上人民政府应当围绕产业链提升，加大对开发区主导产业土地、资金等的支持力度。
机构身份与应办事项记录
-/
def check_be749c895b3d_35 : Rule :=
  ⟨"开发区所在地县级以上人民政府", "围绕产业链提升，加大对开发区主导产业土地、资金等的支持力度", .duty⟩
theorem rule_be749c895b3d_35 (e : Evidence) :
    review check_be749c895b3d_35 e = finding check_be749c895b3d_35.role true ↔ e.sameCase = true ∧
    e.identity check_be749c895b3d_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be749c895b3d_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be749c895b3d_35.office check_be749c895b3d_35.remit = .yes :=
  seen_iff check_be749c895b3d_35 e
example : tests check_be749c895b3d_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第三十九条（节选）　设立政府投资基金的开发区管理机构应当建立健全市场化投资决策管理机制，完善投资绩效评价机制。
机构身份与应办事项记录
-/
def check_be749c895b3d_39 : Rule :=
  ⟨"设立政府投资基金的开发区管理机构", "建立健全市场化投资决策管理机制，完善投资绩效评价机制", .duty⟩
theorem rule_be749c895b3d_39 (e : Evidence) :
    review check_be749c895b3d_39 e = finding check_be749c895b3d_39.role true ↔ e.sameCase = true ∧
    e.identity check_be749c895b3d_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be749c895b3d_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be749c895b3d_39.office check_be749c895b3d_39.remit = .yes :=
  seen_iff check_be749c895b3d_39 e
example : tests check_be749c895b3d_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第四十条（节选）　县级以上人民政府、开发区管理机构可以探索专业化招商、市场化招商、产业链招商、委托和中介招商、产业基金招商等模式，并在法定权限范围内制定招商引资优惠政策，加大对高新技术产业、战略性新兴产业、资源禀赋优势产业和绿色高端产业的支持力度。
机构身份与可选事项记录
-/
def check_be749c895b3d_40 : Rule :=
  ⟨"县级以上人民政府、开发区管理机构", "探索专业化招商、市场化招商、产业链招商、委托和中介招商、产业基金招商等模式，并在法定权限范围内制定招商引资优惠政策，加大对高新技术产业、战略性新兴产业、资源禀赋优势产业和绿色高端产业的支持力度", .permission⟩
theorem rule_be749c895b3d_40 (e : Evidence) :
    review check_be749c895b3d_40 e = finding check_be749c895b3d_40.role true ↔ e.sameCase = true ∧
    e.identity check_be749c895b3d_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be749c895b3d_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be749c895b3d_40.office check_be749c895b3d_40.remit = .yes :=
  seen_iff check_be749c895b3d_40 e
example : tests check_be749c895b3d_40 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第四十一条（节选）　县级以上人民政府及其有关部门应当在规划编制、项目安排、招商引资、科技创新、基础设施建设、体制机制创新、政策实施等方面支持开发区的建设和发展，为开发区的建设和发展创造良好条件。
机构身份与应办事项记录
-/
def check_be749c895b3d_41 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "在规划编制、项目安排、招商引资、科技创新、基础设施建设、体制机制创新、政策实施等方面支持开发区的建设和发展，为开发区的建设和发展创造良好条件", .duty⟩
theorem rule_be749c895b3d_41 (e : Evidence) :
    review check_be749c895b3d_41 e = finding check_be749c895b3d_41.role true ↔ e.sameCase = true ∧
    e.identity check_be749c895b3d_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be749c895b3d_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be749c895b3d_41.office check_be749c895b3d_41.remit = .yes :=
  seen_iff check_be749c895b3d_41 e
example : tests check_be749c895b3d_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第四十二条（节选）　县级以上人民政府应当完善开发区要素保障机制，加大对开发区内企业的用地、用电、用水、用气、物流、劳动力、资本、技术、数据等要素的保障力度。
机构身份与应办事项记录
-/
def check_be749c895b3d_42 : Rule :=
  ⟨"县级以上人民政府", "完善开发区要素保障机制，加大对开发区内企业的用地、用电、用水、用气、物流、劳动力、资本、技术、数据等要素的保障力度", .duty⟩
theorem rule_be749c895b3d_42 (e : Evidence) :
    review check_be749c895b3d_42 e = finding check_be749c895b3d_42.role true ↔ e.sameCase = true ∧
    e.identity check_be749c895b3d_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be749c895b3d_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be749c895b3d_42.office check_be749c895b3d_42.remit = .yes :=
  seen_iff check_be749c895b3d_42 e
example : tests check_be749c895b3d_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第四十三条（节选）　下放的行政机关应当对承接的行政机关和承接实施行政权限的内容予以公告。
机构身份与应办事项记录
-/
def check_be749c895b3d_43 : Rule :=
  ⟨"下放的行政机关", "对承接的行政机关和承接实施行政权限的内容予以公告", .duty⟩
theorem rule_be749c895b3d_43 (e : Evidence) :
    review check_be749c895b3d_43 e = finding check_be749c895b3d_43.role true ↔ e.sameCase = true ∧
    e.identity check_be749c895b3d_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be749c895b3d_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be749c895b3d_43.office check_be749c895b3d_43.remit = .yes :=
  seen_iff check_be749c895b3d_43 e
example : tests check_be749c895b3d_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区开发区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174443a6e4602b6
原文节选
第四十六条（节选）　开发区管理机构可以探索实施先建后验改革，推行企业投资项目承诺制。
机构身份与可选事项记录
-/
def check_be749c895b3d_46 : Rule :=
  ⟨"开发区管理机构", "探索实施先建后验改革，推行企业投资项目承诺制", .permission⟩
theorem rule_be749c895b3d_46 (e : Evidence) :
    review check_be749c895b3d_46 e = finding check_be749c895b3d_46.role true ↔ e.sameCase = true ∧
    e.identity check_be749c895b3d_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be749c895b3d_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be749c895b3d_46.office check_be749c895b3d_46.remit = .yes :=
  seen_iff check_be749c895b3d_46 e
example : tests check_be749c895b3d_46 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第十七条（节选）　县级以上人民政府征兵办公室应当在审定新兵前，集中组织体格检查合格、政治考核通过的应征公民进行役前教育。
机构身份与应办事项记录
-/
def check_e77a4d17dba5_17 : Rule :=
  ⟨"县级以上人民政府征兵办公室", "在审定新兵前，集中组织体格检查合格、政治考核通过的应征公民进行役前教育", .duty⟩
theorem rule_e77a4d17dba5_17 (e : Evidence) :
    review check_e77a4d17dba5_17 e = finding check_e77a4d17dba5_17.role true ↔ e.sameCase = true ∧
    e.identity check_e77a4d17dba5_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e77a4d17dba5_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e77a4d17dba5_17.office check_e77a4d17dba5_17.remit = .yes :=
  seen_iff check_e77a4d17dba5_17 e
example : tests check_e77a4d17dba5_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第十八条（节选）　县级人民政府征兵办公室应当按照国家有关规定，对通过役前教育的应征公民进行综合评估，召开会议集体审定新兵，择优确定拟批准服现役的应征公民和替补对象，并向社会公示，公示期不少于五个工作日。
机构身份与应办事项记录
-/
def check_e77a4d17dba5_18 : Rule :=
  ⟨"县级人民政府征兵办公室", "按照国家有关规定，对通过役前教育的应征公民进行综合评估，召开会议集体审定新兵，择优确定拟批准服现役的应征公民和替补对象，并向社会公示，公示期不少于五个工作日", .duty⟩
theorem rule_e77a4d17dba5_18 (e : Evidence) :
    review check_e77a4d17dba5_18 e = finding check_e77a4d17dba5_18.role true ↔ e.sameCase = true ∧
    e.identity check_e77a4d17dba5_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e77a4d17dba5_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e77a4d17dba5_18.office check_e77a4d17dba5_18.remit = .yes :=
  seen_iff check_e77a4d17dba5_18 e
example : tests check_e77a4d17dba5_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第二十四条（节选）　县级以上人民政府征兵办公室应当严格执行廉洁征兵制度，落实公开公示要求，发挥廉洁征兵监督员作用，畅通投诉、举报渠道，及时发现和受理违规违纪问题。
机构身份与应办事项记录
-/
def check_e77a4d17dba5_24 : Rule :=
  ⟨"县级以上人民政府征兵办公室", "严格执行廉洁征兵制度，落实公开公示要求，发挥廉洁征兵监督员作用，畅通投诉、举报渠道，及时发现和受理违规违纪问题", .duty⟩
theorem rule_e77a4d17dba5_24 (e : Evidence) :
    review check_e77a4d17dba5_24 e = finding check_e77a4d17dba5_24.role true ↔ e.sameCase = true ∧
    e.identity check_e77a4d17dba5_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e77a4d17dba5_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e77a4d17dba5_24.office check_e77a4d17dba5_24.remit = .yes :=
  seen_iff check_e77a4d17dba5_24 e
example : tests check_e77a4d17dba5_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第四条（节选）　县级以上人民政府应当将志愿服务事业纳入国民经济和社会发展规划，制定政策和保障措施，搭建志愿服务平台，引导、支持和促进志愿服务事业的发展，将志愿服务事业发展所需经费列入预算。
机构身份与应办事项记录
-/
def check_36cb7aec25a5_4 : Rule :=
  ⟨"县级以上人民政府", "将志愿服务事业纳入国民经济和社会发展规划，制定政策和保障措施，搭建志愿服务平台，引导、支持和促进志愿服务事业的发展，将志愿服务事业发展所需经费列入预算", .duty⟩
theorem rule_36cb7aec25a5_4 (e : Evidence) :
    review check_36cb7aec25a5_4 e = finding check_36cb7aec25a5_4.role true ↔ e.sameCase = true ∧
    e.identity check_36cb7aec25a5_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36cb7aec25a5_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36cb7aec25a5_4.office check_36cb7aec25a5_4.remit = .yes :=
  seen_iff check_36cb7aec25a5_4 e
example : tests check_36cb7aec25a5_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第五条（节选）　县级以上精神文明建设工作机构应当建立和完善志愿服务工作协调机制，统筹规划本行政区域的志愿服务工作，协调指导有关部门和组织、社会力量协同开展志愿服务，督促检查志愿服务工作情况，总结推广志愿服务工作经验和宣传表彰志愿服务先进典型。
机构身份与应办事项记录
-/
def check_36cb7aec25a5_5 : Rule :=
  ⟨"县级以上精神文明建设工作机构", "建立和完善志愿服务工作协调机制，统筹规划本行政区域的志愿服务工作，协调指导有关部门和组织、社会力量协同开展志愿服务，督促检查志愿服务工作情况，总结推广志愿服务工作经验和宣传表彰志愿服务先进典型", .duty⟩
theorem rule_36cb7aec25a5_5 (e : Evidence) :
    review check_36cb7aec25a5_5 e = finding check_36cb7aec25a5_5.role true ↔ e.sameCase = true ∧
    e.identity check_36cb7aec25a5_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36cb7aec25a5_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36cb7aec25a5_5.office check_36cb7aec25a5_5.remit = .yes :=
  seen_iff check_36cb7aec25a5_5 e
example : tests check_36cb7aec25a5_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第六条（节选）　工会、妇女联合会、残疾人联合会、红十字会等有关人民团体和其他组织应当发挥各自优势，在各自的工作范围内做好相应的志愿服务工作。
机构身份与应办事项记录
-/
def check_36cb7aec25a5_6 : Rule :=
  ⟨"工会、妇女联合会、残疾人联合会、红十字会等有关人民团体和其他组织", "发挥各自优势，在各自的工作范围内做好相应的志愿服务工作", .duty⟩
theorem rule_36cb7aec25a5_6 (e : Evidence) :
    review check_36cb7aec25a5_6 e = finding check_36cb7aec25a5_6.role true ↔ e.sameCase = true ∧
    e.identity check_36cb7aec25a5_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36cb7aec25a5_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36cb7aec25a5_6.office check_36cb7aec25a5_6.remit = .yes :=
  seen_iff check_36cb7aec25a5_6 e
example : tests check_36cb7aec25a5_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第十五条（节选）　志愿服务组织可以采取社会团体、社会服务机构、基金会等组织形式。
机构身份与可选事项记录
-/
def check_36cb7aec25a5_15 : Rule :=
  ⟨"志愿服务组织", "采取社会团体、社会服务机构、基金会等组织形式", .permission⟩
theorem rule_36cb7aec25a5_15 (e : Evidence) :
    review check_36cb7aec25a5_15 e = finding check_36cb7aec25a5_15.role true ↔ e.sameCase = true ∧
    e.identity check_36cb7aec25a5_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36cb7aec25a5_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36cb7aec25a5_15.office check_36cb7aec25a5_15.remit = .yes :=
  seen_iff check_36cb7aec25a5_15 e
example : tests check_36cb7aec25a5_15 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第十六条（节选）　志愿服务组织应当依法向县级以上人民政府民政部门登记，并接受其监督和管理。
机构身份与应办事项记录
-/
def check_36cb7aec25a5_16 : Rule :=
  ⟨"志愿服务组织", "依法向县级以上人民政府民政部门登记，并接受其监督和管理", .duty⟩
theorem rule_36cb7aec25a5_16 (e : Evidence) :
    review check_36cb7aec25a5_16 e = finding check_36cb7aec25a5_16.role true ↔ e.sameCase = true ∧
    e.identity check_36cb7aec25a5_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36cb7aec25a5_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36cb7aec25a5_16.office check_36cb7aec25a5_16.remit = .yes :=
  seen_iff check_36cb7aec25a5_16 e
example : tests check_36cb7aec25a5_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第十九条（节选）　志愿服务组织应当为根据中国共产党章程的规定在其设立的党组织开展活动提供必要条件。
机构身份与应办事项记录
-/
def check_36cb7aec25a5_19 : Rule :=
  ⟨"志愿服务组织", "为根据中国共产党章程的规定在其设立的党组织开展活动提供必要条件", .duty⟩
theorem rule_36cb7aec25a5_19 (e : Evidence) :
    review check_36cb7aec25a5_19 e = finding check_36cb7aec25a5_19.role true ↔ e.sameCase = true ∧
    e.identity check_36cb7aec25a5_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36cb7aec25a5_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36cb7aec25a5_19.office check_36cb7aec25a5_19.remit = .yes :=
  seen_iff check_36cb7aec25a5_19 e
example : tests check_36cb7aec25a5_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第二十条（节选）　志愿服务组织可以依法成立行业组织。
机构身份与可选事项记录
-/
def check_36cb7aec25a5_20 : Rule :=
  ⟨"志愿服务组织", "依法成立行业组织", .permission⟩
theorem rule_36cb7aec25a5_20 (e : Evidence) :
    review check_36cb7aec25a5_20 e = finding check_36cb7aec25a5_20.role true ↔ e.sameCase = true ∧
    e.identity check_36cb7aec25a5_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36cb7aec25a5_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36cb7aec25a5_20.office check_36cb7aec25a5_20.remit = .yes :=
  seen_iff check_36cb7aec25a5_20 e
example : tests check_36cb7aec25a5_20 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第二十二条（节选）　志愿服务组织不得利用志愿者、志愿服务对象有关信息进行商业交易或者营利活动。
机构身份与禁止事项记录
-/
def check_36cb7aec25a5_22 : Rule :=
  ⟨"志愿服务组织", "利用志愿者、志愿服务对象有关信息进行商业交易或者营利活动", .prohibition⟩
theorem rule_36cb7aec25a5_22 (e : Evidence) :
    review check_36cb7aec25a5_22 e = finding check_36cb7aec25a5_22.role true ↔ e.sameCase = true ∧
    e.identity check_36cb7aec25a5_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36cb7aec25a5_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36cb7aec25a5_22.office check_36cb7aec25a5_22.remit = .yes :=
  seen_iff check_36cb7aec25a5_22 e
example : tests check_36cb7aec25a5_22 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第三十八条（节选）　县级以上人民政府及其有关部门可以依法通过购买服务等方式，支持志愿服务组织运营管理、政策研究和宣传服务、志愿者培训、志愿者人身意外保险购买等，并依照国家和自治区有关规定向社会公开购买服务的项目目录、服务标准、资金预算等相关情况。
机构身份与可选事项记录
-/
def check_36cb7aec25a5_38 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "依法通过购买服务等方式，支持志愿服务组织运营管理、政策研究和宣传服务、志愿者培训、志愿者人身意外保险购买等，并依照国家和自治区有关规定向社会公开购买服务的项目目录、服务标准、资金预算等相关情况", .permission⟩
theorem rule_36cb7aec25a5_38 (e : Evidence) :
    review check_36cb7aec25a5_38 e = finding check_36cb7aec25a5_38.role true ↔ e.sameCase = true ∧
    e.identity check_36cb7aec25a5_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36cb7aec25a5_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36cb7aec25a5_38.office check_36cb7aec25a5_38.remit = .yes :=
  seen_iff check_36cb7aec25a5_38 e
example : tests check_36cb7aec25a5_38 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第三十九条（节选）　县级以上人民政府及其有关部门应当鼓励、引导社会工作服务机构、志愿服务组织建立“社会工作者+志愿者”协作机制，发挥社会工作的专业优势，推动志愿服务规范化发展。
机构身份与应办事项记录
-/
def check_36cb7aec25a5_39 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "鼓励、引导社会工作服务机构、志愿服务组织建立“社会工作者+志愿者”协作机制，发挥社会工作的专业优势，推动志愿服务规范化发展", .duty⟩
theorem rule_36cb7aec25a5_39 (e : Evidence) :
    review check_36cb7aec25a5_39 e = finding check_36cb7aec25a5_39.role true ↔ e.sameCase = true ∧
    e.identity check_36cb7aec25a5_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36cb7aec25a5_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36cb7aec25a5_39.office check_36cb7aec25a5_39.remit = .yes :=
  seen_iff check_36cb7aec25a5_39 e
example : tests check_36cb7aec25a5_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第四十一条（节选）　县级以上人民政府可以将志愿服务纳入文明城市、文明单位、文明校园等创建活动考评指标体系。
机构身份与可选事项记录
-/
def check_36cb7aec25a5_41 : Rule :=
  ⟨"县级以上人民政府", "将志愿服务纳入文明城市、文明单位、文明校园等创建活动考评指标体系", .permission⟩
theorem rule_36cb7aec25a5_41 (e : Evidence) :
    review check_36cb7aec25a5_41 e = finding check_36cb7aec25a5_41.role true ↔ e.sameCase = true ∧
    e.identity check_36cb7aec25a5_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36cb7aec25a5_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36cb7aec25a5_41.office check_36cb7aec25a5_41.remit = .yes :=
  seen_iff check_36cb7aec25a5_41 e
example : tests check_36cb7aec25a5_41 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第四十三条（节选）　县级以上人民政府民政部门应当按照国家有关规定，建立健全志愿服务统计和发布制度，做好志愿服务信息系统的维护、管理工作，保证其正常运行，为志愿服务提供注册登记、活动发布、供需对接、服务记录、诚信记载等服务。
机构身份与应办事项记录
-/
def check_36cb7aec25a5_43 : Rule :=
  ⟨"县级以上人民政府民政部门", "按照国家有关规定，建立健全志愿服务统计和发布制度，做好志愿服务信息系统的维护、管理工作，保证其正常运行，为志愿服务提供注册登记、活动发布、供需对接、服务记录、诚信记载等服务", .duty⟩
theorem rule_36cb7aec25a5_43 (e : Evidence) :
    review check_36cb7aec25a5_43 e = finding check_36cb7aec25a5_43.role true ↔ e.sameCase = true ∧
    e.identity check_36cb7aec25a5_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_36cb7aec25a5_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_36cb7aec25a5_43.office check_36cb7aec25a5_43.remit = .yes :=
  seen_iff check_36cb7aec25a5_43 e
example : tests check_36cb7aec25a5_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第六条（节选）　各级人民政府负责本行政区域的扶贫开发工作，实行自治区负总责、市县落实、乡（镇）村实施的监督管理体制，构建责任清晰、各负其责、合力攻坚的责任体系。
机构身份与职责记录
-/
def check_cc06983fe49c_6 : Rule :=
  ⟨"各级人民政府", "本行政区域的扶贫开发工作，实行自治区负总责、市县落实、乡（镇）村实施的监督管理体制，构建责任清晰、各负其责、合力攻坚的责任体系", .responsible⟩
theorem rule_cc06983fe49c_6 (e : Evidence) :
    review check_cc06983fe49c_6 e = finding check_cc06983fe49c_6.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_6.office check_cc06983fe49c_6.remit = .yes :=
  seen_iff check_cc06983fe49c_6 e
example : tests check_cc06983fe49c_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第七条（节选）　县级以上人民政府扶贫开发主管部门负责本行政区域内扶贫开发工作的协调、指导、监督、管理工作。
机构身份与职责记录
-/
def check_cc06983fe49c_7 : Rule :=
  ⟨"县级以上人民政府扶贫开发主管部门", "本行政区域内扶贫开发工作的协调、指导、监督、管理工作", .responsible⟩
theorem rule_cc06983fe49c_7 (e : Evidence) :
    review check_cc06983fe49c_7 e = finding check_cc06983fe49c_7.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_7.office check_cc06983fe49c_7.remit = .yes :=
  seen_iff check_cc06983fe49c_7 e
example : tests check_cc06983fe49c_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第八条（节选）　各级人民政府及有关部门应当为社会各界参与扶贫开发活动搭建平台、畅通渠道、提供服务，鼓励和引导社会各界参与扶贫开发。
机构身份与应办事项记录
-/
def check_cc06983fe49c_8 : Rule :=
  ⟨"各级人民政府及有关部门", "为社会各界参与扶贫开发活动搭建平台、畅通渠道、提供服务，鼓励和引导社会各界参与扶贫开发", .duty⟩
theorem rule_cc06983fe49c_8 (e : Evidence) :
    review check_cc06983fe49c_8 e = finding check_cc06983fe49c_8.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_8.office check_cc06983fe49c_8.remit = .yes :=
  seen_iff check_cc06983fe49c_8 e
example : tests check_cc06983fe49c_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第九条（节选）　各级人民政府及有关部门应当保障贫困群众在扶贫开发活动中的发展权、选择权、参与权、知情权和监督权。
机构身份与应办事项记录
-/
def check_cc06983fe49c_9 : Rule :=
  ⟨"各级人民政府及有关部门", "保障贫困群众在扶贫开发活动中的发展权、选择权、参与权、知情权和监督权", .duty⟩
theorem rule_cc06983fe49c_9 (e : Evidence) :
    review check_cc06983fe49c_9 e = finding check_cc06983fe49c_9.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_9.office check_cc06983fe49c_9.remit = .yes :=
  seen_iff check_cc06983fe49c_9 e
example : tests check_cc06983fe49c_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第十条（节选）　各级人民政府应当引导贫困群众增强脱贫信心。
机构身份与应办事项记录
-/
def check_cc06983fe49c_10 : Rule :=
  ⟨"各级人民政府", "引导贫困群众增强脱贫信心", .duty⟩
theorem rule_cc06983fe49c_10 (e : Evidence) :
    review check_cc06983fe49c_10 e = finding check_cc06983fe49c_10.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_10.office check_cc06983fe49c_10.remit = .yes :=
  seen_iff check_cc06983fe49c_10 e
example : tests check_cc06983fe49c_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第十一条（节选）　各级人民政府及有关部门应当组织开展扶贫开发政策、法律法规的宣讲和解读，宣传报道先进典型，营造全社会关注扶贫开发、支持扶贫开发、参与扶贫开发的良好氛围。
机构身份与应办事项记录
-/
def check_cc06983fe49c_11 : Rule :=
  ⟨"各级人民政府及有关部门", "组织开展扶贫开发政策、法律法规的宣讲和解读，宣传报道先进典型，营造全社会关注扶贫开发、支持扶贫开发、参与扶贫开发的良好氛围", .duty⟩
theorem rule_cc06983fe49c_11 (e : Evidence) :
    review check_cc06983fe49c_11 e = finding check_cc06983fe49c_11.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_11.office check_cc06983fe49c_11.remit = .yes :=
  seen_iff check_cc06983fe49c_11 e
example : tests check_cc06983fe49c_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第二十条（节选）　县级以上人民政府应当将扶贫开发规划纳入本地区国民经济和社会发展规划并组织实施。
机构身份与应办事项记录
-/
def check_cc06983fe49c_20 : Rule :=
  ⟨"县级以上人民政府", "将扶贫开发规划纳入本地区国民经济和社会发展规划并组织实施", .duty⟩
theorem rule_cc06983fe49c_20 (e : Evidence) :
    review check_cc06983fe49c_20 e = finding check_cc06983fe49c_20.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_20.office check_cc06983fe49c_20.remit = .yes :=
  seen_iff check_cc06983fe49c_20 e
example : tests check_cc06983fe49c_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第二十一条（节选）　各级人民政府应当针对扶贫对象具体情况，实事求是、因地制宜安排定点帮扶单位或帮扶联系人，精准制定帮扶措施，确保帮扶效果。
机构身份与应办事项记录
-/
def check_cc06983fe49c_21 : Rule :=
  ⟨"各级人民政府", "针对扶贫对象具体情况，实事求是、因地制宜安排定点帮扶单位或帮扶联系人，精准制定帮扶措施，确保帮扶效果", .duty⟩
theorem rule_cc06983fe49c_21 (e : Evidence) :
    review check_cc06983fe49c_21 e = finding check_cc06983fe49c_21.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_21.office check_cc06983fe49c_21.remit = .yes :=
  seen_iff check_cc06983fe49c_21 e
example : tests check_cc06983fe49c_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第二十二条（节选）　县级以上人民政府及有关部门应当加强贫困地区基础设施建设，推进村屯道路建设、饮水安全、电力保障、危房改造、广播电视等项目建设，因地制宜解决通路、通水、通电、通互联网和住房等问题，改善基本生产生活条件。
机构身份与应办事项记录
-/
def check_cc06983fe49c_22 : Rule :=
  ⟨"县级以上人民政府及有关部门", "加强贫困地区基础设施建设，推进村屯道路建设、饮水安全、电力保障、危房改造、广播电视等项目建设，因地制宜解决通路、通水、通电、通互联网和住房等问题，改善基本生产生活条件", .duty⟩
theorem rule_cc06983fe49c_22 (e : Evidence) :
    review check_cc06983fe49c_22 e = finding check_cc06983fe49c_22.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_22.office check_cc06983fe49c_22.remit = .yes :=
  seen_iff check_cc06983fe49c_22 e
example : tests check_cc06983fe49c_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第二十三条（节选）　各级人民政府应当加大扶持力度，充分发挥农民专业合作组织、企业等经营主体的带动作用，以市场为导向，结合本地实际扶持发展种植养殖业、林下经济、乡村旅游、农村电子商务、边境贸易、农产品加工、新能源开发、矿产开发、休闲健康养生等产业，推进一二三产业融合，提升产业综合效益，增加贫困人口收入。
机构身份与应办事项记录
-/
def check_cc06983fe49c_23 : Rule :=
  ⟨"各级人民政府", "加大扶持力度，充分发挥农民专业合作组织、企业等经营主体的带动作用，以市场为导向，结合本地实际扶持发展种植养殖业、林下经济、乡村旅游、农村电子商务、边境贸易、农产品加工、新能源开发、矿产开发、休闲健康养生等产业，推进一二三产业融合，提升产业综合效益，增加贫困人口收入", .duty⟩
theorem rule_cc06983fe49c_23 (e : Evidence) :
    review check_cc06983fe49c_23 e = finding check_cc06983fe49c_23.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_23.office check_cc06983fe49c_23.remit = .yes :=
  seen_iff check_cc06983fe49c_23 e
example : tests check_cc06983fe49c_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第二十五条（节选）　县级以上人民政府应当在推进深度贫困地区脱贫攻坚工作中发挥投入主体和主导作用，在财政、资金、金融、项目布局、建设用地等方面向深度贫困地区倾斜，重点完成深度贫困地区脱贫任务。
机构身份与应办事项记录
-/
def check_cc06983fe49c_25 : Rule :=
  ⟨"县级以上人民政府", "在推进深度贫困地区脱贫攻坚工作中发挥投入主体和主导作用，在财政、资金、金融、项目布局、建设用地等方面向深度贫困地区倾斜，重点完成深度贫困地区脱贫任务", .duty⟩
theorem rule_cc06983fe49c_25 (e : Evidence) :
    review check_cc06983fe49c_25 e = finding check_cc06983fe49c_25.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_25.office check_cc06983fe49c_25.remit = .yes :=
  seen_iff check_cc06983fe49c_25 e
example : tests check_cc06983fe49c_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第二十六条（节选）　各级人民政府应当帮助贫困村成立村民合作社，指导村民合作社同农民专业合作组织、企业等经营主体合作，因地制宜发展多种类型的产业，推动贫困村集体经济发展，增加贫困村集体经济收入，带动贫困人口增加收入。
机构身份与应办事项记录
-/
def check_cc06983fe49c_26 : Rule :=
  ⟨"各级人民政府", "帮助贫困村成立村民合作社，指导村民合作社同农民专业合作组织、企业等经营主体合作，因地制宜发展多种类型的产业，推动贫困村集体经济发展，增加贫困村集体经济收入，带动贫困人口增加收入", .duty⟩
theorem rule_cc06983fe49c_26 (e : Evidence) :
    review check_cc06983fe49c_26 e = finding check_cc06983fe49c_26.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_26.office check_cc06983fe49c_26.remit = .yes :=
  seen_iff check_cc06983fe49c_26 e
example : tests check_cc06983fe49c_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第二十七条（节选）　县级以上人民政府及其有关部门应当加强贫困地区生态系统保护和修复、环境保护，建立健全市场化、多元化生态补偿机制。
机构身份与应办事项记录
-/
def check_cc06983fe49c_27 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加强贫困地区生态系统保护和修复、环境保护，建立健全市场化、多元化生态补偿机制", .duty⟩
theorem rule_cc06983fe49c_27 (e : Evidence) :
    review check_cc06983fe49c_27 e = finding check_cc06983fe49c_27.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_27.office check_cc06983fe49c_27.remit = .yes :=
  seen_iff check_cc06983fe49c_27 e
example : tests check_cc06983fe49c_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第二十八条（节选）　各级人民政府应当支持贫困地区发展电子商务，完善农村信息通讯基础设施，构建农村电子商务服务体系，建设电子商务公共服务平台，建立农村物流配送体系，增强村级电子商务服务网点服务功能，培育多元化农村电子商务市场主体。
机构身份与应办事项记录
-/
def check_cc06983fe49c_28 : Rule :=
  ⟨"各级人民政府", "支持贫困地区发展电子商务，完善农村信息通讯基础设施，构建农村电子商务服务体系，建设电子商务公共服务平台，建立农村物流配送体系，增强村级电子商务服务网点服务功能，培育多元化农村电子商务市场主体", .duty⟩
theorem rule_cc06983fe49c_28 (e : Evidence) :
    review check_cc06983fe49c_28 e = finding check_cc06983fe49c_28.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_28.office check_cc06983fe49c_28.remit = .yes :=
  seen_iff check_cc06983fe49c_28 e
example : tests check_cc06983fe49c_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第二十九条（节选）　边境地区设区的市、县级人民政府应当积极利用边贸优惠政策，鼓励当地贫困人口在指定的边民互市贸易区、互市贸易点开展边贸活动，支持边贸互助合作组织吸纳边境地区贫困人口参与互助合作经营，通过合法的贸易活动增加收入。
机构身份与应办事项记录
-/
def check_cc06983fe49c_29 : Rule :=
  ⟨"边境地区设区的市、县级人民政府", "积极利用边贸优惠政策，鼓励当地贫困人口在指定的边民互市贸易区、互市贸易点开展边贸活动，支持边贸互助合作组织吸纳边境地区贫困人口参与互助合作经营，通过合法的贸易活动增加收入", .duty⟩
theorem rule_cc06983fe49c_29 (e : Evidence) :
    review check_cc06983fe49c_29 e = finding check_cc06983fe49c_29.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_29.office check_cc06983fe49c_29.remit = .yes :=
  seen_iff check_cc06983fe49c_29 e
example : tests check_cc06983fe49c_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第三十条（节选）　各级人民政府可以依法通过创新农村集体资产管理、贫困户资产经营、土地经营权流转、财政资金投入等方式，按照资源变资产、资金变股金、农民变股东的模式，发展资产收益扶贫，增加贫困村、贫困户资产收益。
机构身份与可选事项记录
-/
def check_cc06983fe49c_30 : Rule :=
  ⟨"各级人民政府", "依法通过创新农村集体资产管理、贫困户资产经营、土地经营权流转、财政资金投入等方式，按照资源变资产、资金变股金、农民变股东的模式，发展资产收益扶贫，增加贫困村、贫困户资产收益", .permission⟩
theorem rule_cc06983fe49c_30 (e : Evidence) :
    review check_cc06983fe49c_30 e = finding check_cc06983fe49c_30.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_30.office check_cc06983fe49c_30.remit = .yes :=
  seen_iff check_cc06983fe49c_30 e
example : tests check_cc06983fe49c_30 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第三十一条（节选）　县级以上人民政府及其有关部门应当加强职业技能培训，对贫困户中的劳动力以及返乡创业的贫困人口进行实用技术培训和生产技术指导，培育新型职业农民，提高其职业技术水平和就业创业能力。
机构身份与应办事项记录
-/
def check_cc06983fe49c_31 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加强职业技能培训，对贫困户中的劳动力以及返乡创业的贫困人口进行实用技术培训和生产技术指导，培育新型职业农民，提高其职业技术水平和就业创业能力", .duty⟩
theorem rule_cc06983fe49c_31 (e : Evidence) :
    review check_cc06983fe49c_31 e = finding check_cc06983fe49c_31.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_31.office check_cc06983fe49c_31.remit = .yes :=
  seen_iff check_cc06983fe49c_31 e
example : tests check_cc06983fe49c_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第三十二条（节选）　县级以上人民政府及其教育、人力资源社会保障等有关部门应当加强贫困地区的基础教育、职业教育和特殊教育，统筹教育资金、项目和师资向贫困地区倾斜，改善贫困地区学校基本办学条件和基本生活条件。
机构身份与应办事项记录
-/
def check_cc06983fe49c_32 : Rule :=
  ⟨"县级以上人民政府及其教育、人力资源社会保障等有关部门", "加强贫困地区的基础教育、职业教育和特殊教育，统筹教育资金、项目和师资向贫困地区倾斜，改善贫困地区学校基本办学条件和基本生活条件", .duty⟩
theorem rule_cc06983fe49c_32 (e : Evidence) :
    review check_cc06983fe49c_32 e = finding check_cc06983fe49c_32.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_32.office check_cc06983fe49c_32.remit = .yes :=
  seen_iff check_cc06983fe49c_32 e
example : tests check_cc06983fe49c_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第三十四条（节选）　县级以上人民政府应当以贫困户为重点扶持对象，建设贫困地区征信体系，落实扶贫贷款风险补偿基金和财政资金贴息政策，推进农业保险业务，鼓励金融机构加大信贷投放力度，加强金融风险防控。
机构身份与应办事项记录
-/
def check_cc06983fe49c_34 : Rule :=
  ⟨"县级以上人民政府", "以贫困户为重点扶持对象，建设贫困地区征信体系，落实扶贫贷款风险补偿基金和财政资金贴息政策，推进农业保险业务，鼓励金融机构加大信贷投放力度，加强金融风险防控", .duty⟩
theorem rule_cc06983fe49c_34 (e : Evidence) :
    review check_cc06983fe49c_34 e = finding check_cc06983fe49c_34.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_34.office check_cc06983fe49c_34.remit = .yes :=
  seen_iff check_cc06983fe49c_34 e
example : tests check_cc06983fe49c_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第三十五条（节选）　县级以上人民政府及其有关部门应当主动对接中央国家机关、企业事业单位和经济发达地区在本行政区域内开展的定点帮扶和对口帮扶工作，完善工作机制，做好服务工作。
机构身份与应办事项记录
-/
def check_cc06983fe49c_35 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "主动对接中央国家机关、企业事业单位和经济发达地区在本行政区域内开展的定点帮扶和对口帮扶工作，完善工作机制，做好服务工作", .duty⟩
theorem rule_cc06983fe49c_35 (e : Evidence) :
    review check_cc06983fe49c_35 e = finding check_cc06983fe49c_35.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_35.office check_cc06983fe49c_35.remit = .yes :=
  seen_iff check_cc06983fe49c_35 e
example : tests check_cc06983fe49c_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第三十七条（节选）　县级以上人民政府及其有关部门应当积极开展国际扶贫交流合作，通过项目合作等形式引进资金、技术、智力等国际资源，支持本行政区域内的扶贫开发。
机构身份与应办事项记录
-/
def check_cc06983fe49c_37 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "积极开展国际扶贫交流合作，通过项目合作等形式引进资金、技术、智力等国际资源，支持本行政区域内的扶贫开发", .duty⟩
theorem rule_cc06983fe49c_37 (e : Evidence) :
    review check_cc06983fe49c_37 e = finding check_cc06983fe49c_37.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_37.office check_cc06983fe49c_37.remit = .yes :=
  seen_iff check_cc06983fe49c_37 e
example : tests check_cc06983fe49c_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第四十四条（节选）　县级以上人民政府应当将财政专项扶贫资金列入本级年度预算，在脱贫攻坚期内按照相关规定建立稳定增长机制。
机构身份与应办事项记录
-/
def check_cc06983fe49c_44 : Rule :=
  ⟨"县级以上人民政府", "将财政专项扶贫资金列入本级年度预算，在脱贫攻坚期内按照相关规定建立稳定增长机制", .duty⟩
theorem rule_cc06983fe49c_44 (e : Evidence) :
    review check_cc06983fe49c_44 e = finding check_cc06983fe49c_44.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_44.office check_cc06983fe49c_44.remit = .yes :=
  seen_iff check_cc06983fe49c_44 e
example : tests check_cc06983fe49c_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第四十七条（节选）　县级以上人民政府应当建立扶贫开发资金管理机制。
机构身份与应办事项记录
-/
def check_cc06983fe49c_47 : Rule :=
  ⟨"县级以上人民政府", "建立扶贫开发资金管理机制", .duty⟩
theorem rule_cc06983fe49c_47 (e : Evidence) :
    review check_cc06983fe49c_47 e = finding check_cc06983fe49c_47.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_47.office check_cc06983fe49c_47.remit = .yes :=
  seen_iff check_cc06983fe49c_47 e
example : tests check_cc06983fe49c_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第五十二条（节选）　扶贫开发项目主管部门应当建立扶贫开发项目后续管护制度，明确管护主体，制定管护措施，落实管护责任。
机构身份与应办事项记录
-/
def check_cc06983fe49c_52 : Rule :=
  ⟨"扶贫开发项目主管部门", "建立扶贫开发项目后续管护制度，明确管护主体，制定管护措施，落实管护责任", .duty⟩
theorem rule_cc06983fe49c_52 (e : Evidence) :
    review check_cc06983fe49c_52 e = finding check_cc06983fe49c_52.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_52.office check_cc06983fe49c_52.remit = .yes :=
  seen_iff check_cc06983fe49c_52 e
example : tests check_cc06983fe49c_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第五十四条（节选）　县级以上人民政府应当定期向同级人大常委会报告扶贫开发工作。
机构身份与应办事项记录
-/
def check_cc06983fe49c_54 : Rule :=
  ⟨"县级以上人民政府", "定期向同级人大常委会报告扶贫开发工作", .duty⟩
theorem rule_cc06983fe49c_54 (e : Evidence) :
    review check_cc06983fe49c_54 e = finding check_cc06983fe49c_54.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_54.office check_cc06983fe49c_54.remit = .yes :=
  seen_iff check_cc06983fe49c_54 e
example : tests check_cc06983fe49c_54 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第五十五条（节选）　各级人民政府应当加强对扶贫开发工作开展、扶贫开发资金使用、扶贫项目实施等的监管，保障扶贫开发任务的落实，扶贫开发资金使用高效、安全，扶贫开发项目按时完成并确保扶贫开发项目质量。
机构身份与应办事项记录
-/
def check_cc06983fe49c_55 : Rule :=
  ⟨"各级人民政府", "加强对扶贫开发工作开展、扶贫开发资金使用、扶贫项目实施等的监管，保障扶贫开发任务的落实，扶贫开发资金使用高效、安全，扶贫开发项目按时完成并确保扶贫开发项目质量", .duty⟩
theorem rule_cc06983fe49c_55 (e : Evidence) :
    review check_cc06983fe49c_55 e = finding check_cc06983fe49c_55.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_55.office check_cc06983fe49c_55.remit = .yes :=
  seen_iff check_cc06983fe49c_55 e
example : tests check_cc06983fe49c_55 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第五十六条（节选）　各级人民政府应当接受各民主党派以及社会各界对扶贫开发工作的监督。
机构身份与应办事项记录
-/
def check_cc06983fe49c_56 : Rule :=
  ⟨"各级人民政府", "接受各民主党派以及社会各界对扶贫开发工作的监督", .duty⟩
theorem rule_cc06983fe49c_56 (e : Evidence) :
    review check_cc06983fe49c_56 e = finding check_cc06983fe49c_56.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_56.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_56.office check_cc06983fe49c_56.remit = .yes :=
  seen_iff check_cc06983fe49c_56 e
example : tests check_cc06983fe49c_56 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881e3353b03
原文节选
第五十九条（节选）　各级人民政府及有关部门应当做好扶贫开发档案资料的管理工作，客观、准确记录精准识别和精准脱贫、扶贫开发任务推进、扶贫开发资金使用、扶贫开发项目实施等工作的过程及成效。
机构身份与应办事项记录
-/
def check_cc06983fe49c_59 : Rule :=
  ⟨"各级人民政府及有关部门", "做好扶贫开发档案资料的管理工作，客观、准确记录精准识别和精准脱贫、扶贫开发任务推进、扶贫开发资金使用、扶贫开发项目实施等工作的过程及成效", .duty⟩
theorem rule_cc06983fe49c_59 (e : Evidence) :
    review check_cc06983fe49c_59 e = finding check_cc06983fe49c_59.role true ↔ e.sameCase = true ∧
    e.identity check_cc06983fe49c_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc06983fe49c_59.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc06983fe49c_59.office check_cc06983fe49c_59.remit = .yes :=
  seen_iff check_cc06983fe49c_59 e
example : tests check_cc06983fe49c_59 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第三条（节选）　各级人民政府应当贯彻放开、搞活、扶植、引导的方针，加强对技术市场的培育、管理和指导，鼓励开展多层次、多渠道、多形式的技术贸易活动。
机构身份与应办事项记录
-/
def check_c787f8783220_3 : Rule :=
  ⟨"各级人民政府", "贯彻放开、搞活、扶植、引导的方针，加强对技术市场的培育、管理和指导，鼓励开展多层次、多渠道、多形式的技术贸易活动", .duty⟩
theorem rule_c787f8783220_3 (e : Evidence) :
    review check_c787f8783220_3 e = finding check_c787f8783220_3.role true ↔ e.sameCase = true ∧
    e.identity check_c787f8783220_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c787f8783220_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c787f8783220_3.office check_c787f8783220_3.remit = .yes :=
  seen_iff check_c787f8783220_3 e
example : tests check_c787f8783220_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第六条（节选）　各级市场监督管理、财政、税务、审计、统计等部门应当按照各自的职责分工，参与技术市场的监督管理工作。
机构身份与应办事项记录
-/
def check_c787f8783220_6 : Rule :=
  ⟨"各级市场监督管理、财政、税务、审计、统计等部门", "按照各自的职责分工，参与技术市场的监督管理工作", .duty⟩
theorem rule_c787f8783220_6 (e : Evidence) :
    review check_c787f8783220_6 e = finding check_c787f8783220_6.role true ↔ e.sameCase = true ∧
    e.identity check_c787f8783220_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c787f8783220_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c787f8783220_6.office check_c787f8783220_6.remit = .yes :=
  seen_iff check_c787f8783220_6 e
example : tests check_c787f8783220_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第七条（节选）　各级行业主管部门负责本行业技术市场活动的组织和协调工作，并接受同级人民政府科学技术行政主管部门的业务指导。
机构身份与职责记录
-/
def check_c787f8783220_7 : Rule :=
  ⟨"各级行业主管部门", "本行业技术市场活动的组织和协调工作，并接受同级人民政府科学技术行政主管部门的业务指导", .responsible⟩
theorem rule_c787f8783220_7 (e : Evidence) :
    review check_c787f8783220_7 e = finding check_c787f8783220_7.role true ↔ e.sameCase = true ∧
    e.identity check_c787f8783220_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c787f8783220_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c787f8783220_7.office check_c787f8783220_7.remit = .yes :=
  seen_iff check_c787f8783220_7 e
example : tests check_c787f8783220_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第九条（节选）　技术贸易机构应当接受技术市场主管机关的监督指导，并享受国家和自治区有关技术贸易的优惠政策。
机构身份与应办事项记录
-/
def check_c787f8783220_9 : Rule :=
  ⟨"技术贸易机构", "接受技术市场主管机关的监督指导，并享受国家和自治区有关技术贸易的优惠政策", .duty⟩
theorem rule_c787f8783220_9 (e : Evidence) :
    review check_c787f8783220_9 e = finding check_c787f8783220_9.role true ↔ e.sameCase = true ∧
    e.identity check_c787f8783220_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c787f8783220_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c787f8783220_9.office check_c787f8783220_9.remit = .yes :=
  seen_iff check_c787f8783220_9 e
example : tests check_c787f8783220_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第二十五条（节选）　技术合同登记机构应当为技术合同当事人提供有关咨询服务。
机构身份与应办事项记录
-/
def check_c787f8783220_25 : Rule :=
  ⟨"技术合同登记机构", "为技术合同当事人提供有关咨询服务", .duty⟩
theorem rule_c787f8783220_25 (e : Evidence) :
    review check_c787f8783220_25 e = finding check_c787f8783220_25.role true ↔ e.sameCase = true ∧
    e.identity check_c787f8783220_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c787f8783220_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c787f8783220_25.office check_c787f8783220_25.remit = .yes :=
  seen_iff check_c787f8783220_25 e
example : tests check_c787f8783220_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e267312ab3
原文节选
第三十一条（节选）　卖方单位应当从技术贸易活动取得的技术性纯收入中提取奖酬金，对该项技术成果的完成者和促成技术贸易的有功人员给予奖励。
机构身份与应办事项记录
-/
def check_c787f8783220_31 : Rule :=
  ⟨"卖方单位", "从技术贸易活动取得的技术性纯收入中提取奖酬金，对该项技术成果的完成者和促成技术贸易的有功人员给予奖励", .duty⟩
theorem rule_c787f8783220_31 (e : Evidence) :
    review check_c787f8783220_31 e = finding check_c787f8783220_31.role true ↔ e.sameCase = true ∧
    e.identity check_c787f8783220_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c787f8783220_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c787f8783220_31.office check_c787f8783220_31.remit = .yes :=
  seen_iff check_c787f8783220_31 e
example : tests check_c787f8783220_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第六条（节选）　各级人民政府以及有关部门应当采取有效措施，营造良好的法治环境和公平公正、开放包容、合作互赢、诚实守信、重商亲商的投资环境，加大对本行政区域投资政策、重点项目、典型经验等的宣传和推介力度。
机构身份与应办事项记录
-/
def check_589507efeda6_6 : Rule :=
  ⟨"各级人民政府以及有关部门", "采取有效措施，营造良好的法治环境和公平公正、开放包容、合作互赢、诚实守信、重商亲商的投资环境，加大对本行政区域投资政策、重点项目、典型经验等的宣传和推介力度", .duty⟩
theorem rule_589507efeda6_6 (e : Evidence) :
    review check_589507efeda6_6 e = finding check_589507efeda6_6.role true ↔ e.sameCase = true ∧
    e.identity check_589507efeda6_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_589507efeda6_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_589507efeda6_6.office check_589507efeda6_6.remit = .yes :=
  seen_iff check_589507efeda6_6 e
example : tests check_589507efeda6_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第七条（节选）　县级以上人民政府可以根据国家和自治区有关规定制定投资促进奖励措施，对在投资促进工作中做出突出成绩的单位和个人给予奖励。
机构身份与可选事项记录
-/
def check_589507efeda6_7 : Rule :=
  ⟨"县级以上人民政府", "根据国家和自治区有关规定制定投资促进奖励措施，对在投资促进工作中做出突出成绩的单位和个人给予奖励", .permission⟩
theorem rule_589507efeda6_7 (e : Evidence) :
    review check_589507efeda6_7 e = finding check_589507efeda6_7.role true ↔ e.sameCase = true ∧
    e.identity check_589507efeda6_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_589507efeda6_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_589507efeda6_7.office check_589507efeda6_7.remit = .yes :=
  seen_iff check_589507efeda6_7 e
example : tests check_589507efeda6_7 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第十一条（节选）　县级以上人民政府应当指定有关部门整合各行业和产业主管部门的信息数据，建立统一规范的投资政策、信息发布平台，及时更新有关投资信息，并向企业和社会公布，为投资者提供便捷、准确的投资信息服务。
机构身份与应办事项记录
-/
def check_589507efeda6_11 : Rule :=
  ⟨"县级以上人民政府", "指定有关部门整合各行业和产业主管部门的信息数据，建立统一规范的投资政策、信息发布平台，及时更新有关投资信息，并向企业和社会公布，为投资者提供便捷、准确的投资信息服务", .duty⟩
theorem rule_589507efeda6_11 (e : Evidence) :
    review check_589507efeda6_11 e = finding check_589507efeda6_11.role true ↔ e.sameCase = true ∧
    e.identity check_589507efeda6_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_589507efeda6_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_589507efeda6_11.office check_589507efeda6_11.remit = .yes :=
  seen_iff check_589507efeda6_11 e
example : tests check_589507efeda6_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第十三条（节选）　县级以上人民政府以及有关部门、各类园区管理机构应当深化与京津冀、长三角、粤港澳大湾区、西部陆海新通道沿线地区等国内重点区域和省际间的经济技术协作，利用国家建立的多边、双边投资促进合作机制，加强同重点国家、国（境）外重点区域在投资领域的交流与合作，加快建设全球化投资促进网络，开展或者参与区内外重大投资促进活动。
机构身份与应办事项记录
-/
def check_589507efeda6_13 : Rule :=
  ⟨"县级以上人民政府以及有关部门、各类园区管理机构", "深化与京津冀、长三角、粤港澳大湾区、西部陆海新通道沿线地区等国内重点区域和省际间的经济技术协作，利用国家建立的多边、双边投资促进合作机制，加强同重点国家、国（境）外重点区域在投资领域的交流与合作，加快建设全球化投资促进网络，开展或者参与区内外重大投资促进活动", .duty⟩
theorem rule_589507efeda6_13 (e : Evidence) :
    review check_589507efeda6_13 e = finding check_589507efeda6_13.role true ↔ e.sameCase = true ∧
    e.identity check_589507efeda6_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_589507efeda6_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_589507efeda6_13.office check_589507efeda6_13.remit = .yes :=
  seen_iff check_589507efeda6_13 e
example : tests check_589507efeda6_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第十四条（节选）　县级以上人民政府以及有关部门、各类园区管理机构应当根据产业发展规划布局开展差异化、互补性招商，大力引进强优企业，培育壮大特色产业集群，避免无序竞争和低水平同质化发展。
机构身份与应办事项记录
-/
def check_589507efeda6_14 : Rule :=
  ⟨"县级以上人民政府以及有关部门、各类园区管理机构", "根据产业发展规划布局开展差异化、互补性招商，大力引进强优企业，培育壮大特色产业集群，避免无序竞争和低水平同质化发展", .duty⟩
theorem rule_589507efeda6_14 (e : Evidence) :
    review check_589507efeda6_14 e = finding check_589507efeda6_14.role true ↔ e.sameCase = true ∧
    e.identity check_589507efeda6_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_589507efeda6_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_589507efeda6_14.office check_589507efeda6_14.remit = .yes :=
  seen_iff check_589507efeda6_14 e
example : tests check_589507efeda6_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第十五条（节选）　设区的市和县级人民政府应当充分利用各自举办和参加的重点展会平台，将投资促进活动作为展会的重要内容，突出地方特色、产业优势。
机构身份与应办事项记录
-/
def check_589507efeda6_15 : Rule :=
  ⟨"设区的市和县级人民政府", "充分利用各自举办和参加的重点展会平台，将投资促进活动作为展会的重要内容，突出地方特色、产业优势", .duty⟩
theorem rule_589507efeda6_15 (e : Evidence) :
    review check_589507efeda6_15 e = finding check_589507efeda6_15.role true ↔ e.sameCase = true ∧
    e.identity check_589507efeda6_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_589507efeda6_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_589507efeda6_15.office check_589507efeda6_15.remit = .yes :=
  seen_iff check_589507efeda6_15 e
example : tests check_589507efeda6_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第十六条（节选）　县级以上人民政府应当根据本行政区域实际，依法制定或者落实财政、金融、用地、人才等方面的投资促进优惠政策措施。
机构身份与应办事项记录
-/
def check_589507efeda6_16 : Rule :=
  ⟨"县级以上人民政府", "根据本行政区域实际，依法制定或者落实财政、金融、用地、人才等方面的投资促进优惠政策措施", .duty⟩
theorem rule_589507efeda6_16 (e : Evidence) :
    review check_589507efeda6_16 e = finding check_589507efeda6_16.role true ↔ e.sameCase = true ∧
    e.identity check_589507efeda6_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_589507efeda6_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_589507efeda6_16.office check_589507efeda6_16.remit = .yes :=
  seen_iff check_589507efeda6_16 e
example : tests check_589507efeda6_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第二十一条（节选）　县级以上人民政府有关部门应当简化投资项目施工许可手续，合并办理与颁发施工许可证相关的工程质量安全监督手续、现场前期条件核查等事项。
机构身份与应办事项记录
-/
def check_589507efeda6_21 : Rule :=
  ⟨"县级以上人民政府有关部门", "简化投资项目施工许可手续，合并办理与颁发施工许可证相关的工程质量安全监督手续、现场前期条件核查等事项", .duty⟩
theorem rule_589507efeda6_21 (e : Evidence) :
    review check_589507efeda6_21 e = finding check_589507efeda6_21.role true ↔ e.sameCase = true ∧
    e.identity check_589507efeda6_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_589507efeda6_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_589507efeda6_21.office check_589507efeda6_21.remit = .yes :=
  seen_iff check_589507efeda6_21 e
example : tests check_589507efeda6_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
