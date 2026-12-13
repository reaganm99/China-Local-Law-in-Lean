import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第二十三条（节选）　县级以上人民政府公安机关对警务辅助人员实行层级化管理。
明示公共机构与工作事项核对
-/
def check_0725ff15442c_23 : Rule :=
  ⟨"县级以上人民政府公安机关", "对警务辅助人员实行层级化管理", .responsible⟩
theorem rule_0725ff15442c_23 (e : Evidence) :
    review check_0725ff15442c_23 e = finding check_0725ff15442c_23.role true ↔ e.sameCase = true ∧
    e.identity check_0725ff15442c_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0725ff15442c_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0725ff15442c_23.office check_0725ff15442c_23.remit = .yes :=
  seen_iff check_0725ff15442c_23 e
example : tests check_0725ff15442c_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第四十九条（节选）　县级以上的各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效。
明示公共机构与工作事项核对
-/
def check_d618a471594d_49 : Rule :=
  ⟨"县级以上的各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团", "根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效", .responsible⟩
theorem rule_d618a471594d_49 (e : Evidence) :
    review check_d618a471594d_49 e = finding check_d618a471594d_49.role true ↔ e.sameCase = true ∧
    e.identity check_d618a471594d_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d618a471594d_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d618a471594d_49.office check_d618a471594d_49.remit = .yes :=
  seen_iff check_d618a471594d_49 e
example : tests check_d618a471594d_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2181731e6
原文节选
第二十七条（节选）　县级以上人民政府及其有关部门对长期在农村基层和艰苦边远地区工作的教师，在工资、职务（职称）等方面实行倾斜政策，完善津贴补贴标准。
明示公共机构与工作事项核对
-/
def check_dc5ccb12a94a_27 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "对长期在农村基层和艰苦边远地区工作的教师，在工资、职务（职称）等方面实行倾斜政策，完善津贴补贴标准", .responsible⟩
theorem rule_dc5ccb12a94a_27 (e : Evidence) :
    review check_dc5ccb12a94a_27 e = finding check_dc5ccb12a94a_27.role true ↔ e.sameCase = true ∧
    e.identity check_dc5ccb12a94a_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc5ccb12a94a_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc5ccb12a94a_27.office check_dc5ccb12a94a_27.remit = .yes :=
  seen_iff check_dc5ccb12a94a_27 e
example : tests check_dc5ccb12a94a_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第五条（节选）　县级以上人民政府其他有关部门在各自职责范围内，依法做好消防工作。
明示公共机构与工作事项核对
-/
def check_c72ecc48ed37_5 : Rule :=
  ⟨"县级以上人民政府其他有关部门", "在各自职责范围内，依法做好消防工作", .responsible⟩
theorem rule_c72ecc48ed37_5 (e : Evidence) :
    review check_c72ecc48ed37_5 e = finding check_c72ecc48ed37_5.role true ↔ e.sameCase = true ∧
    e.identity check_c72ecc48ed37_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c72ecc48ed37_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c72ecc48ed37_5.office check_c72ecc48ed37_5.remit = .yes :=
  seen_iff check_c72ecc48ed37_5 e
example : tests check_c72ecc48ed37_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
原文节选
第十二条（节选）　公安机关依照法定职权查处消防安全违法行为，公安派出所按照公安部规定开展日常消防监督检查、消防宣传教育相关工作。
明示公共机构与工作事项核对
-/
def check_c72ecc48ed37_12 : Rule :=
  ⟨"公安机关", "依照法定职权查处消防安全违法行为，公安派出所按照公安部规定开展日常消防监督检查、消防宣传教育相关工作", .responsible⟩
theorem rule_c72ecc48ed37_12 (e : Evidence) :
    review check_c72ecc48ed37_12 e = finding check_c72ecc48ed37_12.role true ↔ e.sameCase = true ∧
    e.identity check_c72ecc48ed37_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c72ecc48ed37_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c72ecc48ed37_12.office check_c72ecc48ed37_12.remit = .yes :=
  seen_iff check_c72ecc48ed37_12 e
example : tests check_c72ecc48ed37_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3
原文节选
第十条（节选）　红十字会会同民政主管部门负责指导因地制宜设置人体器官（组织）捐献人缅怀纪念设施。
明示公共机构与工作事项核对
-/
def check_bedbd3cbe742_10 : Rule :=
  ⟨"红十字会会同民政主管部门", "负责指导因地制宜设置人体器官（组织）捐献人缅怀纪念设施", .responsible⟩
theorem rule_bedbd3cbe742_10 (e : Evidence) :
    review check_bedbd3cbe742_10 e = finding check_bedbd3cbe742_10.role true ↔ e.sameCase = true ∧
    e.identity check_bedbd3cbe742_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bedbd3cbe742_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bedbd3cbe742_10.office check_bedbd3cbe742_10.remit = .yes :=
  seen_iff check_bedbd3cbe742_10 e
example : tests check_bedbd3cbe742_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd9d0b1c64
原文节选
第十八条（节选）　县级以上人民政府广播电视行政主管部门对本行政区域内广播电视安全播出突发事件应急管理工作负责。
明示公共机构与工作事项核对
-/
def check_8980488282e3_18 : Rule :=
  ⟨"县级以上人民政府广播电视行政主管部门", "对本行政区域内广播电视安全播出突发事件应急管理工作负责", .responsible⟩
theorem rule_8980488282e3_18 (e : Evidence) :
    review check_8980488282e3_18 e = finding check_8980488282e3_18.role true ↔ e.sameCase = true ∧
    e.identity check_8980488282e3_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8980488282e3_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8980488282e3_18.office check_8980488282e3_18.remit = .yes :=
  seen_iff check_8980488282e3_18 e
example : tests check_8980488282e3_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第三十五条（节选）　县级以上人民政府按照水功能区划，在水资源生态环境承载力范围内，统筹协调发展水上旅游，完善旅游服务功能和配套设施。
明示公共机构与工作事项核对
-/
def check_568236a136d9_35 : Rule :=
  ⟨"县级以上人民政府", "按照水功能区划，在水资源生态环境承载力范围内，统筹协调发展水上旅游，完善旅游服务功能和配套设施", .responsible⟩
theorem rule_568236a136d9_35 (e : Evidence) :
    review check_568236a136d9_35 e = finding check_568236a136d9_35.role true ↔ e.sameCase = true ∧
    e.identity check_568236a136d9_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_568236a136d9_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_568236a136d9_35.office check_568236a136d9_35.remit = .yes :=
  seen_iff check_568236a136d9_35 e
example : tests check_568236a136d9_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第九条（节选）　村民选举委员会履行职责，自推选产生之日起至村民委员会、村务监督委员会完成工作移交时止。
明示公共机构与工作事项核对
-/
def check_94fa0fd9c1e6_9 : Rule :=
  ⟨"村民选举委员会", "履行职责，自推选产生之日起至村民委员会、村务监督委员会完成工作移交时止", .responsible⟩
theorem rule_94fa0fd9c1e6_9 (e : Evidence) :
    review check_94fa0fd9c1e6_9 e = finding check_94fa0fd9c1e6_9.role true ↔ e.sameCase = true ∧
    e.identity check_94fa0fd9c1e6_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_94fa0fd9c1e6_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_94fa0fd9c1e6_9.office check_94fa0fd9c1e6_9.remit = .yes :=
  seen_iff check_94fa0fd9c1e6_9 e
example : tests check_94fa0fd9c1e6_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181986536cb019872f0399b1bc5
原文节选
第十条（节选）　档案主管部门负责本行政区域内突发事件档案工作的统筹协调、制度建设和监督指导。
明示公共机构与工作事项核对
-/
def check_067042761f6a_10 : Rule :=
  ⟨"档案主管部门", "负责本行政区域内突发事件档案工作的统筹协调、制度建设和监督指导", .responsible⟩
theorem rule_067042761f6a_10 (e : Evidence) :
    review check_067042761f6a_10 e = finding check_067042761f6a_10.role true ↔ e.sameCase = true ∧
    e.identity check_067042761f6a_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_067042761f6a_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_067042761f6a_10.office check_067042761f6a_10.remit = .yes :=
  seen_iff check_067042761f6a_10 e
example : tests check_067042761f6a_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第十条（节选）　县级以上人民政府鼓励和支持森林、林木、林地的经营单位和个人参加森林火灾保险。
明示公共机构与工作事项核对
-/
def check_5b45c14116b7_10 : Rule :=
  ⟨"县级以上人民政府", "鼓励和支持森林、林木、林地的经营单位和个人参加森林火灾保险", .responsible⟩
theorem rule_5b45c14116b7_10 (e : Evidence) :
    review check_5b45c14116b7_10 e = finding check_5b45c14116b7_10.role true ↔ e.sameCase = true ∧
    e.identity check_5b45c14116b7_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5b45c14116b7_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5b45c14116b7_10.office check_5b45c14116b7_10.remit = .yes :=
  seen_iff check_5b45c14116b7_10 e
example : tests check_5b45c14116b7_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba94e2b53
原文节选
第七条（节选）　县级以上人民政府根据本行政区域海上搜寻救助工作实际需要，制定海上搜寻救助应急预案。
明示公共机构与工作事项核对
-/
def check_2042e8c3318b_7 : Rule :=
  ⟨"县级以上人民政府", "根据本行政区域海上搜寻救助工作实际需要，制定海上搜寻救助应急预案", .responsible⟩
theorem rule_2042e8c3318b_7 (e : Evidence) :
    review check_2042e8c3318b_7 e = finding check_2042e8c3318b_7.role true ↔ e.sameCase = true ∧
    e.identity check_2042e8c3318b_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2042e8c3318b_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2042e8c3318b_7.office check_2042e8c3318b_7.remit = .yes :=
  seen_iff check_2042e8c3318b_7 e
example : tests check_2042e8c3318b_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074e00033866
原文节选
第三条（节选）　县级以上人民政府公安机关负责本行政区域内的特种行业治安管理工作。
明示公共机构与工作事项核对
-/
def check_a57812cb04a6_3 : Rule :=
  ⟨"县级以上人民政府公安机关", "负责本行政区域内的特种行业治安管理工作", .responsible⟩
theorem rule_a57812cb04a6_3 (e : Evidence) :
    review check_a57812cb04a6_3 e = finding check_a57812cb04a6_3.role true ↔ e.sameCase = true ∧
    e.identity check_a57812cb04a6_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a57812cb04a6_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a57812cb04a6_3.office check_a57812cb04a6_3.remit = .yes :=
  seen_iff check_a57812cb04a6_3 e
example : tests check_a57812cb04a6_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第六条（节选）　各级财政、人事、劳动与社会保障、教育、文化、广播电视、新闻出版、公安、工商等有关部门按照各自职责协助做好献血工作。
明示公共机构与工作事项核对
-/
def check_7bc53df7de51_6 : Rule :=
  ⟨"各级财政、人事、劳动与社会保障、教育、文化、广播电视、新闻出版、公安、工商等有关部门", "按照各自职责协助做好献血工作", .responsible⟩
theorem rule_7bc53df7de51_6 (e : Evidence) :
    review check_7bc53df7de51_6 e = finding check_7bc53df7de51_6.role true ↔ e.sameCase = true ∧
    e.identity check_7bc53df7de51_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7bc53df7de51_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7bc53df7de51_6.office check_7bc53df7de51_6.remit = .yes :=
  seen_iff check_7bc53df7de51_6 e
example : tests check_7bc53df7de51_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6
原文节选
第二十九条（节选）　县级以上人民政府鼓励和引导粮食加工结构优化，推广应用粮食加工新技术、新工艺、新设备，提升粮食加工能力，统筹推进粮食产业园区建设，协同发展上下游产业，引导粮食产业集聚，培育粮食产业集群。
明示公共机构与工作事项核对
-/
def check_81ffe1dcd294_29 : Rule :=
  ⟨"县级以上人民政府", "鼓励和引导粮食加工结构优化，推广应用粮食加工新技术、新工艺、新设备，提升粮食加工能力，统筹推进粮食产业园区建设，协同发展上下游产业，引导粮食产业集聚，培育粮食产业集群", .responsible⟩
theorem rule_81ffe1dcd294_29 (e : Evidence) :
    review check_81ffe1dcd294_29 e = finding check_81ffe1dcd294_29.role true ↔ e.sameCase = true ∧
    e.identity check_81ffe1dcd294_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_81ffe1dcd294_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_81ffe1dcd294_29.office check_81ffe1dcd294_29.remit = .yes :=
  seen_iff check_81ffe1dcd294_29 e
example : tests check_81ffe1dcd294_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0a3fead4a71
原文节选
第五条（节选）　县级以上人民政府卫生健康、公安、司法行政、教育、民政等部门按照人民政府有关艾滋病防治工作的职责分工，做好艾滋病防治及其监督管理工作。
明示公共机构与工作事项核对
-/
def check_6bd0c9510954_5 : Rule :=
  ⟨"县级以上人民政府卫生健康、公安、司法行政、教育、民政等部门", "按照人民政府有关艾滋病防治工作的职责分工，做好艾滋病防治及其监督管理工作", .responsible⟩
theorem rule_6bd0c9510954_5 (e : Evidence) :
    review check_6bd0c9510954_5 e = finding check_6bd0c9510954_5.role true ↔ e.sameCase = true ∧
    e.identity check_6bd0c9510954_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6bd0c9510954_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6bd0c9510954_5.office check_6bd0c9510954_5.remit = .yes :=
  seen_iff check_6bd0c9510954_5 e
example : tests check_6bd0c9510954_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第十条（节选）　移民管理机构、公安机关根据我国缔结或者参加的国际条约和有关协议、协定，按照国家要求与相关国家和地区的执法机关开展执法合作。
明示公共机构与工作事项核对
-/
def check_a3235f4120e7_10 : Rule :=
  ⟨"移民管理机构、公安机关", "根据我国缔结或者参加的国际条约和有关协议、协定，按照国家要求与相关国家和地区的执法机关开展执法合作", .responsible⟩
theorem rule_a3235f4120e7_10 (e : Evidence) :
    review check_a3235f4120e7_10 e = finding check_a3235f4120e7_10.role true ↔ e.sameCase = true ∧
    e.identity check_a3235f4120e7_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a3235f4120e7_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a3235f4120e7_10.office check_a3235f4120e7_10.remit = .yes :=
  seen_iff check_a3235f4120e7_10 e
example : tests check_a3235f4120e7_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
