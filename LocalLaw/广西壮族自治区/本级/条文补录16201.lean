import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广西壮族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a176a4cd80f48
原文节选
第六条（节选）　县级以上人民政府中医药主管部门负责本行政区域内中医药管理工作。
分句明示机构与承办事项
-/
def check_3caa8f7fb4e6_6 : Rule :=
  ⟨"县级以上人民政府中医药主管部门", "负责本行政区域内中医药管理工作", .responsible⟩
theorem rule_3caa8f7fb4e6_6 (e : Evidence) :
    review check_3caa8f7fb4e6_6 e = finding check_3caa8f7fb4e6_6.role true ↔ e.sameCase = true ∧
    e.identity check_3caa8f7fb4e6_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3caa8f7fb4e6_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3caa8f7fb4e6_6.office check_3caa8f7fb4e6_6.remit = .yes :=
  seen_iff check_3caa8f7fb4e6_6 e
example : tests check_3caa8f7fb4e6_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c803caafa4829
原文节选
第二十一条（节选）　县级以上人民政府人力资源社会保障行政部门与工会、用人单位代表组织协调配合，依法推动用人单位与劳动者就劳动报酬、工作条件、劳动定额、女职工特殊保护等开展集体协商，维护劳动者合法权益。
分句明示机构与承办事项
-/
def check_ee0877faad2f_21 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门与工会、用人单位代表组织", "协调配合，依法推动用人单位与劳动者就劳动报酬、工作条件、劳动定额、女职工特殊保护等开展集体协商，维护劳动者合法权益", .responsible⟩
theorem rule_ee0877faad2f_21 (e : Evidence) :
    review check_ee0877faad2f_21 e = finding check_ee0877faad2f_21.role true ↔ e.sameCase = true ∧
    e.identity check_ee0877faad2f_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ee0877faad2f_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ee0877faad2f_21.office check_ee0877faad2f_21.remit = .yes :=
  seen_iff check_ee0877faad2f_21 e
example : tests check_ee0877faad2f_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第十八条（节选）　外商投资企业工会指导、帮助职工与企业签订个人劳动合同，并监督合同的执行；
分句明示机构与承办事项
-/
def check_56290dbb403d_18 : Rule :=
  ⟨"外商投资企业工会", "指导、帮助职工与企业签订个人劳动合同，并监督合同的执行", .responsible⟩
theorem rule_56290dbb403d_18 (e : Evidence) :
    review check_56290dbb403d_18 e = finding check_56290dbb403d_18.role true ↔ e.sameCase = true ∧
    e.identity check_56290dbb403d_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_56290dbb403d_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_56290dbb403d_18.office check_56290dbb403d_18.remit = .yes :=
  seen_iff check_56290dbb403d_18 e
example : tests check_56290dbb403d_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee93eb2e60
原文节选
第三条（节选）　县级以上人民政府教育督导机构依法对下级人民政府的义务教育工作情况进行督导，督导的主要内容包括义务教育法律法规执行情况、教育投入、教师队伍、学校布局、适龄儿童少年就学、教育教学质量以及义务教育均衡发展状况，督导报告向社会公布。
分句明示机构与承办事项
-/
def check_ef1d1c65a24d_3 : Rule :=
  ⟨"县级以上人民政府教育督导机构", "依法对下级人民政府的义务教育工作情况进行督导，督导的主要内容包括义务教育法律法规执行情况、教育投入、教师队伍、学校布局、适龄儿童少年就学、教育教学质量以及义务教育均衡发展状况，督导报告向社会公布", .responsible⟩
theorem rule_ef1d1c65a24d_3 (e : Evidence) :
    review check_ef1d1c65a24d_3 e = finding check_ef1d1c65a24d_3.role true ↔ e.sameCase = true ∧
    e.identity check_ef1d1c65a24d_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ef1d1c65a24d_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ef1d1c65a24d_3.office check_ef1d1c65a24d_3.remit = .yes :=
  seen_iff check_ef1d1c65a24d_3 e
example : tests check_ef1d1c65a24d_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
原文节选
第四条（节选）　县级以上基层群众自治指导监督部门负责指导和监督农村基层群众自治工作。
分句明示机构与承办事项
-/
def check_3eb5c590b56d_4 : Rule :=
  ⟨"县级以上基层群众自治指导监督部门", "负责指导和监督农村基层群众自治工作", .responsible⟩
theorem rule_3eb5c590b56d_4 (e : Evidence) :
    review check_3eb5c590b56d_4 e = finding check_3eb5c590b56d_4.role true ↔ e.sameCase = true ∧
    e.identity check_3eb5c590b56d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3eb5c590b56d_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3eb5c590b56d_4.office check_3eb5c590b56d_4.remit = .yes :=
  seen_iff check_3eb5c590b56d_4 e
example : tests check_3eb5c590b56d_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed20332cdf
原文节选
第四条（节选）　各级残疾人联合会依照法律、法规、章程或者接受本级人民政府的委托，开展残疾人工作,参与残疾人事业社会管理和公共服务，动员社会力量，发展残疾人事业。
分句明示机构与承办事项
-/
def check_aabcd80cb4c1_4 : Rule :=
  ⟨"各级残疾人联合会", "依照法律、法规、章程或者接受本级人民政府的委托，开展残疾人工作,参与残疾人事业社会管理和公共服务，动员社会力量，发展残疾人事业", .responsible⟩
theorem rule_aabcd80cb4c1_4 (e : Evidence) :
    review check_aabcd80cb4c1_4 e = finding check_aabcd80cb4c1_4.role true ↔ e.sameCase = true ∧
    e.identity check_aabcd80cb4c1_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_aabcd80cb4c1_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_aabcd80cb4c1_4.office check_aabcd80cb4c1_4.remit = .yes :=
  seen_iff check_aabcd80cb4c1_4 e
example : tests check_aabcd80cb4c1_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第四条（节选）　各级人民政府负责本行政区域内的消防工作，健全消防工作协调机制，支持、督促各有关部门依法履行消防安全职责，协调解决消防工作重大问题，督促落实消防安全责任制。
分句明示机构与承办事项
-/
def check_c72ecc48ed37_4 : Rule :=
  ⟨"各级人民政府", "负责本行政区域内的消防工作，健全消防工作协调机制，支持、督促各有关部门依法履行消防安全职责，协调解决消防工作重大问题，督促落实消防安全责任制", .responsible⟩
theorem rule_c72ecc48ed37_4 (e : Evidence) :
    review check_c72ecc48ed37_4 e = finding check_c72ecc48ed37_4.role true ↔ e.sameCase = true ∧
    e.identity check_c72ecc48ed37_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c72ecc48ed37_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c72ecc48ed37_4.office check_c72ecc48ed37_4.remit = .yes :=
  seen_iff check_c72ecc48ed37_4 e
example : tests check_c72ecc48ed37_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第二十二条（节选）　县级以上人民政府住房和城乡建设主管部门、消防救援机构及其他有关部门按照各自职责对消防技术服务机构和从业人员进行监督管理。
分句明示机构与承办事项
-/
def check_c72ecc48ed37_22 : Rule :=
  ⟨"县级以上人民政府住房和城乡建设主管部门、消防救援机构及其他有关部门", "按照各自职责对消防技术服务机构和从业人员进行监督管理", .responsible⟩
theorem rule_c72ecc48ed37_22 (e : Evidence) :
    review check_c72ecc48ed37_22 e = finding check_c72ecc48ed37_22.role true ↔ e.sameCase = true ∧
    e.identity check_c72ecc48ed37_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c72ecc48ed37_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c72ecc48ed37_22.office check_c72ecc48ed37_22.remit = .yes :=
  seen_iff check_c72ecc48ed37_22 e
example : tests check_c72ecc48ed37_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第三条（节选）　县级以上人民政府建设行政主管部门对本行政区域内房屋建筑和市政工程的质量，实施统一监督管理。
分句明示机构与承办事项
-/
def check_e8d6f1c2289c_3 : Rule :=
  ⟨"县级以上人民政府建设行政主管部门", "对本行政区域内房屋建筑和市政工程的质量，实施统一监督管理", .responsible⟩
theorem rule_e8d6f1c2289c_3 (e : Evidence) :
    review check_e8d6f1c2289c_3 e = finding check_e8d6f1c2289c_3.role true ↔ e.sameCase = true ∧
    e.identity check_e8d6f1c2289c_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e8d6f1c2289c_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e8d6f1c2289c_3.office check_e8d6f1c2289c_3.remit = .yes :=
  seen_iff check_e8d6f1c2289c_3 e
example : tests check_e8d6f1c2289c_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第十四条（节选）　县级以上人民政府公安、卫生健康、医疗保障、教育等有关部门按照职责分工，对应征公民的思想政治和现实表现、健康现状和既往病史、文化程度和专业技能等信息进行初步核查。
分句明示机构与承办事项
-/
def check_e77a4d17dba5_14 : Rule :=
  ⟨"县级以上人民政府公安、卫生健康、医疗保障、教育等有关部门", "按照职责分工，对应征公民的思想政治和现实表现、健康现状和既往病史、文化程度和专业技能等信息进行初步核查", .responsible⟩
theorem rule_e77a4d17dba5_14 (e : Evidence) :
    review check_e77a4d17dba5_14 e = finding check_e77a4d17dba5_14.role true ↔ e.sameCase = true ∧
    e.identity check_e77a4d17dba5_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e77a4d17dba5_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e77a4d17dba5_14.office check_e77a4d17dba5_14.remit = .yes :=
  seen_iff check_e77a4d17dba5_14 e
example : tests check_e77a4d17dba5_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第六条（节选）　县级以上人民政府林业主管部门负责本行政区域森林防火的监督和管理工作，承担本级人民政府森林防火指挥机构的日常工作。
分句明示机构与承办事项
-/
def check_5b45c14116b7_6 : Rule :=
  ⟨"县级以上人民政府林业主管部门", "负责本行政区域森林防火的监督和管理工作，承担本级人民政府森林防火指挥机构的日常工作", .responsible⟩
theorem rule_5b45c14116b7_6 (e : Evidence) :
    review check_5b45c14116b7_6 e = finding check_5b45c14116b7_6.role true ↔ e.sameCase = true ∧
    e.identity check_5b45c14116b7_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5b45c14116b7_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5b45c14116b7_6.office check_5b45c14116b7_6.remit = .yes :=
  seen_iff check_5b45c14116b7_6 e
example : tests check_5b45c14116b7_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第十条（节选）　爱卫会其他成员单位在各自职责范围内开展有关爱国卫生工作。
分句明示机构与承办事项
-/
def check_ffdad61ffdf1_10 : Rule :=
  ⟨"爱卫会其他成员单位", "在各自职责范围内开展有关爱国卫生工作", .responsible⟩
theorem rule_ffdad61ffdf1_10 (e : Evidence) :
    review check_ffdad61ffdf1_10 e = finding check_ffdad61ffdf1_10.role true ↔ e.sameCase = true ∧
    e.identity check_ffdad61ffdf1_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ffdad61ffdf1_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ffdad61ffdf1_10.office check_ffdad61ffdf1_10.remit = .yes :=
  seen_iff check_ffdad61ffdf1_10 e
example : tests check_ffdad61ffdf1_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
原文节选
第四条（节选）　人口和计划生育、卫生、食品药品监督管理、工商等行政部门按照各自职责，对非医学需要鉴定胎儿性别和选择性别人工终止妊娠的行为实施监督管理。
分句明示机构与承办事项
-/
def check_ff5086ee6d4a_4 : Rule :=
  ⟨"人口和计划生育、卫生、食品药品监督管理、工商等行政部门", "按照各自职责，对非医学需要鉴定胎儿性别和选择性别人工终止妊娠的行为实施监督管理", .responsible⟩
theorem rule_ff5086ee6d4a_4 (e : Evidence) :
    review check_ff5086ee6d4a_4 e = finding check_ff5086ee6d4a_4.role true ↔ e.sameCase = true ∧
    e.identity check_ff5086ee6d4a_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ff5086ee6d4a_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ff5086ee6d4a_4.office check_ff5086ee6d4a_4.remit = .yes :=
  seen_iff check_ff5086ee6d4a_4 e
example : tests check_ff5086ee6d4a_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区统计监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77
原文节选
第三条（节选）　县级以上人民政府统计机构依法对有关单位和个人实施统计法律、法规的情况进行监督检查，处理统计违法行为。
分句明示机构与承办事项
-/
def check_a95482820f0a_3 : Rule :=
  ⟨"县级以上人民政府统计机构", "依法对有关单位和个人实施统计法律、法规的情况进行监督检查，处理统计违法行为", .responsible⟩
theorem rule_a95482820f0a_3 (e : Evidence) :
    review check_a95482820f0a_3 e = finding check_a95482820f0a_3.role true ↔ e.sameCase = true ∧
    e.identity check_a95482820f0a_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a95482820f0a_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a95482820f0a_3.office check_a95482820f0a_3.remit = .yes :=
  seen_iff check_a95482820f0a_3 e
example : tests check_a95482820f0a_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第二十九条（节选）　各级疾病预防控制机构负责本辖区内艾滋病监测、网络信息系统病例报告的核查、流行病学调查和预防、控制技术的指导工作。
分句明示机构与承办事项
-/
def check_6bd0c9510954_29 : Rule :=
  ⟨"各级疾病预防控制机构", "负责本辖区内艾滋病监测、网络信息系统病例报告的核查、流行病学调查和预防、控制技术的指导工作", .responsible⟩
theorem rule_6bd0c9510954_29 (e : Evidence) :
    review check_6bd0c9510954_29 e = finding check_6bd0c9510954_29.role true ↔ e.sameCase = true ∧
    e.identity check_6bd0c9510954_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6bd0c9510954_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6bd0c9510954_29.office check_6bd0c9510954_29.remit = .yes :=
  seen_iff check_6bd0c9510954_29 e
example : tests check_6bd0c9510954_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cac2773f9
原文节选
第八条（节选）　公安机关交通管理部门和农业机械安全监督管理机构按照分级管理的原则，负责建立和管理交通安全管理信息系统，推进电子政务，在信息系统的网站上公布行政许可事项和交通安全管理事项，方便申请人或者当事人采取数据电文等方式提出行政许可申请、查询交通安全信息或者进行投诉、申诉和举报。
分句明示机构与承办事项
-/
def check_2ae4e0e4396f_8 : Rule :=
  ⟨"公安机关交通管理部门和农业机械安全监督管理机构", "按照分级管理的原则，负责建立和管理交通安全管理信息系统，推进电子政务，在信息系统的网站上公布行政许可事项和交通安全管理事项，方便申请人或者当事人采取数据电文等方式提出行政许可申请、查询交通安全信息或者进行投诉、申诉和举报", .responsible⟩
theorem rule_2ae4e0e4396f_8 (e : Evidence) :
    review check_2ae4e0e4396f_8 e = finding check_2ae4e0e4396f_8.role true ↔ e.sameCase = true ∧
    e.identity check_2ae4e0e4396f_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2ae4e0e4396f_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2ae4e0e4396f_8.office check_2ae4e0e4396f_8.remit = .yes :=
  seen_iff check_2ae4e0e4396f_8 e
example : tests check_2ae4e0e4396f_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
