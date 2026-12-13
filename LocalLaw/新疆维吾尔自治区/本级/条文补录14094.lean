import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第二十四条（节选）　县级以上档案主管部门可以依托国家档案馆，对属于国家所有的具有永久保存价值的档案分类别汇集有关目录数据，并建立本行政区域内的红色档案、重特大事件档案、民生档案等专题档案数据库。
机构身份与可选事项记录
-/
def check_0a95932082e7_24 : Rule :=
  ⟨"县级以上档案主管部门", "依托国家档案馆，对属于国家所有的具有永久保存价值的档案分类别汇集有关目录数据，并建立本行政区域内的红色档案、重特大事件档案、民生档案等专题档案数据库", .permission⟩
theorem rule_0a95932082e7_24 (e : Evidence) :
    review check_0a95932082e7_24 e = finding check_0a95932082e7_24.role true ↔ e.sameCase = true ∧
    e.identity check_0a95932082e7_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a95932082e7_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a95932082e7_24.office check_0a95932082e7_24.remit = .yes :=
  seen_iff check_0a95932082e7_24 e
example : tests check_0a95932082e7_24 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第二十五条（节选）　机关、团体、企业事业单位和其他组织应当定期对本单位保管的保管期限届满的档案进行鉴定，鉴定工作由档案部门会同相关业务部门有关人员组成鉴定小组共同开展。
机构身份与应办事项记录
-/
def check_0a95932082e7_25 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织", "定期对本单位保管的保管期限届满的档案进行鉴定，鉴定工作由档案部门会同相关业务部门有关人员组成鉴定小组共同开展", .duty⟩
theorem rule_0a95932082e7_25 (e : Evidence) :
    review check_0a95932082e7_25 e = finding check_0a95932082e7_25.role true ↔ e.sameCase = true ∧
    e.identity check_0a95932082e7_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a95932082e7_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a95932082e7_25.office check_0a95932082e7_25.remit = .yes :=
  seen_iff check_0a95932082e7_25 e
example : tests check_0a95932082e7_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第二十九条（节选）　档案馆以及其他档案保管单位应当以铸牢中华民族共同体意识为主线，开展档案研究整理、开发利用。
机构身份与应办事项记录
-/
def check_0a95932082e7_29 : Rule :=
  ⟨"档案馆以及其他档案保管单位", "以铸牢中华民族共同体意识为主线，开展档案研究整理、开发利用", .duty⟩
theorem rule_0a95932082e7_29 (e : Evidence) :
    review check_0a95932082e7_29 e = finding check_0a95932082e7_29.role true ↔ e.sameCase = true ∧
    e.identity check_0a95932082e7_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a95932082e7_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a95932082e7_29.office check_0a95932082e7_29.remit = .yes :=
  seen_iff check_0a95932082e7_29 e
example : tests check_0a95932082e7_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第三十四条（节选）　公共管理和服务机构应当加强民生服务、政务服务、社会治理等领域的档案数字资源收集和整理，推动档案数字资源共享利用。
机构身份与应办事项记录
-/
def check_0a95932082e7_34 : Rule :=
  ⟨"公共管理和服务机构", "加强民生服务、政务服务、社会治理等领域的档案数字资源收集和整理，推动档案数字资源共享利用", .duty⟩
theorem rule_0a95932082e7_34 (e : Evidence) :
    review check_0a95932082e7_34 e = finding check_0a95932082e7_34.role true ↔ e.sameCase = true ∧
    e.identity check_0a95932082e7_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a95932082e7_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a95932082e7_34.office check_0a95932082e7_34.remit = .yes :=
  seen_iff check_0a95932082e7_34 e
example : tests check_0a95932082e7_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第三十六条（节选）　国家档案馆和机关、群团组织、国有企业事业单位应当向同级档案主管部门报送本单位年度档案工作情况。
机构身份与应办事项记录
-/
def check_0a95932082e7_36 : Rule :=
  ⟨"国家档案馆和机关、群团组织、国有企业事业单位", "向同级档案主管部门报送本单位年度档案工作情况", .duty⟩
theorem rule_0a95932082e7_36 (e : Evidence) :
    review check_0a95932082e7_36 e = finding check_0a95932082e7_36.role true ↔ e.sameCase = true ∧
    e.identity check_0a95932082e7_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a95932082e7_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a95932082e7_36.office check_0a95932082e7_36.remit = .yes :=
  seen_iff check_0a95932082e7_36 e
example : tests check_0a95932082e7_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f31ce7db52e3
原文节选
第四十二条（节选）　县级以上档案主管部门可以与其他相关部门建立执法协作机制，通过信息共享、综合检查、联合执法、案件移送等方式，加强档案监督检查工作。
机构身份与可选事项记录
-/
def check_0a95932082e7_42 : Rule :=
  ⟨"县级以上档案主管部门", "与其他相关部门建立执法协作机制，通过信息共享、综合检查、联合执法、案件移送等方式，加强档案监督检查工作", .permission⟩
theorem rule_0a95932082e7_42 (e : Evidence) :
    review check_0a95932082e7_42 e = finding check_0a95932082e7_42.role true ↔ e.sameCase = true ∧
    e.identity check_0a95932082e7_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a95932082e7_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a95932082e7_42.office check_0a95932082e7_42.remit = .yes :=
  seen_iff check_0a95932082e7_42 e
example : tests check_0a95932082e7_42 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第五条（节选）　州、市（地）、县（市）人民政府水行政主管部门负责本行政区域的水土保持工作。
机构身份与职责记录
-/
def check_8e3612cdba1d_5 : Rule :=
  ⟨"州、市（地）、县（市）人民政府水行政主管部门", "本行政区域的水土保持工作", .responsible⟩
theorem rule_8e3612cdba1d_5 (e : Evidence) :
    review check_8e3612cdba1d_5 e = finding check_8e3612cdba1d_5.role true ↔ e.sameCase = true ∧
    e.identity check_8e3612cdba1d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8e3612cdba1d_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8e3612cdba1d_5.office check_8e3612cdba1d_5.remit = .yes :=
  seen_iff check_8e3612cdba1d_5 e
example : tests check_8e3612cdba1d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第六条（节选）　生产建设单位应当加强水土保持宣传教育和培训工作。
机构身份与应办事项记录
-/
def check_8e3612cdba1d_6 : Rule :=
  ⟨"生产建设单位", "加强水土保持宣传教育和培训工作", .duty⟩
theorem rule_8e3612cdba1d_6 (e : Evidence) :
    review check_8e3612cdba1d_6 e = finding check_8e3612cdba1d_6.role true ↔ e.sameCase = true ∧
    e.identity check_8e3612cdba1d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8e3612cdba1d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8e3612cdba1d_6.office check_8e3612cdba1d_6.remit = .yes :=
  seen_iff check_8e3612cdba1d_6 e
example : tests check_8e3612cdba1d_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第十四条（节选）　各级人民政府应当按照水土保持规划，采取植树种草、封育保护、轮牧禁牧、自然修复等措施，扩大林草覆盖度，涵养水源，预防和减轻水土流失。
机构身份与应办事项记录
-/
def check_8e3612cdba1d_14 : Rule :=
  ⟨"各级人民政府", "按照水土保持规划，采取植树种草、封育保护、轮牧禁牧、自然修复等措施，扩大林草覆盖度，涵养水源，预防和减轻水土流失", .duty⟩
theorem rule_8e3612cdba1d_14 (e : Evidence) :
    review check_8e3612cdba1d_14 e = finding check_8e3612cdba1d_14.role true ↔ e.sameCase = true ∧
    e.identity check_8e3612cdba1d_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8e3612cdba1d_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8e3612cdba1d_14.office check_8e3612cdba1d_14.remit = .yes :=
  seen_iff check_8e3612cdba1d_14 e
example : tests check_8e3612cdba1d_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第二十五条（节选）　县级以上人民政府应当根据水土保持规划，组织有关部门和单位因地制宜，有计划地对水土流失进行综合治理。
机构身份与应办事项记录
-/
def check_8e3612cdba1d_25 : Rule :=
  ⟨"县级以上人民政府", "根据水土保持规划，组织有关部门和单位因地制宜，有计划地对水土流失进行综合治理", .duty⟩
theorem rule_8e3612cdba1d_25 (e : Evidence) :
    review check_8e3612cdba1d_25 e = finding check_8e3612cdba1d_25.role true ↔ e.sameCase = true ∧
    e.identity check_8e3612cdba1d_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8e3612cdba1d_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8e3612cdba1d_25.office check_8e3612cdba1d_25.remit = .yes :=
  seen_iff check_8e3612cdba1d_25 e
example : tests check_8e3612cdba1d_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第二十六条（节选）　县级以上人民政府应当培育、引进和扶持与水土保持密切相关的产业，制定资金补助、项目扶持、技术培训推广等方面的优惠政策，鼓励、支持单位和个人采取承包、租赁等方式参与水土流失治理，并依法保护其合法权益。
机构身份与应办事项记录
-/
def check_8e3612cdba1d_26 : Rule :=
  ⟨"县级以上人民政府", "培育、引进和扶持与水土保持密切相关的产业，制定资金补助、项目扶持、技术培训推广等方面的优惠政策，鼓励、支持单位和个人采取承包、租赁等方式参与水土流失治理，并依法保护其合法权益", .duty⟩
theorem rule_8e3612cdba1d_26 (e : Evidence) :
    review check_8e3612cdba1d_26 e = finding check_8e3612cdba1d_26.role true ↔ e.sameCase = true ∧
    e.identity check_8e3612cdba1d_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8e3612cdba1d_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8e3612cdba1d_26.office check_8e3612cdba1d_26.remit = .yes :=
  seen_iff check_8e3612cdba1d_26 e
example : tests check_8e3612cdba1d_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第二十七条（节选）　县级以上人民政府应当多渠道筹集资金，用于水土流失防治，并根据国家有关规定，实施水土保持生态效益补偿制度。
机构身份与应办事项记录
-/
def check_8e3612cdba1d_27 : Rule :=
  ⟨"县级以上人民政府", "多渠道筹集资金，用于水土流失防治，并根据国家有关规定，实施水土保持生态效益补偿制度", .duty⟩
theorem rule_8e3612cdba1d_27 (e : Evidence) :
    review check_8e3612cdba1d_27 e = finding check_8e3612cdba1d_27.role true ↔ e.sameCase = true ∧
    e.identity check_8e3612cdba1d_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8e3612cdba1d_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8e3612cdba1d_27.office check_8e3612cdba1d_27.remit = .yes :=
  seen_iff check_8e3612cdba1d_27 e
example : tests check_8e3612cdba1d_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第三十条（节选）　县级以上人民政府水行政主管部门应当建立和完善水土保持工程运行管护制度，明确管护主体、管护任务和管护责任。
机构身份与应办事项记录
-/
def check_8e3612cdba1d_30 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "建立和完善水土保持工程运行管护制度，明确管护主体、管护任务和管护责任", .duty⟩
theorem rule_8e3612cdba1d_30 (e : Evidence) :
    review check_8e3612cdba1d_30 e = finding check_8e3612cdba1d_30.role true ↔ e.sameCase = true ∧
    e.identity check_8e3612cdba1d_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8e3612cdba1d_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8e3612cdba1d_30.office check_8e3612cdba1d_30.remit = .yes :=
  seen_iff check_8e3612cdba1d_30 e
example : tests check_8e3612cdba1d_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第四条（节选）　县级以上人民政府应当加强水利基础设施建设，将其纳入本级国民经济和社会发展计划，并采取有效措施节约和保护水资源，实现水资源的可持续利用。
机构身份与应办事项记录
-/
def check_c4b4ccb13a8e_4 : Rule :=
  ⟨"县级以上人民政府", "加强水利基础设施建设，将其纳入本级国民经济和社会发展计划，并采取有效措施节约和保护水资源，实现水资源的可持续利用", .duty⟩
theorem rule_c4b4ccb13a8e_4 (e : Evidence) :
    review check_c4b4ccb13a8e_4 e = finding check_c4b4ccb13a8e_4.role true ↔ e.sameCase = true ∧
    e.identity check_c4b4ccb13a8e_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c4b4ccb13a8e_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c4b4ccb13a8e_4.office check_c4b4ccb13a8e_4.remit = .yes :=
  seen_iff check_c4b4ccb13a8e_4 e
example : tests check_c4b4ccb13a8e_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第七条（节选）　县级以上人民政府水行政主管部门和流域管理机构应当建立水政监察制度，加强水政队伍建设，加强水事活动监督，履行法定职责，维护水事秩序。
机构身份与应办事项记录
-/
def check_c4b4ccb13a8e_7 : Rule :=
  ⟨"县级以上人民政府水行政主管部门和流域管理机构", "建立水政监察制度，加强水政队伍建设，加强水事活动监督，履行法定职责，维护水事秩序", .duty⟩
theorem rule_c4b4ccb13a8e_7 (e : Evidence) :
    review check_c4b4ccb13a8e_7 e = finding check_c4b4ccb13a8e_7.role true ↔ e.sameCase = true ∧
    e.identity check_c4b4ccb13a8e_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c4b4ccb13a8e_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c4b4ccb13a8e_7.office check_c4b4ccb13a8e_7.remit = .yes :=
  seen_iff check_c4b4ccb13a8e_7 e
example : tests check_c4b4ccb13a8e_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第十二条（节选）　县级以上人民政府应当增加投入，加强防洪、灌溉、发电、人畜饮水和生态用水等水利工程的建设。
机构身份与应办事项记录
-/
def check_c4b4ccb13a8e_12 : Rule :=
  ⟨"县级以上人民政府", "增加投入，加强防洪、灌溉、发电、人畜饮水和生态用水等水利工程的建设", .duty⟩
theorem rule_c4b4ccb13a8e_12 (e : Evidence) :
    review check_c4b4ccb13a8e_12 e = finding check_c4b4ccb13a8e_12.role true ↔ e.sameCase = true ∧
    e.identity check_c4b4ccb13a8e_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c4b4ccb13a8e_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c4b4ccb13a8e_12.office check_c4b4ccb13a8e_12.remit = .yes :=
  seen_iff check_c4b4ccb13a8e_12 e
example : tests check_c4b4ccb13a8e_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第十六条（节选）　县级以上人民政府水行政主管部门应当加强对地下水开发利用的统一规划，合理开发利用地下水。
机构身份与应办事项记录
-/
def check_c4b4ccb13a8e_16 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "加强对地下水开发利用的统一规划，合理开发利用地下水", .duty⟩
theorem rule_c4b4ccb13a8e_16 (e : Evidence) :
    review check_c4b4ccb13a8e_16 e = finding check_c4b4ccb13a8e_16.role true ↔ e.sameCase = true ∧
    e.identity check_c4b4ccb13a8e_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c4b4ccb13a8e_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c4b4ccb13a8e_16.office check_c4b4ccb13a8e_16.remit = .yes :=
  seen_iff check_c4b4ccb13a8e_16 e
example : tests check_c4b4ccb13a8e_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第二十一条（节选）　水行政主管部门或者流域管理机构应当根据河道行洪和堤防安全的需要，制定河道采砂规划，划定可采区、禁采区，规定可采期、禁采期，并予以公告。
机构身份与应办事项记录
-/
def check_c4b4ccb13a8e_21 : Rule :=
  ⟨"水行政主管部门或者流域管理机构", "根据河道行洪和堤防安全的需要，制定河道采砂规划，划定可采区、禁采区，规定可采期、禁采期，并予以公告", .duty⟩
theorem rule_c4b4ccb13a8e_21 (e : Evidence) :
    review check_c4b4ccb13a8e_21 e = finding check_c4b4ccb13a8e_21.role true ↔ e.sameCase = true ∧
    e.identity check_c4b4ccb13a8e_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c4b4ccb13a8e_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c4b4ccb13a8e_21.office check_c4b4ccb13a8e_21.remit = .yes :=
  seen_iff check_c4b4ccb13a8e_21 e
example : tests check_c4b4ccb13a8e_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第二十七条（节选）　县级以上人民政府水行政主管部门应当根据水资源供需变化、技术进步和经济社会发展水平，确定不同时期全社会节水目标，建立和完善节水制度，加强对节水工作的领导，发展节水型农业、工业和服务业，建设节水型社会。
机构身份与应办事项记录
-/
def check_c4b4ccb13a8e_27 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "根据水资源供需变化、技术进步和经济社会发展水平，确定不同时期全社会节水目标，建立和完善节水制度，加强对节水工作的领导，发展节水型农业、工业和服务业，建设节水型社会", .duty⟩
theorem rule_c4b4ccb13a8e_27 (e : Evidence) :
    review check_c4b4ccb13a8e_27 e = finding check_c4b4ccb13a8e_27.role true ↔ e.sameCase = true ∧
    e.identity check_c4b4ccb13a8e_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c4b4ccb13a8e_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c4b4ccb13a8e_27.office check_c4b4ccb13a8e_27.remit = .yes :=
  seen_iff check_c4b4ccb13a8e_27 e
example : tests check_c4b4ccb13a8e_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第二十八条（节选）　工业企业应当加强节水技术改造，淘汰落后工艺和设备，降低水的消耗，提高水的重复利用率。
机构身份与应办事项记录
-/
def check_c4b4ccb13a8e_28 : Rule :=
  ⟨"工业企业", "加强节水技术改造，淘汰落后工艺和设备，降低水的消耗，提高水的重复利用率", .duty⟩
theorem rule_c4b4ccb13a8e_28 (e : Evidence) :
    review check_c4b4ccb13a8e_28 e = finding check_c4b4ccb13a8e_28.role true ↔ e.sameCase = true ∧
    e.identity check_c4b4ccb13a8e_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c4b4ccb13a8e_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c4b4ccb13a8e_28.office check_c4b4ccb13a8e_28.remit = .yes :=
  seen_iff check_c4b4ccb13a8e_28 e
example : tests check_c4b4ccb13a8e_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第四条（节选）　县级以上人民政府自然资源主管部门负责本行政区域内测绘工作的统一监督管理。
机构身份与职责记录
-/
def check_4b95d4548d2d_4 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "本行政区域内测绘工作的统一监督管理", .responsible⟩
theorem rule_4b95d4548d2d_4 (e : Evidence) :
    review check_4b95d4548d2d_4 e = finding check_4b95d4548d2d_4.role true ↔ e.sameCase = true ∧
    e.identity check_4b95d4548d2d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4b95d4548d2d_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4b95d4548d2d_4.office check_4b95d4548d2d_4.remit = .yes :=
  seen_iff check_4b95d4548d2d_4 e
example : tests check_4b95d4548d2d_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第七条（节选）　县级以上人民政府应当将基础测绘纳入本级国民经济和社会发展年度计划。
机构身份与应办事项记录
-/
def check_4b95d4548d2d_7 : Rule :=
  ⟨"县级以上人民政府", "将基础测绘纳入本级国民经济和社会发展年度计划", .duty⟩
theorem rule_4b95d4548d2d_7 (e : Evidence) :
    review check_4b95d4548d2d_7 e = finding check_4b95d4548d2d_7.role true ↔ e.sameCase = true ∧
    e.identity check_4b95d4548d2d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4b95d4548d2d_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4b95d4548d2d_7.office check_4b95d4548d2d_7.remit = .yes :=
  seen_iff check_4b95d4548d2d_7 e
example : tests check_4b95d4548d2d_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第二十四条（节选）　测绘单位应当建立健全质量管理体系，对其测绘成果质量负责。
机构身份与应办事项记录
-/
def check_4b95d4548d2d_24 : Rule :=
  ⟨"测绘单位", "建立健全质量管理体系，对其测绘成果质量负责", .duty⟩
theorem rule_4b95d4548d2d_24 (e : Evidence) :
    review check_4b95d4548d2d_24 e = finding check_4b95d4548d2d_24.role true ↔ e.sameCase = true ∧
    e.identity check_4b95d4548d2d_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4b95d4548d2d_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4b95d4548d2d_24.office check_4b95d4548d2d_24.remit = .yes :=
  seen_iff check_4b95d4548d2d_24 e
example : tests check_4b95d4548d2d_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第二十六条（节选）　县级以上人民政府应当建立健全政府部门间地理信息资源共享机制。
机构身份与应办事项记录
-/
def check_4b95d4548d2d_26 : Rule :=
  ⟨"县级以上人民政府", "建立健全政府部门间地理信息资源共享机制", .duty⟩
theorem rule_4b95d4548d2d_26 (e : Evidence) :
    review check_4b95d4548d2d_26 e = finding check_4b95d4548d2d_26.role true ↔ e.sameCase = true ∧
    e.identity check_4b95d4548d2d_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4b95d4548d2d_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4b95d4548d2d_26.office check_4b95d4548d2d_26.remit = .yes :=
  seen_iff check_4b95d4548d2d_26 e
example : tests check_4b95d4548d2d_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第三十一条（节选）　各级人民政府应当建立健全测绘基础设施保护责任制，采取有效措施，加强测绘基础设施的保护。
机构身份与应办事项记录
-/
def check_4b95d4548d2d_31 : Rule :=
  ⟨"各级人民政府", "建立健全测绘基础设施保护责任制，采取有效措施，加强测绘基础设施的保护", .duty⟩
theorem rule_4b95d4548d2d_31 (e : Evidence) :
    review check_4b95d4548d2d_31 e = finding check_4b95d4548d2d_31.role true ↔ e.sameCase = true ∧
    e.identity check_4b95d4548d2d_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4b95d4548d2d_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4b95d4548d2d_31.office check_4b95d4548d2d_31.remit = .yes :=
  seen_iff check_4b95d4548d2d_31 e
example : tests check_4b95d4548d2d_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第三十七条（节选）　县级以上人民政府自然资源主管部门应当建立健全测绘成果质量监督检查机制，组织开展测绘成果质量监督检查，并向社会公布监督检查结果。
机构身份与应办事项记录
-/
def check_4b95d4548d2d_37 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "建立健全测绘成果质量监督检查机制，组织开展测绘成果质量监督检查，并向社会公布监督检查结果", .duty⟩
theorem rule_4b95d4548d2d_37 (e : Evidence) :
    review check_4b95d4548d2d_37 e = finding check_4b95d4548d2d_37.role true ↔ e.sameCase = true ∧
    e.identity check_4b95d4548d2d_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4b95d4548d2d_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4b95d4548d2d_37.office check_4b95d4548d2d_37.remit = .yes :=
  seen_iff check_4b95d4548d2d_37 e
example : tests check_4b95d4548d2d_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第三十八条（节选）　县级以上人民政府自然资源主管部门应当对测绘单位实行信用管理，推进行业信用体系建设，完善信用奖惩机制，依法向社会公布测绘单位信用信息。
机构身份与应办事项记录
-/
def check_4b95d4548d2d_38 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "对测绘单位实行信用管理，推进行业信用体系建设，完善信用奖惩机制，依法向社会公布测绘单位信用信息", .duty⟩
theorem rule_4b95d4548d2d_38 (e : Evidence) :
    review check_4b95d4548d2d_38 e = finding check_4b95d4548d2d_38.role true ↔ e.sameCase = true ∧
    e.identity check_4b95d4548d2d_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4b95d4548d2d_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4b95d4548d2d_38.office check_4b95d4548d2d_38.remit = .yes :=
  seen_iff check_4b95d4548d2d_38 e
example : tests check_4b95d4548d2d_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
原文节选
第三条（节选）　各级人民政府应当把渔业生产纳入国民经济和社会发展计划，保护、增殖和合理开发利用渔业资源，保护渔业生态环境，加强水产品质量安全管理，促进渔业经济可持续发展。
机构身份与应办事项记录
-/
def check_671a464ead47_3 : Rule :=
  ⟨"各级人民政府", "把渔业生产纳入国民经济和社会发展计划，保护、增殖和合理开发利用渔业资源，保护渔业生态环境，加强水产品质量安全管理，促进渔业经济可持续发展", .duty⟩
theorem rule_671a464ead47_3 (e : Evidence) :
    review check_671a464ead47_3 e = finding check_671a464ead47_3.role true ↔ e.sameCase = true ∧
    e.identity check_671a464ead47_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_671a464ead47_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_671a464ead47_3.office check_671a464ead47_3.remit = .yes :=
  seen_iff check_671a464ead47_3 e
example : tests check_671a464ead47_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
原文节选
第八条（节选）　县级以上人民政府渔业行政主管部门应当加强渔业技术推广和服务，建立和完善水产良种体系，培育、推广优良品种，发展名、特、优水产品。
机构身份与应办事项记录
-/
def check_671a464ead47_8 : Rule :=
  ⟨"县级以上人民政府渔业行政主管部门", "加强渔业技术推广和服务，建立和完善水产良种体系，培育、推广优良品种，发展名、特、优水产品", .duty⟩
theorem rule_671a464ead47_8 (e : Evidence) :
    review check_671a464ead47_8 e = finding check_671a464ead47_8.role true ↔ e.sameCase = true ∧
    e.identity check_671a464ead47_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_671a464ead47_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_671a464ead47_8.office check_671a464ead47_8.remit = .yes :=
  seen_iff check_671a464ead47_8 e
example : tests check_671a464ead47_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
原文节选
第二十一条（节选）　县级以上人民政府渔业行政主管部门应当按照水产品质量标准，组织开展无公害水产品的认证工作。
机构身份与应办事项记录
-/
def check_671a464ead47_21 : Rule :=
  ⟨"县级以上人民政府渔业行政主管部门", "按照水产品质量标准，组织开展无公害水产品的认证工作", .duty⟩
theorem rule_671a464ead47_21 (e : Evidence) :
    review check_671a464ead47_21 e = finding check_671a464ead47_21.role true ↔ e.sameCase = true ∧
    e.identity check_671a464ead47_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_671a464ead47_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_671a464ead47_21.office check_671a464ead47_21.remit = .yes :=
  seen_iff check_671a464ead47_21 e
example : tests check_671a464ead47_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第六条（节选）　县级以上人民政府煤炭行业管理部门负责本行政区域内监督管理工作。
机构身份与职责记录
-/
def check_c204dc3959b8_6 : Rule :=
  ⟨"县级以上人民政府煤炭行业管理部门", "本行政区域内监督管理工作", .responsible⟩
theorem rule_c204dc3959b8_6 (e : Evidence) :
    review check_c204dc3959b8_6 e = finding check_c204dc3959b8_6.role true ↔ e.sameCase = true ∧
    e.identity check_c204dc3959b8_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c204dc3959b8_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c204dc3959b8_6.office check_c204dc3959b8_6.remit = .yes :=
  seen_iff check_c204dc3959b8_6 e
example : tests check_c204dc3959b8_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c9cae4c6331
原文节选
第十五条（节选）　县级以上人民政府煤炭行业管理部门和有关部门应当加强对煤矿企业执行煤炭资源回采率情况的监督、检查，指导煤矿企业采用新技术、新方法，提高煤炭资源回采率。
机构身份与应办事项记录
-/
def check_c204dc3959b8_15 : Rule :=
  ⟨"县级以上人民政府煤炭行业管理部门和有关部门", "加强对煤矿企业执行煤炭资源回采率情况的监督、检查，指导煤矿企业采用新技术、新方法，提高煤炭资源回采率", .duty⟩
theorem rule_c204dc3959b8_15 (e : Evidence) :
    review check_c204dc3959b8_15 e = finding check_c204dc3959b8_15.role true ↔ e.sameCase = true ∧
    e.identity check_c204dc3959b8_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c204dc3959b8_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c204dc3959b8_15.office check_c204dc3959b8_15.remit = .yes :=
  seen_iff check_c204dc3959b8_15 e
example : tests check_c204dc3959b8_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第三十一条（节选）　县级以上人民政府林业草原主管部门应当对国家投资或者以国家投资为主的造林项目和国有林业单位造林，制定林木良种使用计划，提高林木良种使用率。
机构身份与应办事项记录
-/
def check_4d2536d2ddb1_31 : Rule :=
  ⟨"县级以上人民政府林业草原主管部门", "对国家投资或者以国家投资为主的造林项目和国有林业单位造林，制定林木良种使用计划，提高林木良种使用率", .duty⟩
theorem rule_4d2536d2ddb1_31 (e : Evidence) :
    review check_4d2536d2ddb1_31 e = finding check_4d2536d2ddb1_31.role true ↔ e.sameCase = true ∧
    e.identity check_4d2536d2ddb1_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4d2536d2ddb1_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4d2536d2ddb1_31.office check_4d2536d2ddb1_31.remit = .yes :=
  seen_iff check_4d2536d2ddb1_31 e
example : tests check_4d2536d2ddb1_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第四条（节选）　县级以上人民政府应当加强对节能工作的组织领导，建立节能工作协调机制，将节能工作纳入国民经济和社会发展规划、年度计划。
机构身份与应办事项记录
-/
def check_9c5d8ecfc70d_4 : Rule :=
  ⟨"县级以上人民政府", "加强对节能工作的组织领导，建立节能工作协调机制，将节能工作纳入国民经济和社会发展规划、年度计划", .duty⟩
theorem rule_9c5d8ecfc70d_4 (e : Evidence) :
    review check_9c5d8ecfc70d_4 e = finding check_9c5d8ecfc70d_4.role true ↔ e.sameCase = true ∧
    e.identity check_9c5d8ecfc70d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c5d8ecfc70d_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c5d8ecfc70d_4.office check_9c5d8ecfc70d_4.remit = .yes :=
  seen_iff check_9c5d8ecfc70d_4 e
example : tests check_9c5d8ecfc70d_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第九条（节选）　用能单位应当对本单位职工开展节能教育和培训。
机构身份与应办事项记录
-/
def check_9c5d8ecfc70d_9 : Rule :=
  ⟨"用能单位", "对本单位职工开展节能教育和培训", .duty⟩
theorem rule_9c5d8ecfc70d_9 (e : Evidence) :
    review check_9c5d8ecfc70d_9 e = finding check_9c5d8ecfc70d_9.role true ↔ e.sameCase = true ∧
    e.identity check_9c5d8ecfc70d_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c5d8ecfc70d_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c5d8ecfc70d_9.office check_9c5d8ecfc70d_9.remit = .yes :=
  seen_iff check_9c5d8ecfc70d_9 e
example : tests check_9c5d8ecfc70d_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第十一条（节选）　县级以上人民政府节能主管部门应当会同有关部门编制节能中长期专项规划和年度节能计划，报本级人民政府批准后实施。
机构身份与应办事项记录
-/
def check_9c5d8ecfc70d_11 : Rule :=
  ⟨"县级以上人民政府节能主管部门", "会同有关部门编制节能中长期专项规划和年度节能计划，报本级人民政府批准后实施", .duty⟩
theorem rule_9c5d8ecfc70d_11 (e : Evidence) :
    review check_9c5d8ecfc70d_11 e = finding check_9c5d8ecfc70d_11.role true ↔ e.sameCase = true ∧
    e.identity check_9c5d8ecfc70d_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c5d8ecfc70d_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c5d8ecfc70d_11.office check_9c5d8ecfc70d_11.remit = .yes :=
  seen_iff check_9c5d8ecfc70d_11 e
example : tests check_9c5d8ecfc70d_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第十八条（节选）　县级以上人民政府统计部门应当会同同级有关部门，建立健全能源统计制度，完善能源统计指标体系和统计方法，加强各产业能源消费以及主要耗能行业能源消费的分析与预测。
机构身份与应办事项记录
-/
def check_9c5d8ecfc70d_18 : Rule :=
  ⟨"县级以上人民政府统计部门", "会同同级有关部门，建立健全能源统计制度，完善能源统计指标体系和统计方法，加强各产业能源消费以及主要耗能行业能源消费的分析与预测", .duty⟩
theorem rule_9c5d8ecfc70d_18 (e : Evidence) :
    review check_9c5d8ecfc70d_18 e = finding check_9c5d8ecfc70d_18.role true ↔ e.sameCase = true ∧
    e.identity check_9c5d8ecfc70d_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c5d8ecfc70d_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c5d8ecfc70d_18.office check_9c5d8ecfc70d_18.remit = .yes :=
  seen_iff check_9c5d8ecfc70d_18 e
example : tests check_9c5d8ecfc70d_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第二十一条（节选）　县级以上人民政府节能主管部门应当会同同级统计等部门，根据用能单位年综合能源消费总量及其变化情况，确定并适时调整本行政区域内的重点用能单位名录，并向社会公布。
机构身份与应办事项记录
-/
def check_9c5d8ecfc70d_21 : Rule :=
  ⟨"县级以上人民政府节能主管部门", "会同同级统计等部门，根据用能单位年综合能源消费总量及其变化情况，确定并适时调整本行政区域内的重点用能单位名录，并向社会公布", .duty⟩
theorem rule_9c5d8ecfc70d_21 (e : Evidence) :
    review check_9c5d8ecfc70d_21 e = finding check_9c5d8ecfc70d_21.role true ↔ e.sameCase = true ∧
    e.identity check_9c5d8ecfc70d_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c5d8ecfc70d_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c5d8ecfc70d_21.office check_9c5d8ecfc70d_21.remit = .yes :=
  seen_iff check_9c5d8ecfc70d_21 e
example : tests check_9c5d8ecfc70d_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第二十三条（节选）　县级人民政府节能主管部门应当会同有关部门对重点用能单位报送的能源利用状况报告进行审查。
机构身份与应办事项记录
-/
def check_9c5d8ecfc70d_23 : Rule :=
  ⟨"县级人民政府节能主管部门", "会同有关部门对重点用能单位报送的能源利用状况报告进行审查", .duty⟩
theorem rule_9c5d8ecfc70d_23 (e : Evidence) :
    review check_9c5d8ecfc70d_23 e = finding check_9c5d8ecfc70d_23.role true ↔ e.sameCase = true ∧
    e.identity check_9c5d8ecfc70d_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c5d8ecfc70d_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c5d8ecfc70d_23.office check_9c5d8ecfc70d_23.remit = .yes :=
  seen_iff check_9c5d8ecfc70d_23 e
example : tests check_9c5d8ecfc70d_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第二十四条（节选）　节能主管部门应当向有关部门通报能源审计情况。
机构身份与应办事项记录
-/
def check_9c5d8ecfc70d_24 : Rule :=
  ⟨"节能主管部门", "向有关部门通报能源审计情况", .duty⟩
theorem rule_9c5d8ecfc70d_24 (e : Evidence) :
    review check_9c5d8ecfc70d_24 e = finding check_9c5d8ecfc70d_24.role true ↔ e.sameCase = true ∧
    e.identity check_9c5d8ecfc70d_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c5d8ecfc70d_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c5d8ecfc70d_24.office check_9c5d8ecfc70d_24.remit = .yes :=
  seen_iff check_9c5d8ecfc70d_24 e
example : tests check_9c5d8ecfc70d_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第二十六条（节选）　县级以上人民政府经济和信息化主管部门应当加强工业节能监督管理，执行行业准入标准，加快推进钢铁、有色、石油、化工、电力、煤炭、建材等主要耗能行业结构调整和节能技术改造。
机构身份与应办事项记录
-/
def check_9c5d8ecfc70d_26 : Rule :=
  ⟨"县级以上人民政府经济和信息化主管部门", "加强工业节能监督管理，执行行业准入标准，加快推进钢铁、有色、石油、化工、电力、煤炭、建材等主要耗能行业结构调整和节能技术改造", .duty⟩
theorem rule_9c5d8ecfc70d_26 (e : Evidence) :
    review check_9c5d8ecfc70d_26 e = finding check_9c5d8ecfc70d_26.role true ↔ e.sameCase = true ∧
    e.identity check_9c5d8ecfc70d_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c5d8ecfc70d_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c5d8ecfc70d_26.office check_9c5d8ecfc70d_26.remit = .yes :=
  seen_iff check_9c5d8ecfc70d_26 e
example : tests check_9c5d8ecfc70d_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第二十七条（节选）　电网企业应当按照国家和自治区节能发电调度管理规定，优先安排符合资源综合利用规定的发电机组与电网并网运行，提高吸纳风能、太阳能和水能等可再生能源电力的能力。
机构身份与应办事项记录
-/
def check_9c5d8ecfc70d_27 : Rule :=
  ⟨"电网企业", "按照国家和自治区节能发电调度管理规定，优先安排符合资源综合利用规定的发电机组与电网并网运行，提高吸纳风能、太阳能和水能等可再生能源电力的能力", .duty⟩
theorem rule_9c5d8ecfc70d_27 (e : Evidence) :
    review check_9c5d8ecfc70d_27 e = finding check_9c5d8ecfc70d_27.role true ↔ e.sameCase = true ∧
    e.identity check_9c5d8ecfc70d_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c5d8ecfc70d_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c5d8ecfc70d_27.office check_9c5d8ecfc70d_27.remit = .yes :=
  seen_iff check_9c5d8ecfc70d_27 e
example : tests check_9c5d8ecfc70d_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第二十八条（节选）　县级以上人民政府应当采取措施，对集中供热的建筑限期分步骤实行供热分户计量、按照用热量收费的制度。
机构身份与应办事项记录
-/
def check_9c5d8ecfc70d_28 : Rule :=
  ⟨"县级以上人民政府", "采取措施，对集中供热的建筑限期分步骤实行供热分户计量、按照用热量收费的制度", .duty⟩
theorem rule_9c5d8ecfc70d_28 (e : Evidence) :
    review check_9c5d8ecfc70d_28 e = finding check_9c5d8ecfc70d_28.role true ↔ e.sameCase = true ∧
    e.identity check_9c5d8ecfc70d_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c5d8ecfc70d_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c5d8ecfc70d_28.office check_9c5d8ecfc70d_28.remit = .yes :=
  seen_iff check_9c5d8ecfc70d_28 e
example : tests check_9c5d8ecfc70d_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第二十九条（节选）　县级以上人民政府住房和城乡建设主管部门应当对新建建筑和既有建筑执行建筑节能标准情况加强监督检查。
机构身份与应办事项记录
-/
def check_9c5d8ecfc70d_29 : Rule :=
  ⟨"县级以上人民政府住房和城乡建设主管部门", "对新建建筑和既有建筑执行建筑节能标准情况加强监督检查", .duty⟩
theorem rule_9c5d8ecfc70d_29 (e : Evidence) :
    review check_9c5d8ecfc70d_29 e = finding check_9c5d8ecfc70d_29.role true ↔ e.sameCase = true ∧
    e.identity check_9c5d8ecfc70d_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c5d8ecfc70d_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c5d8ecfc70d_29.office check_9c5d8ecfc70d_29.remit = .yes :=
  seen_iff check_9c5d8ecfc70d_29 e
example : tests check_9c5d8ecfc70d_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第三十条（节选）　县级以上人民政府应当优先发展公共交通，加大公共交通投入，降低公共交通消费成本，鼓励、引导公民利用公共交通、非机动交通工具出行。
机构身份与应办事项记录
-/
def check_9c5d8ecfc70d_30 : Rule :=
  ⟨"县级以上人民政府", "优先发展公共交通，加大公共交通投入，降低公共交通消费成本，鼓励、引导公民利用公共交通、非机动交通工具出行", .duty⟩
theorem rule_9c5d8ecfc70d_30 (e : Evidence) :
    review check_9c5d8ecfc70d_30 e = finding check_9c5d8ecfc70d_30.role true ↔ e.sameCase = true ∧
    e.identity check_9c5d8ecfc70d_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c5d8ecfc70d_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c5d8ecfc70d_30.office check_9c5d8ecfc70d_30.remit = .yes :=
  seen_iff check_9c5d8ecfc70d_30 e
example : tests check_9c5d8ecfc70d_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第三十三条（节选）　县级以上人民政府应当加强城市节约用电管理，推广使用节能照明产品和节能控制技术。
机构身份与应办事项记录
-/
def check_9c5d8ecfc70d_33 : Rule :=
  ⟨"县级以上人民政府", "加强城市节约用电管理，推广使用节能照明产品和节能控制技术", .duty⟩
theorem rule_9c5d8ecfc70d_33 (e : Evidence) :
    review check_9c5d8ecfc70d_33 e = finding check_9c5d8ecfc70d_33.role true ↔ e.sameCase = true ∧
    e.identity check_9c5d8ecfc70d_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c5d8ecfc70d_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c5d8ecfc70d_33.office check_9c5d8ecfc70d_33.remit = .yes :=
  seen_iff check_9c5d8ecfc70d_33 e
example : tests check_9c5d8ecfc70d_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第三十五条（节选）　县级以上人民政府应当将节能技术研发应用作为政府科技投入的重点领域，支持科研单位和企业开展节能技术应用研究，开发节能共性和关键技术，促进节能技术创新与成果转化。
机构身份与应办事项记录
-/
def check_9c5d8ecfc70d_35 : Rule :=
  ⟨"县级以上人民政府", "将节能技术研发应用作为政府科技投入的重点领域，支持科研单位和企业开展节能技术应用研究，开发节能共性和关键技术，促进节能技术创新与成果转化", .duty⟩
theorem rule_9c5d8ecfc70d_35 (e : Evidence) :
    review check_9c5d8ecfc70d_35 e = finding check_9c5d8ecfc70d_35.role true ↔ e.sameCase = true ∧
    e.identity check_9c5d8ecfc70d_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c5d8ecfc70d_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c5d8ecfc70d_35.office check_9c5d8ecfc70d_35.remit = .yes :=
  seen_iff check_9c5d8ecfc70d_35 e
example : tests check_9c5d8ecfc70d_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第三十六条（节选）　县级以上人民政府应当在项目立项审批、招投标工作中，优先支持节能产品、节能技术的推广应用。
机构身份与应办事项记录
-/
def check_9c5d8ecfc70d_36 : Rule :=
  ⟨"县级以上人民政府", "在项目立项审批、招投标工作中，优先支持节能产品、节能技术的推广应用", .duty⟩
theorem rule_9c5d8ecfc70d_36 (e : Evidence) :
    review check_9c5d8ecfc70d_36 e = finding check_9c5d8ecfc70d_36.role true ↔ e.sameCase = true ∧
    e.identity check_9c5d8ecfc70d_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c5d8ecfc70d_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c5d8ecfc70d_36.office check_9c5d8ecfc70d_36.remit = .yes :=
  seen_iff check_9c5d8ecfc70d_36 e
example : tests check_9c5d8ecfc70d_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第四十条（节选）　县级以上人民政府应当实行有利于节能的价格政策，引导、鼓励用能单位和个人节能。
机构身份与应办事项记录
-/
def check_9c5d8ecfc70d_40 : Rule :=
  ⟨"县级以上人民政府", "实行有利于节能的价格政策，引导、鼓励用能单位和个人节能", .duty⟩
theorem rule_9c5d8ecfc70d_40 (e : Evidence) :
    review check_9c5d8ecfc70d_40 e = finding check_9c5d8ecfc70d_40.role true ↔ e.sameCase = true ∧
    e.identity check_9c5d8ecfc70d_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9c5d8ecfc70d_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9c5d8ecfc70d_40.office check_9c5d8ecfc70d_40.remit = .yes :=
  seen_iff check_9c5d8ecfc70d_40 e
example : tests check_9c5d8ecfc70d_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第六条（节选）　县级以上人民政府负责妇女儿童工作的机构，定期研究家庭教育相关问题，组织、协调、指导、督促有关部门和单位做好家庭教育工作。
机构身份与职责记录
-/
def check_fc88c3d63b66_6 : Rule :=
  ⟨"县级以上人民政府", "妇女儿童工作的机构，定期研究家庭教育相关问题，组织、协调、指导、督促有关部门和单位做好家庭教育工作", .responsible⟩
theorem rule_fc88c3d63b66_6 (e : Evidence) :
    review check_fc88c3d63b66_6 e = finding check_fc88c3d63b66_6.role true ↔ e.sameCase = true ∧
    e.identity check_fc88c3d63b66_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fc88c3d63b66_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fc88c3d63b66_6.office check_fc88c3d63b66_6.remit = .yes :=
  seen_iff check_fc88c3d63b66_6 e
example : tests check_fc88c3d63b66_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第十四条（节选）　人民法院、人民检察院应当发挥职能作用，配合同级人民政府及其有关部门和单位建立常态化家庭教育工作联动机制，推进法治副校长实职化履职，通过以案说法、典型案例发布等方式，共同做好家庭教育工作。
机构身份与应办事项记录
-/
def check_fc88c3d63b66_14 : Rule :=
  ⟨"人民法院、人民检察院", "发挥职能作用，配合同级人民政府及其有关部门和单位建立常态化家庭教育工作联动机制，推进法治副校长实职化履职，通过以案说法、典型案例发布等方式，共同做好家庭教育工作", .duty⟩
theorem rule_fc88c3d63b66_14 (e : Evidence) :
    review check_fc88c3d63b66_14 e = finding check_fc88c3d63b66_14.role true ↔ e.sameCase = true ∧
    e.identity check_fc88c3d63b66_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fc88c3d63b66_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fc88c3d63b66_14.office check_fc88c3d63b66_14.remit = .yes :=
  seen_iff check_fc88c3d63b66_14 e
example : tests check_fc88c3d63b66_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a158eade396653
原文节选
第二十四条（节选）　教育、民政、妇女联合会、残疾人联合会、关心下一代工作委员会等部门和单位应当根据具体情况，为留守未成年人和困境未成年人的父母或者其他监护人实施家庭教育提供有针对性的指导服务，帮助其了解相关支持政策、获取有关社会公共服务，引导其关注未成年人身心健康状况，加强亲情关爱。
机构身份与应办事项记录
-/
def check_fc88c3d63b66_24 : Rule :=
  ⟨"教育、民政、妇女联合会、残疾人联合会、关心下一代工作委员会等部门和单位", "根据具体情况，为留守未成年人和困境未成年人的父母或者其他监护人实施家庭教育提供有针对性的指导服务，帮助其了解相关支持政策、获取有关社会公共服务，引导其关注未成年人身心健康状况，加强亲情关爱", .duty⟩
theorem rule_fc88c3d63b66_24 (e : Evidence) :
    review check_fc88c3d63b66_24 e = finding check_fc88c3d63b66_24.role true ↔ e.sameCase = true ∧
    e.identity check_fc88c3d63b66_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fc88c3d63b66_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fc88c3d63b66_24.office check_fc88c3d63b66_24.remit = .yes :=
  seen_iff check_fc88c3d63b66_24 e
example : tests check_fc88c3d63b66_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第八条（节选）　县级以上人民政府应当建立平安建设规划发展、社会共建、财政保障、考核评价等工作机制，并将平安建设专项经费列入本级财政预算，确保平安建设有序推进。
机构身份与应办事项记录
-/
def check_3daff42bd4b6_8 : Rule :=
  ⟨"县级以上人民政府", "建立平安建设规划发展、社会共建、财政保障、考核评价等工作机制，并将平安建设专项经费列入本级财政预算，确保平安建设有序推进", .duty⟩
theorem rule_3daff42bd4b6_8 (e : Evidence) :
    review check_3daff42bd4b6_8 e = finding check_3daff42bd4b6_8.role true ↔ e.sameCase = true ∧
    e.identity check_3daff42bd4b6_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3daff42bd4b6_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3daff42bd4b6_8.office check_3daff42bd4b6_8.remit = .yes :=
  seen_iff check_3daff42bd4b6_8 e
example : tests check_3daff42bd4b6_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第十条（节选）　平安建设组织协调机构应当配备专人负责日常工作。
机构身份与应办事项记录
-/
def check_3daff42bd4b6_10 : Rule :=
  ⟨"平安建设组织协调机构", "配备专人负责日常工作", .duty⟩
theorem rule_3daff42bd4b6_10 (e : Evidence) :
    review check_3daff42bd4b6_10 e = finding check_3daff42bd4b6_10.role true ↔ e.sameCase = true ∧
    e.identity check_3daff42bd4b6_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3daff42bd4b6_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3daff42bd4b6_10.office check_3daff42bd4b6_10.remit = .yes :=
  seen_iff check_3daff42bd4b6_10 e
example : tests check_3daff42bd4b6_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第二十一条（节选）　平安建设组织协调机构应当会同有关部门制定矛盾纠纷化解专项治理工作方案，开展矛盾纠纷排查和专项治理。
机构身份与应办事项记录
-/
def check_3daff42bd4b6_21 : Rule :=
  ⟨"平安建设组织协调机构", "会同有关部门制定矛盾纠纷化解专项治理工作方案，开展矛盾纠纷排查和专项治理", .duty⟩
theorem rule_3daff42bd4b6_21 (e : Evidence) :
    review check_3daff42bd4b6_21 e = finding check_3daff42bd4b6_21.role true ↔ e.sameCase = true ∧
    e.identity check_3daff42bd4b6_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3daff42bd4b6_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3daff42bd4b6_21.office check_3daff42bd4b6_21.remit = .yes :=
  seen_iff check_3daff42bd4b6_21 e
example : tests check_3daff42bd4b6_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第三十一条（节选）　各级人民政府及有关部门和单位应当做好群众工作，创新依靠群众、发动群众、服务群众的制度机制，拓宽群众参与社会治理的渠道，扎实做好各族群众的思想引导、民族团结、关心关爱、帮扶救助、法治宣传等工作，为群众发展生产、安居乐业提供稳定的社会环境。
机构身份与应办事项记录
-/
def check_3daff42bd4b6_31 : Rule :=
  ⟨"各级人民政府及有关部门和单位", "做好群众工作，创新依靠群众、发动群众、服务群众的制度机制，拓宽群众参与社会治理的渠道，扎实做好各族群众的思想引导、民族团结、关心关爱、帮扶救助、法治宣传等工作，为群众发展生产、安居乐业提供稳定的社会环境", .duty⟩
theorem rule_3daff42bd4b6_31 (e : Evidence) :
    review check_3daff42bd4b6_31 e = finding check_3daff42bd4b6_31.role true ↔ e.sameCase = true ∧
    e.identity check_3daff42bd4b6_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3daff42bd4b6_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3daff42bd4b6_31.office check_3daff42bd4b6_31.remit = .yes :=
  seen_iff check_3daff42bd4b6_31 e
example : tests check_3daff42bd4b6_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第三十八条（节选）　村民委员会、居民委员会应当协助乡镇人民政府、街道办事处（片区管委会）开展平安建设工作。
机构身份与应办事项记录
-/
def check_3daff42bd4b6_38 : Rule :=
  ⟨"村民委员会、居民委员会", "协助乡镇人民政府、街道办事处（片区管委会）开展平安建设工作", .duty⟩
theorem rule_3daff42bd4b6_38 (e : Evidence) :
    review check_3daff42bd4b6_38 e = finding check_3daff42bd4b6_38.role true ↔ e.sameCase = true ∧
    e.identity check_3daff42bd4b6_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3daff42bd4b6_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3daff42bd4b6_38.office check_3daff42bd4b6_38.remit = .yes :=
  seen_iff check_3daff42bd4b6_38 e
example : tests check_3daff42bd4b6_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第四十一条（节选）　各级平安建设组织协调机构和有关部门应当建立志愿服务组织和志愿者参与平安建设工作的机制和渠道，加强对志愿人员的组织、指导、培训，为志愿服务提供便利。
机构身份与应办事项记录
-/
def check_3daff42bd4b6_41 : Rule :=
  ⟨"各级平安建设组织协调机构和有关部门", "建立志愿服务组织和志愿者参与平安建设工作的机制和渠道，加强对志愿人员的组织、指导、培训，为志愿服务提供便利", .duty⟩
theorem rule_3daff42bd4b6_41 (e : Evidence) :
    review check_3daff42bd4b6_41 e = finding check_3daff42bd4b6_41.role true ↔ e.sameCase = true ∧
    e.identity check_3daff42bd4b6_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3daff42bd4b6_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3daff42bd4b6_41.office check_3daff42bd4b6_41.remit = .yes :=
  seen_iff check_3daff42bd4b6_41 e
example : tests check_3daff42bd4b6_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第五条（节选）　各级人民政府应当采取措施，积极扶持自治区建筑业的发展。
机构身份与应办事项记录
-/
def check_3ed6fe051900_5 : Rule :=
  ⟨"各级人民政府", "采取措施，积极扶持自治区建筑业的发展", .duty⟩
theorem rule_3ed6fe051900_5 (e : Evidence) :
    review check_3ed6fe051900_5 e = finding check_3ed6fe051900_5.role true ↔ e.sameCase = true ∧
    e.identity check_3ed6fe051900_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3ed6fe051900_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3ed6fe051900_5.office check_3ed6fe051900_5.remit = .yes :=
  seen_iff check_3ed6fe051900_5 e
example : tests check_3ed6fe051900_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第三十一条（节选）　建筑工程承包单位应当完善内部质量保证体系，严格按照工程技术标准、规范和施工组织设计进行施工，确保工程质量和施工安全。
机构身份与应办事项记录
-/
def check_3ed6fe051900_31 : Rule :=
  ⟨"建筑工程承包单位", "完善内部质量保证体系，严格按照工程技术标准、规范和施工组织设计进行施工，确保工程质量和施工安全", .duty⟩
theorem rule_3ed6fe051900_31 (e : Evidence) :
    review check_3ed6fe051900_31 e = finding check_3ed6fe051900_31.role true ↔ e.sameCase = true ∧
    e.identity check_3ed6fe051900_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3ed6fe051900_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3ed6fe051900_31.office check_3ed6fe051900_31.remit = .yes :=
  seen_iff check_3ed6fe051900_31 e
example : tests check_3ed6fe051900_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第三十二条（节选）　建材产品的生产、供应单位应当提供合格产品，并对产品的质量负责。
机构身份与应办事项记录
-/
def check_3ed6fe051900_32 : Rule :=
  ⟨"建材产品的生产、供应单位", "提供合格产品，并对产品的质量负责", .duty⟩
theorem rule_3ed6fe051900_32 (e : Evidence) :
    review check_3ed6fe051900_32 e = finding check_3ed6fe051900_32.role true ↔ e.sameCase = true ∧
    e.identity check_3ed6fe051900_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3ed6fe051900_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3ed6fe051900_32.office check_3ed6fe051900_32.remit = .yes :=
  seen_iff check_3ed6fe051900_32 e
example : tests check_3ed6fe051900_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第四十条（节选）　建设行政主管部门和有关部门应当建立建筑工程质量投诉制度，对用户的质量投诉及时予以处理，维护用户的合法权益。
机构身份与应办事项记录
-/
def check_3ed6fe051900_40 : Rule :=
  ⟨"建设行政主管部门和有关部门", "建立建筑工程质量投诉制度，对用户的质量投诉及时予以处理，维护用户的合法权益", .duty⟩
theorem rule_3ed6fe051900_40 (e : Evidence) :
    review check_3ed6fe051900_40 e = finding check_3ed6fe051900_40.role true ↔ e.sameCase = true ∧
    e.identity check_3ed6fe051900_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3ed6fe051900_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3ed6fe051900_40.office check_3ed6fe051900_40.remit = .yes :=
  seen_iff check_3ed6fe051900_40 e
example : tests check_3ed6fe051900_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第四条（节选）　县级以上人民政府应当将数据发展和管理纳入国民经济和社会发展规划，统筹安排资金支持数据领域发展和建设，协调解决数据工作中的重大问题。
机构身份与应办事项记录
-/
def check_2f1dadf24251_4 : Rule :=
  ⟨"县级以上人民政府", "将数据发展和管理纳入国民经济和社会发展规划，统筹安排资金支持数据领域发展和建设，协调解决数据工作中的重大问题", .duty⟩
theorem rule_2f1dadf24251_4 (e : Evidence) :
    review check_2f1dadf24251_4 e = finding check_2f1dadf24251_4.role true ↔ e.sameCase = true ∧
    e.identity check_2f1dadf24251_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f1dadf24251_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f1dadf24251_4.office check_2f1dadf24251_4.remit = .yes :=
  seen_iff check_2f1dadf24251_4 e
example : tests check_2f1dadf24251_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第八条（节选）　数据行业组织应当建立健全行业规范，加强行业自律，引导从业者依法开展数据相关活动，主动接受相关行业主管部门的指导、监督，促进行业健康发展。
机构身份与应办事项记录
-/
def check_2f1dadf24251_8 : Rule :=
  ⟨"数据行业组织", "建立健全行业规范，加强行业自律，引导从业者依法开展数据相关活动，主动接受相关行业主管部门的指导、监督，促进行业健康发展", .duty⟩
theorem rule_2f1dadf24251_8 (e : Evidence) :
    review check_2f1dadf24251_8 e = finding check_2f1dadf24251_8.role true ↔ e.sameCase = true ∧
    e.identity check_2f1dadf24251_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f1dadf24251_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f1dadf24251_8.office check_2f1dadf24251_8.remit = .yes :=
  seen_iff check_2f1dadf24251_8 e
example : tests check_2f1dadf24251_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第十条（节选）　县级以上人民政府应当加强数字人才队伍建设，完善人才引进、培育、评价、激励机制。
机构身份与应办事项记录
-/
def check_2f1dadf24251_10 : Rule :=
  ⟨"县级以上人民政府", "加强数字人才队伍建设，完善人才引进、培育、评价、激励机制", .duty⟩
theorem rule_2f1dadf24251_10 (e : Evidence) :
    review check_2f1dadf24251_10 e = finding check_2f1dadf24251_10.role true ↔ e.sameCase = true ∧
    e.identity check_2f1dadf24251_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f1dadf24251_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f1dadf24251_10.office check_2f1dadf24251_10.remit = .yes :=
  seen_iff check_2f1dadf24251_10 e
example : tests check_2f1dadf24251_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第十三条（节选）　县级以上人民政府及有关部门应当加强数据相关技术知识、法律知识的宣传、教育、培训，提高全社会数据认知和应用水平，提升全民数字素养和数字技能。
机构身份与应办事项记录
-/
def check_2f1dadf24251_13 : Rule :=
  ⟨"县级以上人民政府及有关部门", "加强数据相关技术知识、法律知识的宣传、教育、培训，提高全社会数据认知和应用水平，提升全民数字素养和数字技能", .duty⟩
theorem rule_2f1dadf24251_13 (e : Evidence) :
    review check_2f1dadf24251_13 e = finding check_2f1dadf24251_13.role true ↔ e.sameCase = true ∧
    e.identity check_2f1dadf24251_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f1dadf24251_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f1dadf24251_13.office check_2f1dadf24251_13.remit = .yes :=
  seen_iff check_2f1dadf24251_13 e
example : tests check_2f1dadf24251_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第十四条（节选）　县级以上人民政府应当统筹数据基础设施建设工作，推进传统基础设施的数字化改造，促进数据基础设施互联互通、共建共享和集约利用，推动构建政府社会协同投资、科技产业协同创新、经济社会融合发展的数据基础设施体系。
机构身份与应办事项记录
-/
def check_2f1dadf24251_14 : Rule :=
  ⟨"县级以上人民政府", "统筹数据基础设施建设工作，推进传统基础设施的数字化改造，促进数据基础设施互联互通、共建共享和集约利用，推动构建政府社会协同投资、科技产业协同创新、经济社会融合发展的数据基础设施体系", .duty⟩
theorem rule_2f1dadf24251_14 (e : Evidence) :
    review check_2f1dadf24251_14 e = finding check_2f1dadf24251_14.role true ↔ e.sameCase = true ∧
    e.identity check_2f1dadf24251_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f1dadf24251_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f1dadf24251_14.office check_2f1dadf24251_14.remit = .yes :=
  seen_iff check_2f1dadf24251_14 e
example : tests check_2f1dadf24251_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第二十三条（节选）　公共管理和服务机构应当按照一项数据有且只有一个法定数源部门的原则，依照法定权限、范围、程序和标准规范收集公共数据。
机构身份与应办事项记录
-/
def check_2f1dadf24251_23 : Rule :=
  ⟨"公共管理和服务机构", "按照一项数据有且只有一个法定数源部门的原则，依照法定权限、范围、程序和标准规范收集公共数据", .duty⟩
theorem rule_2f1dadf24251_23 (e : Evidence) :
    review check_2f1dadf24251_23 e = finding check_2f1dadf24251_23.role true ↔ e.sameCase = true ∧
    e.identity check_2f1dadf24251_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f1dadf24251_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f1dadf24251_23.office check_2f1dadf24251_23.remit = .yes :=
  seen_iff check_2f1dadf24251_23 e
example : tests check_2f1dadf24251_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第二十七条（节选）　公共管理和服务机构应当建立健全数据质量管控体系，加强数据质量全流程监督检查，实现问题数据可追溯、可定责，保证数据质量管控及时、准确、完整。
机构身份与应办事项记录
-/
def check_2f1dadf24251_27 : Rule :=
  ⟨"公共管理和服务机构", "建立健全数据质量管控体系，加强数据质量全流程监督检查，实现问题数据可追溯、可定责，保证数据质量管控及时、准确、完整", .duty⟩
theorem rule_2f1dadf24251_27 (e : Evidence) :
    review check_2f1dadf24251_27 e = finding check_2f1dadf24251_27.role true ↔ e.sameCase = true ∧
    e.identity check_2f1dadf24251_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f1dadf24251_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f1dadf24251_27.office check_2f1dadf24251_27.remit = .yes :=
  seen_iff check_2f1dadf24251_27 e
example : tests check_2f1dadf24251_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第三十二条（节选）　县级以上人民政府数据主管部门应当会同有关部门，按照国家规定深化数据要素市场化配置改革，培育公平、开放、有序、诚信的数据要素市场，规范数据交易，促进数据要素依法有序流通。
机构身份与应办事项记录
-/
def check_2f1dadf24251_32 : Rule :=
  ⟨"县级以上人民政府数据主管部门", "会同有关部门，按照国家规定深化数据要素市场化配置改革，培育公平、开放、有序、诚信的数据要素市场，规范数据交易，促进数据要素依法有序流通", .duty⟩
theorem rule_2f1dadf24251_32 (e : Evidence) :
    review check_2f1dadf24251_32 e = finding check_2f1dadf24251_32.role true ↔ e.sameCase = true ∧
    e.identity check_2f1dadf24251_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f1dadf24251_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f1dadf24251_32.office check_2f1dadf24251_32.remit = .yes :=
  seen_iff check_2f1dadf24251_32 e
example : tests check_2f1dadf24251_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第四十六条（节选）　县级以上人民政府应当根据当地产业基础和资源禀赋，制定数据产业发展相关规划、方案和政策措施，培育发展数据汇聚处理、流通交易、安全治理等相关产业，建设数据产业集聚区，推动构建数据产业生态体系。
机构身份与应办事项记录
-/
def check_2f1dadf24251_46 : Rule :=
  ⟨"县级以上人民政府", "根据当地产业基础和资源禀赋，制定数据产业发展相关规划、方案和政策措施，培育发展数据汇聚处理、流通交易、安全治理等相关产业，建设数据产业集聚区，推动构建数据产业生态体系", .duty⟩
theorem rule_2f1dadf24251_46 (e : Evidence) :
    review check_2f1dadf24251_46 e = finding check_2f1dadf24251_46.role true ↔ e.sameCase = true ∧
    e.identity check_2f1dadf24251_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f1dadf24251_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f1dadf24251_46.office check_2f1dadf24251_46.remit = .yes :=
  seen_iff check_2f1dadf24251_46 e
example : tests check_2f1dadf24251_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第四十八条（节选）　县级以上人民政府及有关部门应当培育数据相关专业服务机构，提供数据集成、数据经纪、合规认证、安全审计、数据公证、数据保险、数据托管、质量评估、资产评估、风险评估、人才培训、争议仲裁等服务。
机构身份与应办事项记录
-/
def check_2f1dadf24251_48 : Rule :=
  ⟨"县级以上人民政府及有关部门", "培育数据相关专业服务机构，提供数据集成、数据经纪、合规认证、安全审计、数据公证、数据保险、数据托管、质量评估、资产评估、风险评估、人才培训、争议仲裁等服务", .duty⟩
theorem rule_2f1dadf24251_48 (e : Evidence) :
    review check_2f1dadf24251_48 e = finding check_2f1dadf24251_48.role true ↔ e.sameCase = true ∧
    e.identity check_2f1dadf24251_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f1dadf24251_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f1dadf24251_48.office check_2f1dadf24251_48.remit = .yes :=
  seen_iff check_2f1dadf24251_48 e
example : tests check_2f1dadf24251_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第五十条（节选）　县级以上人民政府及有关部门应当加强数字政府建设，发挥自治区公共数据平台支撑作用，推动数据赋能治理数字化转型，推进政务服务模式创新与数字技术应用融合，实现政务服务一网通办，提升政务服务标准化、规范化、便利化水平。
机构身份与应办事项记录
-/
def check_2f1dadf24251_50 : Rule :=
  ⟨"县级以上人民政府及有关部门", "加强数字政府建设，发挥自治区公共数据平台支撑作用，推动数据赋能治理数字化转型，推进政务服务模式创新与数字技术应用融合，实现政务服务一网通办，提升政务服务标准化、规范化、便利化水平", .duty⟩
theorem rule_2f1dadf24251_50 (e : Evidence) :
    review check_2f1dadf24251_50 e = finding check_2f1dadf24251_50.role true ↔ e.sameCase = true ∧
    e.identity check_2f1dadf24251_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f1dadf24251_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f1dadf24251_50.office check_2f1dadf24251_50.remit = .yes :=
  seen_iff check_2f1dadf24251_50 e
example : tests check_2f1dadf24251_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第五十一条（节选）　县级以上人民政府及有关部门应当促进数字经济创新发展，推进数字产业化和产业数字化，支持传统产业转型升级，催生新产业、新业态、新模式。
机构身份与应办事项记录
-/
def check_2f1dadf24251_51 : Rule :=
  ⟨"县级以上人民政府及有关部门", "促进数字经济创新发展，推进数字产业化和产业数字化，支持传统产业转型升级，催生新产业、新业态、新模式", .duty⟩
theorem rule_2f1dadf24251_51 (e : Evidence) :
    review check_2f1dadf24251_51 e = finding check_2f1dadf24251_51.role true ↔ e.sameCase = true ∧
    e.identity check_2f1dadf24251_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f1dadf24251_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f1dadf24251_51.office check_2f1dadf24251_51.remit = .yes :=
  seen_iff check_2f1dadf24251_51 e
example : tests check_2f1dadf24251_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第五十三条（节选）　县级以上人民政府及有关部门应当加强数字文化服务，促进数字技术在铸牢中华民族共同体意识、文物和文化遗产保护等领域的应用，通过数据赋能促进发展新型文化企业、文化业态、文化消费模式。
机构身份与应办事项记录
-/
def check_2f1dadf24251_53 : Rule :=
  ⟨"县级以上人民政府及有关部门", "加强数字文化服务，促进数字技术在铸牢中华民族共同体意识、文物和文化遗产保护等领域的应用，通过数据赋能促进发展新型文化企业、文化业态、文化消费模式", .duty⟩
theorem rule_2f1dadf24251_53 (e : Evidence) :
    review check_2f1dadf24251_53 e = finding check_2f1dadf24251_53.role true ↔ e.sameCase = true ∧
    e.identity check_2f1dadf24251_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f1dadf24251_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f1dadf24251_53.office check_2f1dadf24251_53.remit = .yes :=
  seen_iff check_2f1dadf24251_53 e
example : tests check_2f1dadf24251_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第五十五条（节选）　县级以上人民政府及有关部门应当创新监管理念和方式，建立健全鼓励创新、包容创新的容错纠错机制，对数据领域的新技术、新产业、新业态、新模式实行包容审慎监管。
机构身份与应办事项记录
-/
def check_2f1dadf24251_55 : Rule :=
  ⟨"县级以上人民政府及有关部门", "创新监管理念和方式，建立健全鼓励创新、包容创新的容错纠错机制，对数据领域的新技术、新产业、新业态、新模式实行包容审慎监管", .duty⟩
theorem rule_2f1dadf24251_55 (e : Evidence) :
    review check_2f1dadf24251_55 e = finding check_2f1dadf24251_55.role true ↔ e.sameCase = true ∧
    e.identity check_2f1dadf24251_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f1dadf24251_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f1dadf24251_55.office check_2f1dadf24251_55.remit = .yes :=
  seen_iff check_2f1dadf24251_55 e
example : tests check_2f1dadf24251_55 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第六条（节选）　县级以上人民政府应当把旅游业发展纳入国民经济和社会发展规划，制定促进旅游业高质量发展的政策措施，加大旅游业的投入、扶持，并将促进旅游业发展工作纳入政府目标考核体系。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_6 : Rule :=
  ⟨"县级以上人民政府", "把旅游业发展纳入国民经济和社会发展规划，制定促进旅游业高质量发展的政策措施，加大旅游业的投入、扶持，并将促进旅游业发展工作纳入政府目标考核体系", .duty⟩
theorem rule_75d03c0d81c4_6 (e : Evidence) :
    review check_75d03c0d81c4_6 e = finding check_75d03c0d81c4_6.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_6.office check_75d03c0d81c4_6.remit = .yes :=
  seen_iff check_75d03c0d81c4_6 e
example : tests check_75d03c0d81c4_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第八条（节选）　各级人民政府和有关部门应当加强文明旅游宣传教育，引导旅游者安全、文明、环保旅游，鼓励旅游经营者开发和经营低碳、绿色、环保旅游产品。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_8 : Rule :=
  ⟨"各级人民政府和有关部门", "加强文明旅游宣传教育，引导旅游者安全、文明、环保旅游，鼓励旅游经营者开发和经营低碳、绿色、环保旅游产品", .duty⟩
theorem rule_75d03c0d81c4_8 (e : Evidence) :
    review check_75d03c0d81c4_8 e = finding check_75d03c0d81c4_8.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_8.office check_75d03c0d81c4_8.remit = .yes :=
  seen_iff check_75d03c0d81c4_8 e
example : tests check_75d03c0d81c4_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第九条（节选）　旅游行业协会应当依法维护会员的合法权益，加强行业自律和公益服务，反映行业合理诉求,为会员提供市场拓展、产品推介、交流合作、信息共享、行业培训等服务。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_9 : Rule :=
  ⟨"旅游行业协会", "依法维护会员的合法权益，加强行业自律和公益服务，反映行业合理诉求,为会员提供市场拓展、产品推介、交流合作、信息共享、行业培训等服务", .duty⟩
theorem rule_75d03c0d81c4_9 (e : Evidence) :
    review check_75d03c0d81c4_9 e = finding check_75d03c0d81c4_9.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_9.office check_75d03c0d81c4_9.remit = .yes :=
  seen_iff check_75d03c0d81c4_9 e
example : tests check_75d03c0d81c4_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第十条（节选）　县级以上人民政府应当对促进旅游业发展作出突出贡献的单位和个人，给予表彰和奖励。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_10 : Rule :=
  ⟨"县级以上人民政府", "对促进旅游业发展作出突出贡献的单位和个人，给予表彰和奖励", .duty⟩
theorem rule_75d03c0d81c4_10 (e : Evidence) :
    review check_75d03c0d81c4_10 e = finding check_75d03c0d81c4_10.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_10.office check_75d03c0d81c4_10.remit = .yes :=
  seen_iff check_75d03c0d81c4_10 e
example : tests check_75d03c0d81c4_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第十四条（节选）　县级以上人民政府文化和旅游主管部门可以根据文化和旅游发展规划，编制旅游专项规划，报本级人民政府批准后实施。
机构身份与可选事项记录
-/
def check_75d03c0d81c4_14 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", "根据文化和旅游发展规划，编制旅游专项规划，报本级人民政府批准后实施", .permission⟩
theorem rule_75d03c0d81c4_14 (e : Evidence) :
    review check_75d03c0d81c4_14 e = finding check_75d03c0d81c4_14.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_14.office check_75d03c0d81c4_14.remit = .yes :=
  seen_iff check_75d03c0d81c4_14 e
example : tests check_75d03c0d81c4_14 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第十八条（节选）　县级以上人民政府应当加强区域旅游协同发展。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_18 : Rule :=
  ⟨"县级以上人民政府", "加强区域旅游协同发展", .duty⟩
theorem rule_75d03c0d81c4_18 (e : Evidence) :
    review check_75d03c0d81c4_18 e = finding check_75d03c0d81c4_18.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_18.office check_75d03c0d81c4_18.remit = .yes :=
  seen_iff check_75d03c0d81c4_18 e
example : tests check_75d03c0d81c4_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第二十二条（节选）　县级以上人民政府可以引导设立旅游产业投资基金，建立旅游产业孵化平台，支持社会资本投资旅游业及基础设施建设，支持旅游企业发展。
机构身份与可选事项记录
-/
def check_75d03c0d81c4_22 : Rule :=
  ⟨"县级以上人民政府", "引导设立旅游产业投资基金，建立旅游产业孵化平台，支持社会资本投资旅游业及基础设施建设，支持旅游企业发展", .permission⟩
theorem rule_75d03c0d81c4_22 (e : Evidence) :
    review check_75d03c0d81c4_22 e = finding check_75d03c0d81c4_22.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_22.office check_75d03c0d81c4_22.remit = .yes :=
  seen_iff check_75d03c0d81c4_22 e
example : tests check_75d03c0d81c4_22 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第二十四条（节选）　县级以上人民政府应当依法统筹安排旅游发展用地，优先保障旅游重点项目、旅游交通基础设施建设和乡村旅游扶贫项目用地。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_24 : Rule :=
  ⟨"县级以上人民政府", "依法统筹安排旅游发展用地，优先保障旅游重点项目、旅游交通基础设施建设和乡村旅游扶贫项目用地", .duty⟩
theorem rule_75d03c0d81c4_24 (e : Evidence) :
    review check_75d03c0d81c4_24 e = finding check_75d03c0d81c4_24.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_24.office check_75d03c0d81c4_24.remit = .yes :=
  seen_iff check_75d03c0d81c4_24 e
example : tests check_75d03c0d81c4_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第二十五条（节选）　县级以上人民政府应当将符合文化和旅游发展规划要求的重大旅游项目、重要旅游基础设施和公共服务设施优先列为重大产业推进项目、重点工程建设项目。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_25 : Rule :=
  ⟨"县级以上人民政府", "将符合文化和旅游发展规划要求的重大旅游项目、重要旅游基础设施和公共服务设施优先列为重大产业推进项目、重点工程建设项目", .duty⟩
theorem rule_75d03c0d81c4_25 (e : Evidence) :
    review check_75d03c0d81c4_25 e = finding check_75d03c0d81c4_25.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_25.office check_75d03c0d81c4_25.remit = .yes :=
  seen_iff check_75d03c0d81c4_25 e
example : tests check_75d03c0d81c4_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第二十七条（节选）　县级以上人民政府应当引导金融机构开发符合旅游业特点的信贷产品和模式，对符合旅游产业政策的中小微企业和乡村旅游项目加大信贷支持力度，鼓励和支持保险机构创新旅游保险产品和服务。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_27 : Rule :=
  ⟨"县级以上人民政府", "引导金融机构开发符合旅游业特点的信贷产品和模式，对符合旅游产业政策的中小微企业和乡村旅游项目加大信贷支持力度，鼓励和支持保险机构创新旅游保险产品和服务", .duty⟩
theorem rule_75d03c0d81c4_27 (e : Evidence) :
    review check_75d03c0d81c4_27 e = finding check_75d03c0d81c4_27.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_27.office check_75d03c0d81c4_27.remit = .yes :=
  seen_iff check_75d03c0d81c4_27 e
example : tests check_75d03c0d81c4_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第二十八条（节选）　县级以上人民政府应当引导社会资本加大旅游业投资，鼓励各类市场主体通过资源整合、改制重组、收购兼并、线上线下融合等方式投资旅游业，促进旅游投资主体多元化。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_28 : Rule :=
  ⟨"县级以上人民政府", "引导社会资本加大旅游业投资，鼓励各类市场主体通过资源整合、改制重组、收购兼并、线上线下融合等方式投资旅游业，促进旅游投资主体多元化", .duty⟩
theorem rule_75d03c0d81c4_28 (e : Evidence) :
    review check_75d03c0d81c4_28 e = finding check_75d03c0d81c4_28.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_28.office check_75d03c0d81c4_28.remit = .yes :=
  seen_iff check_75d03c0d81c4_28 e
example : tests check_75d03c0d81c4_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第二十九条（节选）　县级以上人民政府应当采取措施，促进宾馆、饭店、景区(点)等旅游服务业的发展。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_29 : Rule :=
  ⟨"县级以上人民政府", "采取措施，促进宾馆、饭店、景区(点)等旅游服务业的发展", .duty⟩
theorem rule_75d03c0d81c4_29 (e : Evidence) :
    review check_75d03c0d81c4_29 e = finding check_75d03c0d81c4_29.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_29.office check_75d03c0d81c4_29.remit = .yes :=
  seen_iff check_75d03c0d81c4_29 e
example : tests check_75d03c0d81c4_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第三十一条（节选）　有关部门和单位应当在重大经贸、文化、科技、体育等活动中使用和推广新疆是个好地方品牌。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_31 : Rule :=
  ⟨"有关部门和单位", "在重大经贸、文化、科技、体育等活动中使用和推广新疆是个好地方品牌", .duty⟩
theorem rule_75d03c0d81c4_31 (e : Evidence) :
    review check_75d03c0d81c4_31 e = finding check_75d03c0d81c4_31.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_31.office check_75d03c0d81c4_31.remit = .yes :=
  seen_iff check_75d03c0d81c4_31 e
example : tests check_75d03c0d81c4_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第三十二条（节选）　县级以上人民政府文化和旅游主管部门应当组织旅游企业开展旅游整体形象宣传和旅游促销活动，实施区域合作，在旅游资源开发、旅游线路设计、市场组合推广等方面进行交流，实现资源共享。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_32 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", "组织旅游企业开展旅游整体形象宣传和旅游促销活动，实施区域合作，在旅游资源开发、旅游线路设计、市场组合推广等方面进行交流，实现资源共享", .duty⟩
theorem rule_75d03c0d81c4_32 (e : Evidence) :
    review check_75d03c0d81c4_32 e = finding check_75d03c0d81c4_32.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_32.office check_75d03c0d81c4_32.remit = .yes :=
  seen_iff check_75d03c0d81c4_32 e
example : tests check_75d03c0d81c4_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第三十三条（节选）　县级以上人民政府应当支持开发具有地方特色的工艺品、农副产品等文化旅游商品，打造旅游商品知名品牌，建立健全促进旅游消费机制，制定促进旅游消费的政策和措施，优化旅游消费环境。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_33 : Rule :=
  ⟨"县级以上人民政府", "支持开发具有地方特色的工艺品、农副产品等文化旅游商品，打造旅游商品知名品牌，建立健全促进旅游消费机制，制定促进旅游消费的政策和措施，优化旅游消费环境", .duty⟩
theorem rule_75d03c0d81c4_33 (e : Evidence) :
    review check_75d03c0d81c4_33 e = finding check_75d03c0d81c4_33.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_33.office check_75d03c0d81c4_33.remit = .yes :=
  seen_iff check_75d03c0d81c4_33 e
example : tests check_75d03c0d81c4_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第三十六条（节选）　县级以上人民政府应当加快文化旅游项目建设，支持文化馆、科技馆、博物馆、美术馆、非物质文化遗产展示馆、村史馆等文化旅游设施建设和展示服务，推进文物保护、非物质文化遗产活化利用、优秀传统文化传承与旅游融合发展。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_36 : Rule :=
  ⟨"县级以上人民政府", "加快文化旅游项目建设，支持文化馆、科技馆、博物馆、美术馆、非物质文化遗产展示馆、村史馆等文化旅游设施建设和展示服务，推进文物保护、非物质文化遗产活化利用、优秀传统文化传承与旅游融合发展", .duty⟩
theorem rule_75d03c0d81c4_36 (e : Evidence) :
    review check_75d03c0d81c4_36 e = finding check_75d03c0d81c4_36.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_36.office check_75d03c0d81c4_36.remit = .yes :=
  seen_iff check_75d03c0d81c4_36 e
example : tests check_75d03c0d81c4_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第三十七条（节选）　县级以上人民政府应当鼓励发展文化创意、影视制作、演艺娱乐等各类文化旅游融合产业，支持各类文艺院校和团体、演出制作机构、演出中介机构、演出场所等以多种形式开展旅游文化演艺活动。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_37 : Rule :=
  ⟨"县级以上人民政府", "鼓励发展文化创意、影视制作、演艺娱乐等各类文化旅游融合产业，支持各类文艺院校和团体、演出制作机构、演出中介机构、演出场所等以多种形式开展旅游文化演艺活动", .duty⟩
theorem rule_75d03c0d81c4_37 (e : Evidence) :
    review check_75d03c0d81c4_37 e = finding check_75d03c0d81c4_37.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_37.office check_75d03c0d81c4_37.remit = .yes :=
  seen_iff check_75d03c0d81c4_37 e
example : tests check_75d03c0d81c4_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第三十八条（节选）　县级以上人民政府应当挖掘地域和历史文化，依托历史文化名城、名镇、名村、名街，培育休闲旅游城市和城市休闲街区，建设宜居宜业宜游特色旅游环境。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_38 : Rule :=
  ⟨"县级以上人民政府", "挖掘地域和历史文化，依托历史文化名城、名镇、名村、名街，培育休闲旅游城市和城市休闲街区，建设宜居宜业宜游特色旅游环境", .duty⟩
theorem rule_75d03c0d81c4_38 (e : Evidence) :
    review check_75d03c0d81c4_38 e = finding check_75d03c0d81c4_38.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_38.office check_75d03c0d81c4_38.remit = .yes :=
  seen_iff check_75d03c0d81c4_38 e
example : tests check_75d03c0d81c4_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第三十九条（节选）　县级以上人民政府应当支持依托自然和文化遗产、古村落、博物馆、科技馆、大中专院校、工矿企业、科研机构等，建设研学旅游示范基地，鼓励和支持学校组织学生开展研学旅游。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_39 : Rule :=
  ⟨"县级以上人民政府", "支持依托自然和文化遗产、古村落、博物馆、科技馆、大中专院校、工矿企业、科研机构等，建设研学旅游示范基地，鼓励和支持学校组织学生开展研学旅游", .duty⟩
theorem rule_75d03c0d81c4_39 (e : Evidence) :
    review check_75d03c0d81c4_39 e = finding check_75d03c0d81c4_39.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_39.office check_75d03c0d81c4_39.remit = .yes :=
  seen_iff check_75d03c0d81c4_39 e
example : tests check_75d03c0d81c4_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第四十条（节选）　县级以上人民政府应当因地制宜推动发展冬季旅游、冰雪旅游，丰富冬季旅游业态，支持冰雪项目、冬季节庆活动以及冰雪旅游装备制造等产业发展。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_40 : Rule :=
  ⟨"县级以上人民政府", "因地制宜推动发展冬季旅游、冰雪旅游，丰富冬季旅游业态，支持冰雪项目、冬季节庆活动以及冰雪旅游装备制造等产业发展", .duty⟩
theorem rule_75d03c0d81c4_40 (e : Evidence) :
    review check_75d03c0d81c4_40 e = finding check_75d03c0d81c4_40.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_40.office check_75d03c0d81c4_40.remit = .yes :=
  seen_iff check_75d03c0d81c4_40 e
example : tests check_75d03c0d81c4_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第四十一条（节选）　县级以上人民政府应当结合当地实际，开发旅游风景道等特色交通旅游产品，规划建设自驾游精品线路和房车营地，完善自驾游服务保障体系。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_41 : Rule :=
  ⟨"县级以上人民政府", "结合当地实际，开发旅游风景道等特色交通旅游产品，规划建设自驾游精品线路和房车营地，完善自驾游服务保障体系", .duty⟩
theorem rule_75d03c0d81c4_41 (e : Evidence) :
    review check_75d03c0d81c4_41 e = finding check_75d03c0d81c4_41.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_41.office check_75d03c0d81c4_41.remit = .yes :=
  seen_iff check_75d03c0d81c4_41 e
example : tests check_75d03c0d81c4_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第四十二条（节选）　县级以上人民政府应当鼓励和支持发展夜间旅游，引导旅行社等宣传推广夜间旅游线路和项目。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_42 : Rule :=
  ⟨"县级以上人民政府", "鼓励和支持发展夜间旅游，引导旅行社等宣传推广夜间旅游线路和项目", .duty⟩
theorem rule_75d03c0d81c4_42 (e : Evidence) :
    review check_75d03c0d81c4_42 e = finding check_75d03c0d81c4_42.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_42.office check_75d03c0d81c4_42.remit = .yes :=
  seen_iff check_75d03c0d81c4_42 e
example : tests check_75d03c0d81c4_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第四十五条（节选）　县级以上人民政府应当支持具有地方特色的旅游餐饮场所建设，扶持具有地方特色的名优小吃和传统餐饮，传承和发扬老字号品牌。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_45 : Rule :=
  ⟨"县级以上人民政府", "支持具有地方特色的旅游餐饮场所建设，扶持具有地方特色的名优小吃和传统餐饮，传承和发扬老字号品牌", .duty⟩
theorem rule_75d03c0d81c4_45 (e : Evidence) :
    review check_75d03c0d81c4_45 e = finding check_75d03c0d81c4_45.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_45.office check_75d03c0d81c4_45.remit = .yes :=
  seen_iff check_75d03c0d81c4_45 e
example : tests check_75d03c0d81c4_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2c927ee43b10
原文节选
第四十六条（节选）　县级以上人民政府应当依据乡村振兴战略，鼓励和支持发展乡村旅游，挖掘农村自然资源和特色民俗文化，开发形式多样、特色鲜明的乡村旅游产品，建设特色小镇、美丽乡村和田园综合体。
机构身份与应办事项记录
-/
def check_75d03c0d81c4_46 : Rule :=
  ⟨"县级以上人民政府", "依据乡村振兴战略，鼓励和支持发展乡村旅游，挖掘农村自然资源和特色民俗文化，开发形式多样、特色鲜明的乡村旅游产品，建设特色小镇、美丽乡村和田园综合体", .duty⟩
theorem rule_75d03c0d81c4_46 (e : Evidence) :
    review check_75d03c0d81c4_46 e = finding check_75d03c0d81c4_46.role true ↔ e.sameCase = true ∧
    e.identity check_75d03c0d81c4_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75d03c0d81c4_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75d03c0d81c4_46.office check_75d03c0d81c4_46.remit = .yes :=
  seen_iff check_75d03c0d81c4_46 e
example : tests check_75d03c0d81c4_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
