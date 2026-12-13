import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第四十六条（节选）　县级以上人民代表大会常务委员会应当加强备案审查信息化建设。
机构身份与应办事项记录
-/
def check_e2d3e0481cbb_46 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "加强备案审查信息化建设", .duty⟩
theorem rule_e2d3e0481cbb_46 (e : Evidence) :
    review check_e2d3e0481cbb_46 e = finding check_e2d3e0481cbb_46.role true ↔ e.sameCase = true ∧
    e.identity check_e2d3e0481cbb_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2d3e0481cbb_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2d3e0481cbb_46.office check_e2d3e0481cbb_46.remit = .yes :=
  seen_iff check_e2d3e0481cbb_46 e
example : tests check_e2d3e0481cbb_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第四十七条（节选）　县级以上人民代表大会常务委员会可以采取召开规范性文件备案审查工作会议、举办备案审查工作培训、开展备案审查案例交流和理论研究等形式，定期研究和部署备案审查工作，加强工作联系和指导。
机构身份与可选事项记录
-/
def check_e2d3e0481cbb_47 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "采取召开规范性文件备案审查工作会议、举办备案审查工作培训、开展备案审查案例交流和理论研究等形式，定期研究和部署备案审查工作，加强工作联系和指导", .permission⟩
theorem rule_e2d3e0481cbb_47 (e : Evidence) :
    review check_e2d3e0481cbb_47 e = finding check_e2d3e0481cbb_47.role true ↔ e.sameCase = true ∧
    e.identity check_e2d3e0481cbb_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2d3e0481cbb_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2d3e0481cbb_47.office check_e2d3e0481cbb_47.remit = .yes :=
  seen_iff check_e2d3e0481cbb_47 e
example : tests check_e2d3e0481cbb_47 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第四十八条（节选）　备案审查工作机构应当自备案审查工作情况报告审议结束之日起三十日内将本级人民代表大会常务委员会听取和审议备案审查工作报告的情况，报告上一级人民代表大会常务委员会。
机构身份与应办事项记录
-/
def check_e2d3e0481cbb_48 : Rule :=
  ⟨"备案审查工作机构", "自备案审查工作情况报告审议结束之日起三十日内将本级人民代表大会常务委员会听取和审议备案审查工作报告的情况，报告上一级人民代表大会常务委员会", .duty⟩
theorem rule_e2d3e0481cbb_48 (e : Evidence) :
    review check_e2d3e0481cbb_48 e = finding check_e2d3e0481cbb_48.role true ↔ e.sameCase = true ∧
    e.identity check_e2d3e0481cbb_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2d3e0481cbb_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2d3e0481cbb_48.office check_e2d3e0481cbb_48.remit = .yes :=
  seen_iff check_e2d3e0481cbb_48 e
example : tests check_e2d3e0481cbb_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第四十九条（节选）　规范性文件制定机关应当在每年1月31日前将上一年度制定、修改和废止文件的目录报送接受规范性文件备案的人民代表大会常务委员会。
机构身份与应办事项记录
-/
def check_e2d3e0481cbb_49 : Rule :=
  ⟨"规范性文件制定机关", "在每年1月31日前将上一年度制定、修改和废止文件的目录报送接受规范性文件备案的人民代表大会常务委员会", .duty⟩
theorem rule_e2d3e0481cbb_49 (e : Evidence) :
    review check_e2d3e0481cbb_49 e = finding check_e2d3e0481cbb_49.role true ↔ e.sameCase = true ∧
    e.identity check_e2d3e0481cbb_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2d3e0481cbb_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2d3e0481cbb_49.office check_e2d3e0481cbb_49.remit = .yes :=
  seen_iff check_e2d3e0481cbb_49 e
example : tests check_e2d3e0481cbb_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第五十条（节选）　县级以上人民代表大会常务委员会应当建立健全备案审查衔接联动机制，加强与同级党委、人民政府、监察委员会、人民法院、人民检察院等有关机关的沟通协作，在双重备案联动、移交处理、联合审查、会商协调、信息共享、能力提升等方面加强协作配合，发挥备案审查衔接联动机制的合力，增强备案审查制度整体成效。
机构身份与应办事项记录
-/
def check_e2d3e0481cbb_50 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "建立健全备案审查衔接联动机制，加强与同级党委、人民政府、监察委员会、人民法院、人民检察院等有关机关的沟通协作，在双重备案联动、移交处理、联合审查、会商协调、信息共享、能力提升等方面加强协作配合，发挥备案审查衔接联动机制的合力，增强备案审查制度整体成效", .duty⟩
theorem rule_e2d3e0481cbb_50 (e : Evidence) :
    review check_e2d3e0481cbb_50 e = finding check_e2d3e0481cbb_50.role true ↔ e.sameCase = true ∧
    e.identity check_e2d3e0481cbb_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2d3e0481cbb_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2d3e0481cbb_50.office check_e2d3e0481cbb_50.remit = .yes :=
  seen_iff check_e2d3e0481cbb_50 e
example : tests check_e2d3e0481cbb_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7099d5b18
原文节选
第五十二条（节选）　乡级人民代表大会主席团负责对报送备案的规范性文件进行审查。
机构身份与职责记录
-/
def check_e2d3e0481cbb_52 : Rule :=
  ⟨"乡级人民代表大会主席团", "对报送备案的规范性文件进行审查", .responsible⟩
theorem rule_e2d3e0481cbb_52 (e : Evidence) :
    review check_e2d3e0481cbb_52 e = finding check_e2d3e0481cbb_52.role true ↔ e.sameCase = true ∧
    e.identity check_e2d3e0481cbb_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2d3e0481cbb_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2d3e0481cbb_52.office check_e2d3e0481cbb_52.remit = .yes :=
  seen_iff check_e2d3e0481cbb_52 e
example : tests check_e2d3e0481cbb_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7f3385b1b
原文节选
第九条（节选）　人民代表大会常务委员会应当重点加强对重大事项议案、报告的合法性可行性审查。
机构身份与应办事项记录
-/
def check_d16c39584e59_9 : Rule :=
  ⟨"人民代表大会常务委员会", "重点加强对重大事项议案、报告的合法性可行性审查", .duty⟩
theorem rule_d16c39584e59_9 (e : Evidence) :
    review check_d16c39584e59_9 e = finding check_d16c39584e59_9.role true ↔ e.sameCase = true ∧
    e.identity check_d16c39584e59_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d16c39584e59_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d16c39584e59_9.office check_d16c39584e59_9.remit = .yes :=
  seen_iff check_d16c39584e59_9 e
example : tests check_d16c39584e59_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7f3385b1b
原文节选
第十八条（节选）　人民代表大会常务委员会应当加强对决议、决定执行情况或者审议意见办理情况的检查监督，必要时由主任会议决定将重大事项决议、决定的执行情况或者审议意见办理情况提请常委会会议审议。
机构身份与应办事项记录
-/
def check_d16c39584e59_18 : Rule :=
  ⟨"人民代表大会常务委员会", "加强对决议、决定执行情况或者审议意见办理情况的检查监督，必要时由主任会议决定将重大事项决议、决定的执行情况或者审议意见办理情况提请常委会会议审议", .duty⟩
theorem rule_d16c39584e59_18 (e : Evidence) :
    review check_d16c39584e59_18 e = finding check_d16c39584e59_18.role true ↔ e.sameCase = true ∧
    e.identity check_d16c39584e59_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d16c39584e59_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d16c39584e59_18.office check_d16c39584e59_18.remit = .yes :=
  seen_iff check_d16c39584e59_18 e
example : tests check_d16c39584e59_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5f6375f33ad
原文节选
第八条（节选）　县、乡两级选举委员会可以设立相应的办事机构。
机构身份与可选事项记录
-/
def check_d618a471594d_8 : Rule :=
  ⟨"县、乡两级选举委员会", "设立相应的办事机构", .permission⟩
theorem rule_d618a471594d_8 (e : Evidence) :
    review check_d618a471594d_8 e = finding check_d618a471594d_8.role true ↔ e.sameCase = true ∧
    e.identity check_d618a471594d_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d618a471594d_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d618a471594d_8.office check_d618a471594d_8.remit = .yes :=
  seen_iff check_d618a471594d_8 e
example : tests check_d618a471594d_8 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第四条（节选）　市场监督管理部门负责对合同格式条款的制定和使用进行监督指导，对利用合同格式条款损害国家利益、社会公共利益、公民、法人或者其他组织合法权益的违法行为依法进行处理。
机构身份与职责记录
-/
def check_27510068e21b_4 : Rule :=
  ⟨"市场监督管理部门", "对合同格式条款的制定和使用进行监督指导，对利用合同格式条款损害国家利益、社会公共利益、公民、法人或者其他组织合法权益的违法行为依法进行处理", .responsible⟩
theorem rule_27510068e21b_4 (e : Evidence) :
    review check_27510068e21b_4 e = finding check_27510068e21b_4.role true ↔ e.sameCase = true ∧
    e.identity check_27510068e21b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_27510068e21b_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_27510068e21b_4.office check_27510068e21b_4.remit = .yes :=
  seen_iff check_27510068e21b_4 e
example : tests check_27510068e21b_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第十五条（节选）　市场监督管理部门应当自收到合同提供方书面异议之日起十个工作日内作出书面答复并送达合同提供方。
机构身份与应办事项记录
-/
def check_27510068e21b_15 : Rule :=
  ⟨"市场监督管理部门", "自收到合同提供方书面异议之日起十个工作日内作出书面答复并送达合同提供方", .duty⟩
theorem rule_27510068e21b_15 (e : Evidence) :
    review check_27510068e21b_15 e = finding check_27510068e21b_15.role true ↔ e.sameCase = true ∧
    e.identity check_27510068e21b_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_27510068e21b_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_27510068e21b_15.office check_27510068e21b_15.remit = .yes :=
  seen_iff check_27510068e21b_15 e
example : tests check_27510068e21b_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第二十条（节选）　市场监督管理部门应当建立合同格式条款网上公开查阅系统，将合同提供方提交的合同文本向社会公开，供公众免费查阅。
机构身份与应办事项记录
-/
def check_27510068e21b_20 : Rule :=
  ⟨"市场监督管理部门", "建立合同格式条款网上公开查阅系统，将合同提供方提交的合同文本向社会公开，供公众免费查阅", .duty⟩
theorem rule_27510068e21b_20 (e : Evidence) :
    review check_27510068e21b_20 e = finding check_27510068e21b_20.role true ↔ e.sameCase = true ∧
    e.identity check_27510068e21b_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_27510068e21b_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_27510068e21b_20.office check_27510068e21b_20.remit = .yes :=
  seen_iff check_27510068e21b_20 e
example : tests check_27510068e21b_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第二十五条（节选）　市场监督管理部门应当在接到举报或者投诉之日起七个工作日内作出处理，并将处理情况书面告知举报人或者投诉人。
机构身份与应办事项记录
-/
def check_27510068e21b_25 : Rule :=
  ⟨"市场监督管理部门", "在接到举报或者投诉之日起七个工作日内作出处理，并将处理情况书面告知举报人或者投诉人", .duty⟩
theorem rule_27510068e21b_25 (e : Evidence) :
    review check_27510068e21b_25 e = finding check_27510068e21b_25.role true ↔ e.sameCase = true ∧
    e.identity check_27510068e21b_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_27510068e21b_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_27510068e21b_25.office check_27510068e21b_25.remit = .yes :=
  seen_iff check_27510068e21b_25 e
example : tests check_27510068e21b_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区合同格式条款监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0b587cf4d2a
原文节选
第二十八条（节选）　市场监督管理部门和其他有关行政主管部门应当加强合同示范文本的宣传、推广工作。
机构身份与应办事项记录
-/
def check_27510068e21b_28 : Rule :=
  ⟨"市场监督管理部门和其他有关行政主管部门", "加强合同示范文本的宣传、推广工作", .duty⟩
theorem rule_27510068e21b_28 (e : Evidence) :
    review check_27510068e21b_28 e = finding check_27510068e21b_28.role true ↔ e.sameCase = true ∧
    e.identity check_27510068e21b_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_27510068e21b_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_27510068e21b_28.office check_27510068e21b_28.remit = .yes :=
  seen_iff check_27510068e21b_28 e
example : tests check_27510068e21b_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第七条（节选）　县级以上人民政府应当将固体废物污染环境防治目标完成情况作为考核评价下级人民政府及其负责人、同级人民政府负有固体废物污染防治监督管理职责的部门及其负责人的内容，并将考核结果向社会公开。
机构身份与应办事项记录
-/
def check_1bb91f5e4999_7 : Rule :=
  ⟨"县级以上人民政府", "将固体废物污染环境防治目标完成情况作为考核评价下级人民政府及其负责人、同级人民政府负有固体废物污染防治监督管理职责的部门及其负责人的内容，并将考核结果向社会公开", .duty⟩
theorem rule_1bb91f5e4999_7 (e : Evidence) :
    review check_1bb91f5e4999_7 e = finding check_1bb91f5e4999_7.role true ↔ e.sameCase = true ∧
    e.identity check_1bb91f5e4999_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb91f5e4999_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb91f5e4999_7.office check_1bb91f5e4999_7.remit = .yes :=
  seen_iff check_1bb91f5e4999_7 e
example : tests check_1bb91f5e4999_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第八条（节选）　国家机关、社会团体、企业事业单位和基层群众性自治组织应当加强固体废物污染环境防治宣传教育，普及固体废物污染环境防治法律、法规和科学知识，增强公众的固体废物污染环境防治意识，鼓励和引导公众参与固体废物污染环境防治。
机构身份与应办事项记录
-/
def check_1bb91f5e4999_8 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和基层群众性自治组织", "加强固体废物污染环境防治宣传教育，普及固体废物污染环境防治法律、法规和科学知识，增强公众的固体废物污染环境防治意识，鼓励和引导公众参与固体废物污染环境防治", .duty⟩
theorem rule_1bb91f5e4999_8 (e : Evidence) :
    review check_1bb91f5e4999_8 e = finding check_1bb91f5e4999_8.role true ↔ e.sameCase = true ∧
    e.identity check_1bb91f5e4999_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb91f5e4999_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb91f5e4999_8.office check_1bb91f5e4999_8.remit = .yes :=
  seen_iff check_1bb91f5e4999_8 e
example : tests check_1bb91f5e4999_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第十五条（节选）　产生工业固体废物的单位应当加强固体废物资源化综合利用，逐步消纳固体废物历史堆存量。
机构身份与应办事项记录
-/
def check_1bb91f5e4999_15 : Rule :=
  ⟨"产生工业固体废物的单位", "加强固体废物资源化综合利用，逐步消纳固体废物历史堆存量", .duty⟩
theorem rule_1bb91f5e4999_15 (e : Evidence) :
    review check_1bb91f5e4999_15 e = finding check_1bb91f5e4999_15.role true ↔ e.sameCase = true ∧
    e.identity check_1bb91f5e4999_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb91f5e4999_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb91f5e4999_15.office check_1bb91f5e4999_15.remit = .yes :=
  seen_iff check_1bb91f5e4999_15 e
example : tests check_1bb91f5e4999_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第十八条（节选）　县级以上人民政府应当采取财政、税收、价格、政府采购、用地、用电等方面的政策和措施，鼓励和支持农业固体废物综合利用。
机构身份与应办事项记录
-/
def check_1bb91f5e4999_18 : Rule :=
  ⟨"县级以上人民政府", "采取财政、税收、价格、政府采购、用地、用电等方面的政策和措施，鼓励和支持农业固体废物综合利用", .duty⟩
theorem rule_1bb91f5e4999_18 (e : Evidence) :
    review check_1bb91f5e4999_18 e = finding check_1bb91f5e4999_18.role true ↔ e.sameCase = true ∧
    e.identity check_1bb91f5e4999_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb91f5e4999_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb91f5e4999_18.office check_1bb91f5e4999_18.remit = .yes :=
  seen_iff check_1bb91f5e4999_18 e
example : tests check_1bb91f5e4999_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第二十条（节选）　县级以上人民政府应当按照生产者处理、销售者回收、使用者捡拾的原则，建立政府扶持引导、多方参与的农业投入品包装废弃物和废弃农用薄膜回收、处理和再利用机制。
机构身份与应办事项记录
-/
def check_1bb91f5e4999_20 : Rule :=
  ⟨"县级以上人民政府", "按照生产者处理、销售者回收、使用者捡拾的原则，建立政府扶持引导、多方参与的农业投入品包装废弃物和废弃农用薄膜回收、处理和再利用机制", .duty⟩
theorem rule_1bb91f5e4999_20 (e : Evidence) :
    review check_1bb91f5e4999_20 e = finding check_1bb91f5e4999_20.role true ↔ e.sameCase = true ∧
    e.identity check_1bb91f5e4999_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb91f5e4999_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb91f5e4999_20.office check_1bb91f5e4999_20.remit = .yes :=
  seen_iff check_1bb91f5e4999_20 e
example : tests check_1bb91f5e4999_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第二十二条（节选）　城市居民小区物业服务企业应当加强对居民生活垃圾分类投放的指导与监督。
机构身份与应办事项记录
-/
def check_1bb91f5e4999_22 : Rule :=
  ⟨"城市居民小区物业服务企业", "加强对居民生活垃圾分类投放的指导与监督", .duty⟩
theorem rule_1bb91f5e4999_22 (e : Evidence) :
    review check_1bb91f5e4999_22 e = finding check_1bb91f5e4999_22.role true ↔ e.sameCase = true ∧
    e.identity check_1bb91f5e4999_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb91f5e4999_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb91f5e4999_22.office check_1bb91f5e4999_22.remit = .yes :=
  seen_iff check_1bb91f5e4999_22 e
example : tests check_1bb91f5e4999_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第二十三条（节选）　设区的市、县级人民政府应当根据本行政区域经济社会发展趋势和生活垃圾产生、处理情况以及年度建设计划，按照城乡统筹和规划的要求，建设生活垃圾焚烧厂、厨余垃圾处置厂、大件废弃家具处置厂和垃圾转运站等生活垃圾处理设施。
机构身份与应办事项记录
-/
def check_1bb91f5e4999_23 : Rule :=
  ⟨"设区的市、县级人民政府", "根据本行政区域经济社会发展趋势和生活垃圾产生、处理情况以及年度建设计划，按照城乡统筹和规划的要求，建设生活垃圾焚烧厂、厨余垃圾处置厂、大件废弃家具处置厂和垃圾转运站等生活垃圾处理设施", .duty⟩
theorem rule_1bb91f5e4999_23 (e : Evidence) :
    review check_1bb91f5e4999_23 e = finding check_1bb91f5e4999_23.role true ↔ e.sameCase = true ∧
    e.identity check_1bb91f5e4999_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb91f5e4999_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb91f5e4999_23.office check_1bb91f5e4999_23.remit = .yes :=
  seen_iff check_1bb91f5e4999_23 e
example : tests check_1bb91f5e4999_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第二十四条（节选）　各级人民政府应当建立涵盖生产、流通、消费等领域的生活垃圾源头减量机制，鼓励使用再利用、可再生、可降解等有利于生活垃圾减量化、资源化、无害化的产品，减少生活垃圾的产生量，促进资源节约和循环利用。
机构身份与应办事项记录
-/
def check_1bb91f5e4999_24 : Rule :=
  ⟨"各级人民政府", "建立涵盖生产、流通、消费等领域的生活垃圾源头减量机制，鼓励使用再利用、可再生、可降解等有利于生活垃圾减量化、资源化、无害化的产品，减少生活垃圾的产生量，促进资源节约和循环利用", .duty⟩
theorem rule_1bb91f5e4999_24 (e : Evidence) :
    review check_1bb91f5e4999_24 e = finding check_1bb91f5e4999_24.role true ↔ e.sameCase = true ∧
    e.identity check_1bb91f5e4999_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb91f5e4999_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb91f5e4999_24.office check_1bb91f5e4999_24.remit = .yes :=
  seen_iff check_1bb91f5e4999_24 e
example : tests check_1bb91f5e4999_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第二十七条（节选）　移出方所在地人民政府应当根据转移处理量，通过双方议定的方式向接收方所在地人民政府予以补偿。
机构身份与应办事项记录
-/
def check_1bb91f5e4999_27 : Rule :=
  ⟨"移出方所在地人民政府", "根据转移处理量，通过双方议定的方式向接收方所在地人民政府予以补偿", .duty⟩
theorem rule_1bb91f5e4999_27 (e : Evidence) :
    review check_1bb91f5e4999_27 e = finding check_1bb91f5e4999_27.role true ↔ e.sameCase = true ∧
    e.identity check_1bb91f5e4999_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb91f5e4999_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb91f5e4999_27.office check_1bb91f5e4999_27.remit = .yes :=
  seen_iff check_1bb91f5e4999_27 e
example : tests check_1bb91f5e4999_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第二十九条（节选）　设区的市、县级人民政府可以根据当地实际，结合生活垃圾分类情况，逐步建立计量收费、分类计价的城镇生活垃圾处理收费制度。
机构身份与可选事项记录
-/
def check_1bb91f5e4999_29 : Rule :=
  ⟨"设区的市、县级人民政府", "根据当地实际，结合生活垃圾分类情况，逐步建立计量收费、分类计价的城镇生活垃圾处理收费制度", .permission⟩
theorem rule_1bb91f5e4999_29 (e : Evidence) :
    review check_1bb91f5e4999_29 e = finding check_1bb91f5e4999_29.role true ↔ e.sameCase = true ∧
    e.identity check_1bb91f5e4999_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb91f5e4999_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb91f5e4999_29.office check_1bb91f5e4999_29.remit = .yes :=
  seen_iff check_1bb91f5e4999_29 e
example : tests check_1bb91f5e4999_29 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第三十二条（节选）　县级以上人民政府城镇排水主管部门负责对本行政区域城镇污水处理设施维护运营单位和污泥处理单位污泥的产生、收集、贮存、运输、利用、处置实行全过程监督管理。
机构身份与职责记录
-/
def check_1bb91f5e4999_32 : Rule :=
  ⟨"县级以上人民政府城镇排水主管部门", "对本行政区域城镇污水处理设施维护运营单位和污泥处理单位污泥的产生、收集、贮存、运输、利用、处置实行全过程监督管理", .responsible⟩
theorem rule_1bb91f5e4999_32 (e : Evidence) :
    review check_1bb91f5e4999_32 e = finding check_1bb91f5e4999_32.role true ↔ e.sameCase = true ∧
    e.identity check_1bb91f5e4999_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb91f5e4999_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb91f5e4999_32.office check_1bb91f5e4999_32.remit = .yes :=
  seen_iff check_1bb91f5e4999_32 e
example : tests check_1bb91f5e4999_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第四十九条（节选）　县级以上人民政府应当加强固体废物综合利用，鼓励有条件的企业开展固体废物综合利用和处置工作，支持固体废物污染防治科学技术研究开发，推广应用先进适用的技术、工艺、设备和材料。
机构身份与应办事项记录
-/
def check_1bb91f5e4999_49 : Rule :=
  ⟨"县级以上人民政府", "加强固体废物综合利用，鼓励有条件的企业开展固体废物综合利用和处置工作，支持固体废物污染防治科学技术研究开发，推广应用先进适用的技术、工艺、设备和材料", .duty⟩
theorem rule_1bb91f5e4999_49 (e : Evidence) :
    review check_1bb91f5e4999_49 e = finding check_1bb91f5e4999_49.role true ↔ e.sameCase = true ∧
    e.identity check_1bb91f5e4999_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb91f5e4999_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb91f5e4999_49.office check_1bb91f5e4999_49.remit = .yes :=
  seen_iff check_1bb91f5e4999_49 e
example : tests check_1bb91f5e4999_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第五十条（节选）　县级以上人民政府应当鼓励和支持各类投资主体参与固体废物污染环境防治工作，并按照国家和自治区有关规定给予政策扶持。
机构身份与应办事项记录
-/
def check_1bb91f5e4999_50 : Rule :=
  ⟨"县级以上人民政府", "鼓励和支持各类投资主体参与固体废物污染环境防治工作，并按照国家和自治区有关规定给予政策扶持", .duty⟩
theorem rule_1bb91f5e4999_50 (e : Evidence) :
    review check_1bb91f5e4999_50 e = finding check_1bb91f5e4999_50.role true ↔ e.sameCase = true ∧
    e.identity check_1bb91f5e4999_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1bb91f5e4999_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1bb91f5e4999_50.office check_1bb91f5e4999_50.remit = .yes :=
  seen_iff check_1bb91f5e4999_50 e
example : tests check_1bb91f5e4999_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第三条（节选）　设区的市设立的管理区、开发区管理委员会负责本区域土地山林水利权属纠纷调解工作。
机构身份与职责记录
-/
def check_edea94233596_3 : Rule :=
  ⟨"设区的市设立的管理区、开发区管理委员会", "本区域土地山林水利权属纠纷调解工作", .responsible⟩
theorem rule_edea94233596_3 (e : Evidence) :
    review check_edea94233596_3 e = finding check_edea94233596_3.role true ↔ e.sameCase = true ∧
    e.identity check_edea94233596_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_edea94233596_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_edea94233596_3.office check_edea94233596_3.remit = .yes :=
  seen_iff check_edea94233596_3 e
example : tests check_edea94233596_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地山林水利权属纠纷调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef596fba23629
原文节选
第十条（节选）　村民委员会、居民委员会及其人民调解委员会应当组织权属纠纷当事人进行协商，做好疏导教育工作，促成和解或者达成调解协议。
机构身份与应办事项记录
-/
def check_edea94233596_10 : Rule :=
  ⟨"村民委员会、居民委员会及其人民调解委员会", "组织权属纠纷当事人进行协商，做好疏导教育工作，促成和解或者达成调解协议", .duty⟩
theorem rule_edea94233596_10 (e : Evidence) :
    review check_edea94233596_10 e = finding check_edea94233596_10.role true ↔ e.sameCase = true ∧
    e.identity check_edea94233596_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_edea94233596_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_edea94233596_10.office check_edea94233596_10.remit = .yes :=
  seen_iff check_edea94233596_10 e
example : tests check_edea94233596_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第三条（节选）　设区的市、县自然资源行政主管部门主管本行政区域内的土地监察工作。
机构身份与职责记录
-/
def check_0955e979829f_3 : Rule :=
  ⟨"设区的市、县自然资源行政主管部门", "本行政区域内的土地监察工作", .responsible⟩
theorem rule_0955e979829f_3 (e : Evidence) :
    review check_0955e979829f_3 e = finding check_0955e979829f_3.role true ↔ e.sameCase = true ∧
    e.identity check_0955e979829f_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0955e979829f_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0955e979829f_3.office check_0955e979829f_3.remit = .yes :=
  seen_iff check_0955e979829f_3 e
example : tests check_0955e979829f_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第六条（节选）　县以上自然资源行政主管部门应当配备专职监察人员。
机构身份与应办事项记录
-/
def check_0955e979829f_6 : Rule :=
  ⟨"县以上自然资源行政主管部门", "配备专职监察人员", .duty⟩
theorem rule_0955e979829f_6 (e : Evidence) :
    review check_0955e979829f_6 e = finding check_0955e979829f_6.role true ↔ e.sameCase = true ∧
    e.identity check_0955e979829f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0955e979829f_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0955e979829f_6.office check_0955e979829f_6.remit = .yes :=
  seen_iff check_0955e979829f_6 e
example : tests check_0955e979829f_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第十八条（节选）　各级自然资源行政主管部门应当建立土地违法行为举报制度，公开设置举报电话、信箱。
机构身份与应办事项记录
-/
def check_0955e979829f_18 : Rule :=
  ⟨"各级自然资源行政主管部门", "建立土地违法行为举报制度，公开设置举报电话、信箱", .duty⟩
theorem rule_0955e979829f_18 (e : Evidence) :
    review check_0955e979829f_18 e = finding check_0955e979829f_18.role true ↔ e.sameCase = true ∧
    e.identity check_0955e979829f_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0955e979829f_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0955e979829f_18.office check_0955e979829f_18.remit = .yes :=
  seen_iff check_0955e979829f_18 e
example : tests check_0955e979829f_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59ad2853632
原文节选
第十九条（节选）　各级自然资源行政主管部门应当建立土地监察统计报告制度，每年向上一级自然资源行政主管部门报送土地监察统计报表以及土地违法案件分析报告。
机构身份与应办事项记录
-/
def check_0955e979829f_19 : Rule :=
  ⟨"各级自然资源行政主管部门", "建立土地监察统计报告制度，每年向上一级自然资源行政主管部门报送土地监察统计报表以及土地违法案件分析报告", .duty⟩
theorem rule_0955e979829f_19 (e : Evidence) :
    review check_0955e979829f_19 e = finding check_0955e979829f_19.role true ↔ e.sameCase = true ∧
    e.identity check_0955e979829f_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0955e979829f_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0955e979829f_19.office check_0955e979829f_19.remit = .yes :=
  seen_iff check_0955e979829f_19 e
example : tests check_0955e979829f_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第四条（节选）　各级人民政府应当加强对土地管理工作的领导，科学规划，严格管理，保护和合理开发利用土地资源，推动节约集约用地，提升用地效率，制止非法占用土地和破坏土地资源的行为。
机构身份与应办事项记录
-/
def check_0cca74435909_4 : Rule :=
  ⟨"各级人民政府", "加强对土地管理工作的领导，科学规划，严格管理，保护和合理开发利用土地资源，推动节约集约用地，提升用地效率，制止非法占用土地和破坏土地资源的行为", .duty⟩
theorem rule_0cca74435909_4 (e : Evidence) :
    review check_0cca74435909_4 e = finding check_0cca74435909_4.role true ↔ e.sameCase = true ∧
    e.identity check_0cca74435909_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0cca74435909_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0cca74435909_4.office check_0cca74435909_4.remit = .yes :=
  seen_iff check_0cca74435909_4 e
example : tests check_0cca74435909_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第五条（节选）　县级以上人民政府农业农村主管部门负责本行政区域农村宅基地的改革、管理以及耕地质量管理等相关工作。
机构身份与职责记录
-/
def check_0cca74435909_5 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "本行政区域农村宅基地的改革、管理以及耕地质量管理等相关工作", .responsible⟩
theorem rule_0cca74435909_5 (e : Evidence) :
    review check_0cca74435909_5 e = finding check_0cca74435909_5.role true ↔ e.sameCase = true ∧
    e.identity check_0cca74435909_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0cca74435909_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0cca74435909_5.office check_0cca74435909_5.remit = .yes :=
  seen_iff check_0cca74435909_5 e
example : tests check_0cca74435909_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第六条（节选）　县级以上人民政府自然资源主管部门应当与有关主管部门建立完善土地管理信息共享机制，实现数据共享和业务协同。
机构身份与应办事项记录
-/
def check_0cca74435909_6 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "与有关主管部门建立完善土地管理信息共享机制，实现数据共享和业务协同", .duty⟩
theorem rule_0cca74435909_6 (e : Evidence) :
    review check_0cca74435909_6 e = finding check_0cca74435909_6.role true ↔ e.sameCase = true ∧
    e.identity check_0cca74435909_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0cca74435909_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0cca74435909_6.office check_0cca74435909_6.remit = .yes :=
  seen_iff check_0cca74435909_6 e
example : tests check_0cca74435909_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第七条（节选）　各级人民政府和有关部门应当加强对土地管理有关法律、法规的宣传教育，通过广播、电视、报刊、互联网站等传播媒介开展土地管理方面的公益宣传，提升全社会珍惜土地、节约用地、保护耕地的意识。
机构身份与应办事项记录
-/
def check_0cca74435909_7 : Rule :=
  ⟨"各级人民政府和有关部门", "加强对土地管理有关法律、法规的宣传教育，通过广播、电视、报刊、互联网站等传播媒介开展土地管理方面的公益宣传，提升全社会珍惜土地、节约用地、保护耕地的意识", .duty⟩
theorem rule_0cca74435909_7 (e : Evidence) :
    review check_0cca74435909_7 e = finding check_0cca74435909_7.role true ↔ e.sameCase = true ∧
    e.identity check_0cca74435909_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0cca74435909_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0cca74435909_7.office check_0cca74435909_7.remit = .yes :=
  seen_iff check_0cca74435909_7 e
example : tests check_0cca74435909_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第十条（节选）　县级人民政府自然资源、住房城乡建设、农业农村等有关主管部门应当按照职责分工提供村庄规划编制、农村住房设计、村容村貌提升等方面的技术指引，指导村庄的规划、建设和管理，与乡村振兴促进工作衔接。
机构身份与应办事项记录
-/
def check_0cca74435909_10 : Rule :=
  ⟨"县级人民政府自然资源、住房城乡建设、农业农村等有关主管部门", "按照职责分工提供村庄规划编制、农村住房设计、村容村貌提升等方面的技术指引，指导村庄的规划、建设和管理，与乡村振兴促进工作衔接", .duty⟩
theorem rule_0cca74435909_10 (e : Evidence) :
    review check_0cca74435909_10 e = finding check_0cca74435909_10.role true ↔ e.sameCase = true ∧
    e.identity check_0cca74435909_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0cca74435909_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0cca74435909_10.office check_0cca74435909_10.remit = .yes :=
  seen_iff check_0cca74435909_10 e
example : tests check_0cca74435909_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第十二条（节选）　县级以上人民政府自然资源主管部门应当建立国土空间规划定期评估制度，定期对本级国土空间规划实施情况开展评估。
机构身份与应办事项记录
-/
def check_0cca74435909_12 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "建立国土空间规划定期评估制度，定期对本级国土空间规划实施情况开展评估", .duty⟩
theorem rule_0cca74435909_12 (e : Evidence) :
    review check_0cca74435909_12 e = finding check_0cca74435909_12.role true ↔ e.sameCase = true ∧
    e.identity check_0cca74435909_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0cca74435909_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0cca74435909_12.office check_0cca74435909_12.remit = .yes :=
  seen_iff check_0cca74435909_12 e
example : tests check_0cca74435909_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第十四条（节选）　各级人民政府应当依据国民经济和社会发展规划、国土空间规划、产业政策以及城乡建设和土地利用的实际情况，加强土地利用年度计划管理。
机构身份与应办事项记录
-/
def check_0cca74435909_14 : Rule :=
  ⟨"各级人民政府", "依据国民经济和社会发展规划、国土空间规划、产业政策以及城乡建设和土地利用的实际情况，加强土地利用年度计划管理", .duty⟩
theorem rule_0cca74435909_14 (e : Evidence) :
    review check_0cca74435909_14 e = finding check_0cca74435909_14.role true ↔ e.sameCase = true ∧
    e.identity check_0cca74435909_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0cca74435909_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0cca74435909_14.office check_0cca74435909_14.remit = .yes :=
  seen_iff check_0cca74435909_14 e
example : tests check_0cca74435909_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第十六条（节选）　县级以上人民政府自然资源主管部门应当加强地籍管理，组织有关单位按照统一的技术标准开展地籍调查工作，查清土地权属、坐落、界址、面积等，设定不动产单元，编制不动产单元代码，建立健全地籍档案、地籍数据库。
机构身份与应办事项记录
-/
def check_0cca74435909_16 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "加强地籍管理，组织有关单位按照统一的技术标准开展地籍调查工作，查清土地权属、坐落、界址、面积等，设定不动产单元，编制不动产单元代码，建立健全地籍档案、地籍数据库", .duty⟩
theorem rule_0cca74435909_16 (e : Evidence) :
    review check_0cca74435909_16 e = finding check_0cca74435909_16.role true ↔ e.sameCase = true ∧
    e.identity check_0cca74435909_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0cca74435909_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0cca74435909_16.office check_0cca74435909_16.remit = .yes :=
  seen_iff check_0cca74435909_16 e
example : tests check_0cca74435909_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第十八条（节选）　各级人民政府应当严格执行国土空间规划和土地利用年度计划，采取措施，确保本行政区域内耕地总量不减少、质量有提高，生态功能稳定。
机构身份与应办事项记录
-/
def check_0cca74435909_18 : Rule :=
  ⟨"各级人民政府", "严格执行国土空间规划和土地利用年度计划，采取措施，确保本行政区域内耕地总量不减少、质量有提高，生态功能稳定", .duty⟩
theorem rule_0cca74435909_18 (e : Evidence) :
    review check_0cca74435909_18 e = finding check_0cca74435909_18.role true ↔ e.sameCase = true ∧
    e.identity check_0cca74435909_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0cca74435909_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0cca74435909_18.office check_0cca74435909_18.remit = .yes :=
  seen_iff check_0cca74435909_18 e
example : tests check_0cca74435909_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第二十一条（节选）　县级人民政府应当严格保护、充分利用耕地耕作层土壤，编制耕地耕作层土壤剥离利用方案，依法对所占用耕地耕作层的土壤利用作出安排，明确剥离区域、利用区域、存储点设置。
机构身份与应办事项记录
-/
def check_0cca74435909_21 : Rule :=
  ⟨"县级人民政府", "严格保护、充分利用耕地耕作层土壤，编制耕地耕作层土壤剥离利用方案，依法对所占用耕地耕作层的土壤利用作出安排，明确剥离区域、利用区域、存储点设置", .duty⟩
theorem rule_0cca74435909_21 (e : Evidence) :
    review check_0cca74435909_21 e = finding check_0cca74435909_21.role true ↔ e.sameCase = true ∧
    e.identity check_0cca74435909_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0cca74435909_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0cca74435909_21.office check_0cca74435909_21.remit = .yes :=
  seen_iff check_0cca74435909_21 e
example : tests check_0cca74435909_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第二十四条（节选）　县级人民政府应当建立耕地保护监管机制，加强对闲置、荒芜一年以上的耕地检查，引导农村集体经济组织及其成员，通过生产互助、代耕代种、集中流转、托管服务等方式，恢复闲置、荒芜一年以上的耕地耕种。
机构身份与应办事项记录
-/
def check_0cca74435909_24 : Rule :=
  ⟨"县级人民政府", "建立耕地保护监管机制，加强对闲置、荒芜一年以上的耕地检查，引导农村集体经济组织及其成员，通过生产互助、代耕代种、集中流转、托管服务等方式，恢复闲置、荒芜一年以上的耕地耕种", .duty⟩
theorem rule_0cca74435909_24 (e : Evidence) :
    review check_0cca74435909_24 e = finding check_0cca74435909_24.role true ↔ e.sameCase = true ∧
    e.identity check_0cca74435909_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0cca74435909_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0cca74435909_24.office check_0cca74435909_24.remit = .yes :=
  seen_iff check_0cca74435909_24 e
example : tests check_0cca74435909_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第二十八条（节选）　县级以上人民政府应当建立种粮收益保障机制，及时足额发放种粮补贴资金，发展多种形式的适度规模经营，提高农民保护耕地、种植粮食的积极性。
机构身份与应办事项记录
-/
def check_0cca74435909_28 : Rule :=
  ⟨"县级以上人民政府", "建立种粮收益保障机制，及时足额发放种粮补贴资金，发展多种形式的适度规模经营，提高农民保护耕地、种植粮食的积极性", .duty⟩
theorem rule_0cca74435909_28 (e : Evidence) :
    review check_0cca74435909_28 e = finding check_0cca74435909_28.role true ↔ e.sameCase = true ∧
    e.identity check_0cca74435909_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0cca74435909_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0cca74435909_28.office check_0cca74435909_28.remit = .yes :=
  seen_iff check_0cca74435909_28 e
example : tests check_0cca74435909_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第三十二条（节选）　设区的市、县（市、区）人民政府应当依法拟定征地补偿安置方案，并在拟征收土地所在的乡（镇）和村、村民小组范围内发布征地补偿安置公告。
机构身份与应办事项记录
-/
def check_0cca74435909_32 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "依法拟定征地补偿安置方案，并在拟征收土地所在的乡（镇）和村、村民小组范围内发布征地补偿安置公告", .duty⟩
theorem rule_0cca74435909_32 (e : Evidence) :
    review check_0cca74435909_32 e = finding check_0cca74435909_32.role true ↔ e.sameCase = true ∧
    e.identity check_0cca74435909_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0cca74435909_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0cca74435909_32.office check_0cca74435909_32.remit = .yes :=
  seen_iff check_0cca74435909_32 e
example : tests check_0cca74435909_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第三十三条（节选）　设区的市、县（市、区）人民政府或者其指定的部门应当依法与拟征收土地的所有权人、使用权人签订征地补偿安置协议。
机构身份与应办事项记录
-/
def check_0cca74435909_33 : Rule :=
  ⟨"设区的市、县（市、区）人民政府或者其指定的部门", "依法与拟征收土地的所有权人、使用权人签订征地补偿安置协议", .duty⟩
theorem rule_0cca74435909_33 (e : Evidence) :
    review check_0cca74435909_33 e = finding check_0cca74435909_33.role true ↔ e.sameCase = true ∧
    e.identity check_0cca74435909_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0cca74435909_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0cca74435909_33.office check_0cca74435909_33.remit = .yes :=
  seen_iff check_0cca74435909_33 e
example : tests check_0cca74435909_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第三十六条（节选）　设区的市、县（市、区）人民政府应当依法及时足额支付土地补偿费、安置补助费以及农村村民住宅、其他地上附着物和青苗等的补偿费用，并安排被征地农民的社会保障费用。
机构身份与应办事项记录
-/
def check_0cca74435909_36 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "依法及时足额支付土地补偿费、安置补助费以及农村村民住宅、其他地上附着物和青苗等的补偿费用，并安排被征地农民的社会保障费用", .duty⟩
theorem rule_0cca74435909_36 (e : Evidence) :
    review check_0cca74435909_36 e = finding check_0cca74435909_36.role true ↔ e.sameCase = true ∧
    e.identity check_0cca74435909_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0cca74435909_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0cca74435909_36.office check_0cca74435909_36.remit = .yes :=
  seen_iff check_0cca74435909_36 e
example : tests check_0cca74435909_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第四十七条（节选）　设区的市、县（市）人民政府应当落实国家乡村振兴战略，依法保障乡（镇）企业、乡（镇）村公共设施、公益事业建设用地需求。
机构身份与应办事项记录
-/
def check_0cca74435909_47 : Rule :=
  ⟨"设区的市、县（市）人民政府", "落实国家乡村振兴战略，依法保障乡（镇）企业、乡（镇）村公共设施、公益事业建设用地需求", .duty⟩
theorem rule_0cca74435909_47 (e : Evidence) :
    review check_0cca74435909_47 e = finding check_0cca74435909_47.role true ↔ e.sameCase = true ∧
    e.identity check_0cca74435909_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0cca74435909_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0cca74435909_47.office check_0cca74435909_47.remit = .yes :=
  seen_iff check_0cca74435909_47 e
example : tests check_0cca74435909_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第四十八条（节选）　县级以上人民政府应当采取措施，统筹推进集体经营性建设用地以出让、出租等方式交由单位或者个人有偿使用，具体条件、程序等依照有关法律、行政法规的规定执行。
机构身份与应办事项记录
-/
def check_0cca74435909_48 : Rule :=
  ⟨"县级以上人民政府", "采取措施，统筹推进集体经营性建设用地以出让、出租等方式交由单位或者个人有偿使用，具体条件、程序等依照有关法律、行政法规的规定执行", .duty⟩
theorem rule_0cca74435909_48 (e : Evidence) :
    review check_0cca74435909_48 e = finding check_0cca74435909_48.role true ↔ e.sameCase = true ∧
    e.identity check_0cca74435909_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0cca74435909_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0cca74435909_48.office check_0cca74435909_48.remit = .yes :=
  seen_iff check_0cca74435909_48 e
example : tests check_0cca74435909_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第五十四条（节选）　县级以上人民政府负责土地储备工作的机构按照分级管理原则，做好本行政区域土地的储备和前期开发、管护等工作。
机构身份与职责记录
-/
def check_0cca74435909_54 : Rule :=
  ⟨"县级以上人民政府", "土地储备工作的机构按照分级管理原则，做好本行政区域土地的储备和前期开发、管护等工作", .responsible⟩
theorem rule_0cca74435909_54 (e : Evidence) :
    review check_0cca74435909_54 e = finding check_0cca74435909_54.role true ↔ e.sameCase = true ∧
    e.identity check_0cca74435909_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0cca74435909_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0cca74435909_54.office check_0cca74435909_54.remit = .yes :=
  seen_iff check_0cca74435909_54 e
example : tests check_0cca74435909_54 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第五十六条（节选）　设区的市、县（市、区）人民政府应当组织乡（镇）人民政府、街道办事处和自然资源、农业农村、林业等主管部门，建立土地执法动态巡查制度，运用卫星遥感等技术手段，及时发现并依法制止土地违法行为。
机构身份与应办事项记录
-/
def check_0cca74435909_56 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "组织乡（镇）人民政府、街道办事处和自然资源、农业农村、林业等主管部门，建立土地执法动态巡查制度，运用卫星遥感等技术手段，及时发现并依法制止土地违法行为", .duty⟩
theorem rule_0cca74435909_56 (e : Evidence) :
    review check_0cca74435909_56 e = finding check_0cca74435909_56.role true ↔ e.sameCase = true ∧
    e.identity check_0cca74435909_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0cca74435909_56.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0cca74435909_56.office check_0cca74435909_56.remit = .yes :=
  seen_iff check_0cca74435909_56 e
example : tests check_0cca74435909_56 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b22dd887a0c35
原文节选
第五十七条（节选）　县级以上人民政府自然资源主管部门应当会同同级农业农村、林业等有关主管部门建立土地执法部门协作、区域协作机制，通过信息共享、情况通报、联合执法等形式开展监督检查工作。
机构身份与应办事项记录
-/
def check_0cca74435909_57 : Rule :=
  ⟨"县级以上人民政府自然资源主管部门", "会同同级农业农村、林业等有关主管部门建立土地执法部门协作、区域协作机制，通过信息共享、情况通报、联合执法等形式开展监督检查工作", .duty⟩
theorem rule_0cca74435909_57 (e : Evidence) :
    review check_0cca74435909_57 e = finding check_0cca74435909_57.role true ↔ e.sameCase = true ∧
    e.identity check_0cca74435909_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0cca74435909_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0cca74435909_57.office check_0cca74435909_57.remit = .yes :=
  seen_iff check_0cca74435909_57 e
example : tests check_0cca74435909_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第五条（节选）　各级人民政府应当对本行政区域内的土壤污染防治和安全利用负责。
机构身份与应办事项记录
-/
def check_47c7ed41ecfb_5 : Rule :=
  ⟨"各级人民政府", "对本行政区域内的土壤污染防治和安全利用负责", .duty⟩
theorem rule_47c7ed41ecfb_5 (e : Evidence) :
    review check_47c7ed41ecfb_5 e = finding check_47c7ed41ecfb_5.role true ↔ e.sameCase = true ∧
    e.identity check_47c7ed41ecfb_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_47c7ed41ecfb_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_47c7ed41ecfb_5.office check_47c7ed41ecfb_5.remit = .yes :=
  seen_iff check_47c7ed41ecfb_5 e
example : tests check_47c7ed41ecfb_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第六条（节选）　县级以上人民政府应当加强对土壤污染防治工作的领导，建立土壤污染防治综合协调机制，研究解决土壤污染防治工作的重大问题，制定和落实土壤污染防治规划、政策和措施。
机构身份与应办事项记录
-/
def check_47c7ed41ecfb_6 : Rule :=
  ⟨"县级以上人民政府", "加强对土壤污染防治工作的领导，建立土壤污染防治综合协调机制，研究解决土壤污染防治工作的重大问题，制定和落实土壤污染防治规划、政策和措施", .duty⟩
theorem rule_47c7ed41ecfb_6 (e : Evidence) :
    review check_47c7ed41ecfb_6 e = finding check_47c7ed41ecfb_6.role true ↔ e.sameCase = true ∧
    e.identity check_47c7ed41ecfb_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_47c7ed41ecfb_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_47c7ed41ecfb_6.office check_47c7ed41ecfb_6.remit = .yes :=
  seen_iff check_47c7ed41ecfb_6 e
example : tests check_47c7ed41ecfb_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第十条（节选）　县级以上人民政府应当将土壤污染防治工作纳入国民经济和社会发展规划、环境保护规划。
机构身份与应办事项记录
-/
def check_47c7ed41ecfb_10 : Rule :=
  ⟨"县级以上人民政府", "将土壤污染防治工作纳入国民经济和社会发展规划、环境保护规划", .duty⟩
theorem rule_47c7ed41ecfb_10 (e : Evidence) :
    review check_47c7ed41ecfb_10 e = finding check_47c7ed41ecfb_10.role true ↔ e.sameCase = true ∧
    e.identity check_47c7ed41ecfb_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_47c7ed41ecfb_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_47c7ed41ecfb_10.office check_47c7ed41ecfb_10.remit = .yes :=
  seen_iff check_47c7ed41ecfb_10 e
example : tests check_47c7ed41ecfb_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第十一条（节选）　县级人民政府应当依据土壤污染防治规划，编制土壤污染防治实施方案。
机构身份与应办事项记录
-/
def check_47c7ed41ecfb_11 : Rule :=
  ⟨"县级人民政府", "依据土壤污染防治规划，编制土壤污染防治实施方案", .duty⟩
theorem rule_47c7ed41ecfb_11 (e : Evidence) :
    review check_47c7ed41ecfb_11 e = finding check_47c7ed41ecfb_11.role true ↔ e.sameCase = true ∧
    e.identity check_47c7ed41ecfb_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_47c7ed41ecfb_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_47c7ed41ecfb_11.office check_47c7ed41ecfb_11.remit = .yes :=
  seen_iff check_47c7ed41ecfb_11 e
example : tests check_47c7ed41ecfb_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第十五条（节选）　县级以上人民政府应当加强发展规划和建设项目布局论证，根据土壤等环境质量状况和环境承载能力，合理确定主体功能区功能定位、空间布局，科学规划产业布局。
机构身份与应办事项记录
-/
def check_47c7ed41ecfb_15 : Rule :=
  ⟨"县级以上人民政府", "加强发展规划和建设项目布局论证，根据土壤等环境质量状况和环境承载能力，合理确定主体功能区功能定位、空间布局，科学规划产业布局", .duty⟩
theorem rule_47c7ed41ecfb_15 (e : Evidence) :
    review check_47c7ed41ecfb_15 e = finding check_47c7ed41ecfb_15.role true ↔ e.sameCase = true ∧
    e.identity check_47c7ed41ecfb_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_47c7ed41ecfb_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_47c7ed41ecfb_15.office check_47c7ed41ecfb_15.remit = .yes :=
  seen_iff check_47c7ed41ecfb_15 e
example : tests check_47c7ed41ecfb_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第三十七条（节选）　县级以上人民政府应当依法将符合条件的优先保护类耕地划为永久基本农田，并依法实施严格保护，确保耕地总量不减少、质量有提高。
机构身份与应办事项记录
-/
def check_47c7ed41ecfb_37 : Rule :=
  ⟨"县级以上人民政府", "依法将符合条件的优先保护类耕地划为永久基本农田，并依法实施严格保护，确保耕地总量不减少、质量有提高", .duty⟩
theorem rule_47c7ed41ecfb_37 (e : Evidence) :
    review check_47c7ed41ecfb_37 e = finding check_47c7ed41ecfb_37.role true ↔ e.sameCase = true ∧
    e.identity check_47c7ed41ecfb_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_47c7ed41ecfb_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_47c7ed41ecfb_37.office check_47c7ed41ecfb_37.remit = .yes :=
  seen_iff check_47c7ed41ecfb_37 e
example : tests check_47c7ed41ecfb_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第四十一条（节选）　县级以上人民政府农业农村、林业主管部门应当会同生态环境、自然资源主管部门加强监督检查，督促土壤污染责任人落实相关风险管控措施。
机构身份与应办事项记录
-/
def check_47c7ed41ecfb_41 : Rule :=
  ⟨"县级以上人民政府农业农村、林业主管部门", "会同生态环境、自然资源主管部门加强监督检查，督促土壤污染责任人落实相关风险管控措施", .duty⟩
theorem rule_47c7ed41ecfb_41 (e : Evidence) :
    review check_47c7ed41ecfb_41 e = finding check_47c7ed41ecfb_41.role true ↔ e.sameCase = true ∧
    e.identity check_47c7ed41ecfb_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_47c7ed41ecfb_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_47c7ed41ecfb_41.office check_47c7ed41ecfb_41.remit = .yes :=
  seen_iff check_47c7ed41ecfb_41 e
example : tests check_47c7ed41ecfb_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第四十三条（节选）　县级以上人民政府应当实施非农建设用地占用耕地耕作层土壤剥离利用制度。
机构身份与应办事项记录
-/
def check_47c7ed41ecfb_43 : Rule :=
  ⟨"县级以上人民政府", "实施非农建设用地占用耕地耕作层土壤剥离利用制度", .duty⟩
theorem rule_47c7ed41ecfb_43 (e : Evidence) :
    review check_47c7ed41ecfb_43 e = finding check_47c7ed41ecfb_43.role true ↔ e.sameCase = true ∧
    e.identity check_47c7ed41ecfb_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_47c7ed41ecfb_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_47c7ed41ecfb_43.office check_47c7ed41ecfb_43.remit = .yes :=
  seen_iff check_47c7ed41ecfb_43 e
example : tests check_47c7ed41ecfb_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c238f161792
原文节选
第五十二条（节选）　各级人民政府应当加强土壤污染防治的资金保障，建立政府、社会、企业共同参与的土壤污染防治多元化投入与保障机制。
机构身份与应办事项记录
-/
def check_47c7ed41ecfb_52 : Rule :=
  ⟨"各级人民政府", "加强土壤污染防治的资金保障，建立政府、社会、企业共同参与的土壤污染防治多元化投入与保障机制", .duty⟩
theorem rule_47c7ed41ecfb_52 (e : Evidence) :
    review check_47c7ed41ecfb_52 e = finding check_47c7ed41ecfb_52.role true ↔ e.sameCase = true ∧
    e.identity check_47c7ed41ecfb_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_47c7ed41ecfb_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_47c7ed41ecfb_52.office check_47c7ed41ecfb_52.remit = .yes :=
  seen_iff check_47c7ed41ecfb_52 e
example : tests check_47c7ed41ecfb_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第四条（节选）　县级以上人民政府应当加强对地方金融工作的组织领导，建立健全地方金融监督管理体制，履行地方金融监督管理和风险防范与处置责任，协调解决地方金融工作中的重大问题，有效防范和化解金融风险。
机构身份与应办事项记录
-/
def check_5d3eb1b531dd_4 : Rule :=
  ⟨"县级以上人民政府", "加强对地方金融工作的组织领导，建立健全地方金融监督管理体制，履行地方金融监督管理和风险防范与处置责任，协调解决地方金融工作中的重大问题，有效防范和化解金融风险", .duty⟩
theorem rule_5d3eb1b531dd_4 (e : Evidence) :
    review check_5d3eb1b531dd_4 e = finding check_5d3eb1b531dd_4.role true ↔ e.sameCase = true ∧
    e.identity check_5d3eb1b531dd_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d3eb1b531dd_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d3eb1b531dd_4.office check_5d3eb1b531dd_4.remit = .yes :=
  seen_iff check_5d3eb1b531dd_4 e
example : tests check_5d3eb1b531dd_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第六条（节选）　县级以上人民政府以及地方金融监督管理部门和其他有关部门应当加强金融法律法规以及有关知识的宣传，提高公众金融知识水平和风险防范意识，引导金融消费者和投资者根据自身风险承受能力和金融产品风险特征理性消费和投资。
机构身份与应办事项记录
-/
def check_5d3eb1b531dd_6 : Rule :=
  ⟨"县级以上人民政府以及地方金融监督管理部门和其他有关部门", "加强金融法律法规以及有关知识的宣传，提高公众金融知识水平和风险防范意识，引导金融消费者和投资者根据自身风险承受能力和金融产品风险特征理性消费和投资", .duty⟩
theorem rule_5d3eb1b531dd_6 (e : Evidence) :
    review check_5d3eb1b531dd_6 e = finding check_5d3eb1b531dd_6.role true ↔ e.sameCase = true ∧
    e.identity check_5d3eb1b531dd_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d3eb1b531dd_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d3eb1b531dd_6.office check_5d3eb1b531dd_6.remit = .yes :=
  seen_iff check_5d3eb1b531dd_6 e
example : tests check_5d3eb1b531dd_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第九条（节选）　地方金融组织应当按照审慎经营的要求，建立健全风险管理、内部控制、资产质量、风险准备、风险集中、信息披露、关联交易、资产流动性等业务规则和管理制度。
机构身份与应办事项记录
-/
def check_5d3eb1b531dd_9 : Rule :=
  ⟨"地方金融组织", "按照审慎经营的要求，建立健全风险管理、内部控制、资产质量、风险准备、风险集中、信息披露、关联交易、资产流动性等业务规则和管理制度", .duty⟩
theorem rule_5d3eb1b531dd_9 (e : Evidence) :
    review check_5d3eb1b531dd_9 e = finding check_5d3eb1b531dd_9.role true ↔ e.sameCase = true ∧
    e.identity check_5d3eb1b531dd_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d3eb1b531dd_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d3eb1b531dd_9.office check_5d3eb1b531dd_9.remit = .yes :=
  seen_iff check_5d3eb1b531dd_9 e
example : tests check_5d3eb1b531dd_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第十一条（节选）　地方金融组织应当具有适合经营要求的业务、财务信息系统，按照规定向地方金融监督管理部门报送经营报告、财务报告以及注册会计师出具的年度审计报告等文件和资料。
机构身份与应办事项记录
-/
def check_5d3eb1b531dd_11 : Rule :=
  ⟨"地方金融组织", "具有适合经营要求的业务、财务信息系统，按照规定向地方金融监督管理部门报送经营报告、财务报告以及注册会计师出具的年度审计报告等文件和资料", .duty⟩
theorem rule_5d3eb1b531dd_11 (e : Evidence) :
    review check_5d3eb1b531dd_11 e = finding check_5d3eb1b531dd_11.role true ↔ e.sameCase = true ∧
    e.identity check_5d3eb1b531dd_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d3eb1b531dd_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d3eb1b531dd_11.office check_5d3eb1b531dd_11.remit = .yes :=
  seen_iff check_5d3eb1b531dd_11 e
example : tests check_5d3eb1b531dd_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第十三条（节选）　地方金融组织可以依法建立行业自律组织，发挥自律、协调、维权、服务职能，引导地方金融组织合法经营、公平竞争。
机构身份与可选事项记录
-/
def check_5d3eb1b531dd_13 : Rule :=
  ⟨"地方金融组织", "依法建立行业自律组织，发挥自律、协调、维权、服务职能，引导地方金融组织合法经营、公平竞争", .permission⟩
theorem rule_5d3eb1b531dd_13 (e : Evidence) :
    review check_5d3eb1b531dd_13 e = finding check_5d3eb1b531dd_13.role true ↔ e.sameCase = true ∧
    e.identity check_5d3eb1b531dd_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d3eb1b531dd_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d3eb1b531dd_13.office check_5d3eb1b531dd_13.remit = .yes :=
  seen_iff check_5d3eb1b531dd_13 e
example : tests check_5d3eb1b531dd_13 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第十四条（节选）　地方金融监督管理部门可以对地方金融组织清算进行指导和监督。
机构身份与可选事项记录
-/
def check_5d3eb1b531dd_14 : Rule :=
  ⟨"地方金融监督管理部门", "对地方金融组织清算进行指导和监督", .permission⟩
theorem rule_5d3eb1b531dd_14 (e : Evidence) :
    review check_5d3eb1b531dd_14 e = finding check_5d3eb1b531dd_14.role true ↔ e.sameCase = true ∧
    e.identity check_5d3eb1b531dd_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d3eb1b531dd_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d3eb1b531dd_14.office check_5d3eb1b531dd_14.remit = .yes :=
  seen_iff check_5d3eb1b531dd_14 e
example : tests check_5d3eb1b531dd_14 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第十五条（节选）　地方金融监督管理部门应当建立健全监督管理工作制度，强化监督管理能力建设，加强对地方金融组织及其业务活动的非现场监督管理和现场检查，并与有关部门建立监督管理协调机制和信息共享机制。
机构身份与应办事项记录
-/
def check_5d3eb1b531dd_15 : Rule :=
  ⟨"地方金融监督管理部门", "建立健全监督管理工作制度，强化监督管理能力建设，加强对地方金融组织及其业务活动的非现场监督管理和现场检查，并与有关部门建立监督管理协调机制和信息共享机制", .duty⟩
theorem rule_5d3eb1b531dd_15 (e : Evidence) :
    review check_5d3eb1b531dd_15 e = finding check_5d3eb1b531dd_15.role true ↔ e.sameCase = true ∧
    e.identity check_5d3eb1b531dd_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d3eb1b531dd_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d3eb1b531dd_15.office check_5d3eb1b531dd_15.remit = .yes :=
  seen_iff check_5d3eb1b531dd_15 e
example : tests check_5d3eb1b531dd_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第十六条（节选）　地方金融监督管理部门应当加强对投资公司、开展信用互助的农民专业合作社、社会众筹机构等的引导和规范，统筹加强对权益类交易场所的监督管理。
机构身份与应办事项记录
-/
def check_5d3eb1b531dd_16 : Rule :=
  ⟨"地方金融监督管理部门", "加强对投资公司、开展信用互助的农民专业合作社、社会众筹机构等的引导和规范，统筹加强对权益类交易场所的监督管理", .duty⟩
theorem rule_5d3eb1b531dd_16 (e : Evidence) :
    review check_5d3eb1b531dd_16 e = finding check_5d3eb1b531dd_16.role true ↔ e.sameCase = true ∧
    e.identity check_5d3eb1b531dd_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d3eb1b531dd_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d3eb1b531dd_16.office check_5d3eb1b531dd_16.remit = .yes :=
  seen_iff check_5d3eb1b531dd_16 e
example : tests check_5d3eb1b531dd_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第十七条（节选）　地方金融监督管理部门应当根据地方金融组织的类型、经营规模、主要服务对象、内部管理水平、风险状况等实施分类监督管理。
机构身份与应办事项记录
-/
def check_5d3eb1b531dd_17 : Rule :=
  ⟨"地方金融监督管理部门", "根据地方金融组织的类型、经营规模、主要服务对象、内部管理水平、风险状况等实施分类监督管理", .duty⟩
theorem rule_5d3eb1b531dd_17 (e : Evidence) :
    review check_5d3eb1b531dd_17 e = finding check_5d3eb1b531dd_17.role true ↔ e.sameCase = true ∧
    e.identity check_5d3eb1b531dd_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d3eb1b531dd_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d3eb1b531dd_17.office check_5d3eb1b531dd_17.remit = .yes :=
  seen_iff check_5d3eb1b531dd_17 e
example : tests check_5d3eb1b531dd_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第二十三条（节选）　地方金融监督管理部门应当建立健全地方金融组织信用记录制度，按照规定将地方金融组织信用记录纳入市场主体信用信息公示系统和公共信用信息共享平台，并对失信的地方金融组织以及相关人员实施联合惩戒。
机构身份与应办事项记录
-/
def check_5d3eb1b531dd_23 : Rule :=
  ⟨"地方金融监督管理部门", "建立健全地方金融组织信用记录制度，按照规定将地方金融组织信用记录纳入市场主体信用信息公示系统和公共信用信息共享平台，并对失信的地方金融组织以及相关人员实施联合惩戒", .duty⟩
theorem rule_5d3eb1b531dd_23 (e : Evidence) :
    review check_5d3eb1b531dd_23 e = finding check_5d3eb1b531dd_23.role true ↔ e.sameCase = true ∧
    e.identity check_5d3eb1b531dd_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d3eb1b531dd_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d3eb1b531dd_23.office check_5d3eb1b531dd_23.remit = .yes :=
  seen_iff check_5d3eb1b531dd_23 e
example : tests check_5d3eb1b531dd_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第三十条（节选）　金融集聚区所在地人民政府应当加强政策扶持，做好机构培育、市场建设、人才引进、环境营造等工作。
机构身份与应办事项记录
-/
def check_5d3eb1b531dd_30 : Rule :=
  ⟨"金融集聚区所在地人民政府", "加强政策扶持，做好机构培育、市场建设、人才引进、环境营造等工作", .duty⟩
theorem rule_5d3eb1b531dd_30 (e : Evidence) :
    review check_5d3eb1b531dd_30 e = finding check_5d3eb1b531dd_30.role true ↔ e.sameCase = true ∧
    e.identity check_5d3eb1b531dd_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d3eb1b531dd_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d3eb1b531dd_30.office check_5d3eb1b531dd_30.remit = .yes :=
  seen_iff check_5d3eb1b531dd_30 e
example : tests check_5d3eb1b531dd_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第三十一条（节选）　县级以上人民政府应当推动建立和完善主要为民营企业、小微企业和农业、农民、农村经济服务的政府性融资担保体系，建立健全资本金补充、风险补偿等机制，鼓励融资担保公司与银行业金融机构建立合作和担保责任风险分担机制。
机构身份与应办事项记录
-/
def check_5d3eb1b531dd_31 : Rule :=
  ⟨"县级以上人民政府", "推动建立和完善主要为民营企业、小微企业和农业、农民、农村经济服务的政府性融资担保体系，建立健全资本金补充、风险补偿等机制，鼓励融资担保公司与银行业金融机构建立合作和担保责任风险分担机制", .duty⟩
theorem rule_5d3eb1b531dd_31 (e : Evidence) :
    review check_5d3eb1b531dd_31 e = finding check_5d3eb1b531dd_31.role true ↔ e.sameCase = true ∧
    e.identity check_5d3eb1b531dd_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d3eb1b531dd_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d3eb1b531dd_31.office check_5d3eb1b531dd_31.remit = .yes :=
  seen_iff check_5d3eb1b531dd_31 e
example : tests check_5d3eb1b531dd_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第三十五条（节选）　设区的市、县级人民政府地方金融监督管理部门应当及时处置，向本级人民政府、上一级人民政府地方金融监督管理部门报告，并通报所在地中央金融管理部门派出机构。
机构身份与应办事项记录
-/
def check_5d3eb1b531dd_35 : Rule :=
  ⟨"设区的市、县级人民政府地方金融监督管理部门", "及时处置，向本级人民政府、上一级人民政府地方金融监督管理部门报告，并通报所在地中央金融管理部门派出机构", .duty⟩
theorem rule_5d3eb1b531dd_35 (e : Evidence) :
    review check_5d3eb1b531dd_35 e = finding check_5d3eb1b531dd_35.role true ↔ e.sameCase = true ∧
    e.identity check_5d3eb1b531dd_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d3eb1b531dd_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d3eb1b531dd_35.office check_5d3eb1b531dd_35.remit = .yes :=
  seen_iff check_5d3eb1b531dd_35 e
example : tests check_5d3eb1b531dd_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第十二条（节选）　开发主管部门应当根据国民经济和社会发展规划、城市总体规划和土地利用总体规划，会同发展改革、自然资源等部门编制本行政区域房地产开发发展规划，报同级人民政府批准后实施。
机构身份与应办事项记录
-/
def check_9dd09d1d19e5_12 : Rule :=
  ⟨"开发主管部门", "根据国民经济和社会发展规划、城市总体规划和土地利用总体规划，会同发展改革、自然资源等部门编制本行政区域房地产开发发展规划，报同级人民政府批准后实施", .duty⟩
theorem rule_9dd09d1d19e5_12 (e : Evidence) :
    review check_9dd09d1d19e5_12 e = finding check_9dd09d1d19e5_12.role true ↔ e.sameCase = true ∧
    e.identity check_9dd09d1d19e5_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9dd09d1d19e5_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9dd09d1d19e5_12.office check_9dd09d1d19e5_12.remit = .yes :=
  seen_iff check_9dd09d1d19e5_12 e
example : tests check_9dd09d1d19e5_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第十三条（节选）　开发主管部门应当根据房地产发展规划提出年度房地产开发项目，按规定报发展改革行政主管部门审批立项后，纳入固定资产投资计划。
机构身份与应办事项记录
-/
def check_9dd09d1d19e5_13 : Rule :=
  ⟨"开发主管部门", "根据房地产发展规划提出年度房地产开发项目，按规定报发展改革行政主管部门审批立项后，纳入固定资产投资计划", .duty⟩
theorem rule_9dd09d1d19e5_13 (e : Evidence) :
    review check_9dd09d1d19e5_13 e = finding check_9dd09d1d19e5_13.role true ↔ e.sameCase = true ∧
    e.identity check_9dd09d1d19e5_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9dd09d1d19e5_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9dd09d1d19e5_13.office check_9dd09d1d19e5_13.remit = .yes :=
  seen_iff check_9dd09d1d19e5_13 e
example : tests check_9dd09d1d19e5_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第二十条（节选）　勘察、设计、施工、监理等单位应当依据有关法律、法规的规定和合同的约定承担相应的质量责任。
机构身份与应办事项记录
-/
def check_9dd09d1d19e5_20 : Rule :=
  ⟨"勘察、设计、施工、监理等单位", "依据有关法律、法规的规定和合同的约定承担相应的质量责任", .duty⟩
theorem rule_9dd09d1d19e5_20 (e : Evidence) :
    review check_9dd09d1d19e5_20 e = finding check_9dd09d1d19e5_20.role true ↔ e.sameCase = true ∧
    e.identity check_9dd09d1d19e5_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9dd09d1d19e5_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9dd09d1d19e5_20.office check_9dd09d1d19e5_20.remit = .yes :=
  seen_iff check_9dd09d1d19e5_20 e
example : tests check_9dd09d1d19e5_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第二十六条（节选）　开发主管部门应当自受理商品房预售申请之日起十日内，作出是否准予预售的答复。
机构身份与应办事项记录
-/
def check_9dd09d1d19e5_26 : Rule :=
  ⟨"开发主管部门", "自受理商品房预售申请之日起十日内，作出是否准予预售的答复", .duty⟩
theorem rule_9dd09d1d19e5_26 (e : Evidence) :
    review check_9dd09d1d19e5_26 e = finding check_9dd09d1d19e5_26.role true ↔ e.sameCase = true ∧
    e.identity check_9dd09d1d19e5_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9dd09d1d19e5_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9dd09d1d19e5_26.office check_9dd09d1d19e5_26.remit = .yes :=
  seen_iff check_9dd09d1d19e5_26 e
example : tests check_9dd09d1d19e5_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第二十九条（节选）　开发主管部门应当会同有关部门加强对开发企业预售商品房所得款项的使用情况进行监督。
机构身份与应办事项记录
-/
def check_9dd09d1d19e5_29 : Rule :=
  ⟨"开发主管部门", "会同有关部门加强对开发企业预售商品房所得款项的使用情况进行监督", .duty⟩
theorem rule_9dd09d1d19e5_29 (e : Evidence) :
    review check_9dd09d1d19e5_29 e = finding check_9dd09d1d19e5_29.role true ↔ e.sameCase = true ∧
    e.identity check_9dd09d1d19e5_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9dd09d1d19e5_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9dd09d1d19e5_29.office check_9dd09d1d19e5_29.remit = .yes :=
  seen_iff check_9dd09d1d19e5_29 e
example : tests check_9dd09d1d19e5_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e265aa2a9f
原文节选
第三十二条（节选）　开发企业应当将房地产开发项目转让价格和商品房销售价格报价格部门和开发主管部门备案。
机构身份与应办事项记录
-/
def check_9dd09d1d19e5_32 : Rule :=
  ⟨"开发企业", "将房地产开发项目转让价格和商品房销售价格报价格部门和开发主管部门备案", .duty⟩
theorem rule_9dd09d1d19e5_32 (e : Evidence) :
    review check_9dd09d1d19e5_32 e = finding check_9dd09d1d19e5_32.role true ↔ e.sameCase = true ∧
    e.identity check_9dd09d1d19e5_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9dd09d1d19e5_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9dd09d1d19e5_32.office check_9dd09d1d19e5_32.remit = .yes :=
  seen_iff check_9dd09d1d19e5_32 e
example : tests check_9dd09d1d19e5_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第五条（节选）　县级以上人民政府应当加强对本行政区域内城市管理综合执法工作的组织领导，根据区域面积、人口数量、管理需求等状况，合理配置城市管理综合执法人员和执法装备，将城市管理综合执法工作经费纳入同级财政预算，保障城市管理综合执法部门依法履行职责。
机构身份与应办事项记录
-/
def check_168518b7c9d2_5 : Rule :=
  ⟨"县级以上人民政府", "加强对本行政区域内城市管理综合执法工作的组织领导，根据区域面积、人口数量、管理需求等状况，合理配置城市管理综合执法人员和执法装备，将城市管理综合执法工作经费纳入同级财政预算，保障城市管理综合执法部门依法履行职责", .duty⟩
theorem rule_168518b7c9d2_5 (e : Evidence) :
    review check_168518b7c9d2_5 e = finding check_168518b7c9d2_5.role true ↔ e.sameCase = true ∧
    e.identity check_168518b7c9d2_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_168518b7c9d2_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_168518b7c9d2_5.office check_168518b7c9d2_5.remit = .yes :=
  seen_iff check_168518b7c9d2_5 e
example : tests check_168518b7c9d2_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第六条（节选）　设区的市、县（市）人民政府城市管理综合执法部门负责本行政区域内的城市管理综合执法工作。
机构身份与职责记录
-/
def check_168518b7c9d2_6 : Rule :=
  ⟨"设区的市、县（市）人民政府城市管理综合执法部门", "本行政区域内的城市管理综合执法工作", .responsible⟩
theorem rule_168518b7c9d2_6 (e : Evidence) :
    review check_168518b7c9d2_6 e = finding check_168518b7c9d2_6.role true ↔ e.sameCase = true ∧
    e.identity check_168518b7c9d2_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_168518b7c9d2_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_168518b7c9d2_6.office check_168518b7c9d2_6.remit = .yes :=
  seen_iff check_168518b7c9d2_6 e
example : tests check_168518b7c9d2_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第八条（节选）　公民、法人或者其他组织应当支持城市管理综合执法部门的工作，协助城市管理综合执法人员依法行使职权。
机构身份与应办事项记录
-/
def check_168518b7c9d2_8 : Rule :=
  ⟨"公民、法人或者其他组织", "支持城市管理综合执法部门的工作，协助城市管理综合执法人员依法行使职权", .duty⟩
theorem rule_168518b7c9d2_8 (e : Evidence) :
    review check_168518b7c9d2_8 e = finding check_168518b7c9d2_8.role true ↔ e.sameCase = true ∧
    e.identity check_168518b7c9d2_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_168518b7c9d2_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_168518b7c9d2_8.office check_168518b7c9d2_8.remit = .yes :=
  seen_iff check_168518b7c9d2_8 e
example : tests check_168518b7c9d2_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第十条（节选）　城市管理综合执法部门应当建立多种形式的公众参与渠道，听取公民、法人或者其他组织的意见和建议，不断改进和完善执法方式和方法。
机构身份与应办事项记录
-/
def check_168518b7c9d2_10 : Rule :=
  ⟨"城市管理综合执法部门", "建立多种形式的公众参与渠道，听取公民、法人或者其他组织的意见和建议，不断改进和完善执法方式和方法", .duty⟩
theorem rule_168518b7c9d2_10 (e : Evidence) :
    review check_168518b7c9d2_10 e = finding check_168518b7c9d2_10.role true ↔ e.sameCase = true ∧
    e.identity check_168518b7c9d2_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_168518b7c9d2_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_168518b7c9d2_10.office check_168518b7c9d2_10.remit = .yes :=
  seen_iff check_168518b7c9d2_10 e
example : tests check_168518b7c9d2_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第十六条（节选）　城市管理综合执法部门可以根据执法工作需要配备城市管理综合执法协管人员，并建立健全协管人员招聘、管理、薪酬、奖惩、退出等制度。
机构身份与可选事项记录
-/
def check_168518b7c9d2_16 : Rule :=
  ⟨"城市管理综合执法部门", "根据执法工作需要配备城市管理综合执法协管人员，并建立健全协管人员招聘、管理、薪酬、奖惩、退出等制度", .permission⟩
theorem rule_168518b7c9d2_16 (e : Evidence) :
    review check_168518b7c9d2_16 e = finding check_168518b7c9d2_16.role true ↔ e.sameCase = true ∧
    e.identity check_168518b7c9d2_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_168518b7c9d2_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_168518b7c9d2_16.office check_168518b7c9d2_16.remit = .yes :=
  seen_iff check_168518b7c9d2_16 e
example : tests check_168518b7c9d2_16 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第十九条（节选）　城市管理综合执法部门应当依法以文字、音像等形式，对行政执法的启动、调查取证、审核、决定、送达、执行等进行全过程记录，归档保存。
机构身份与应办事项记录
-/
def check_168518b7c9d2_19 : Rule :=
  ⟨"城市管理综合执法部门", "依法以文字、音像等形式，对行政执法的启动、调查取证、审核、决定、送达、执行等进行全过程记录，归档保存", .duty⟩
theorem rule_168518b7c9d2_19 (e : Evidence) :
    review check_168518b7c9d2_19 e = finding check_168518b7c9d2_19.role true ↔ e.sameCase = true ∧
    e.identity check_168518b7c9d2_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_168518b7c9d2_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_168518b7c9d2_19.office check_168518b7c9d2_19.remit = .yes :=
  seen_iff check_168518b7c9d2_19 e
example : tests check_168518b7c9d2_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第二十条（节选）　城市管理综合执法部门应当建立和完善日常巡查制度，整合和利用城市综合管理服务平台，推进城市网格化管理，及时发现、制止和查处城市管理违法行为。
机构身份与应办事项记录
-/
def check_168518b7c9d2_20 : Rule :=
  ⟨"城市管理综合执法部门", "建立和完善日常巡查制度，整合和利用城市综合管理服务平台，推进城市网格化管理，及时发现、制止和查处城市管理违法行为", .duty⟩
theorem rule_168518b7c9d2_20 (e : Evidence) :
    review check_168518b7c9d2_20 e = finding check_168518b7c9d2_20.role true ↔ e.sameCase = true ∧
    e.identity check_168518b7c9d2_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_168518b7c9d2_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_168518b7c9d2_20.office check_168518b7c9d2_20.remit = .yes :=
  seen_iff check_168518b7c9d2_20 e
example : tests check_168518b7c9d2_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第三十四条（节选）　县级以上人民政府可以根据需要组织涉及城市管理的重大专项执法行动。
机构身份与可选事项记录
-/
def check_168518b7c9d2_34 : Rule :=
  ⟨"县级以上人民政府", "根据需要组织涉及城市管理的重大专项执法行动", .permission⟩
theorem rule_168518b7c9d2_34 (e : Evidence) :
    review check_168518b7c9d2_34 e = finding check_168518b7c9d2_34.role true ↔ e.sameCase = true ∧
    e.identity check_168518b7c9d2_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_168518b7c9d2_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_168518b7c9d2_34.office check_168518b7c9d2_34.remit = .yes :=
  seen_iff check_168518b7c9d2_34 e
example : tests check_168518b7c9d2_34 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第三十八条（节选）　城市管理综合执法部门与有关行政主管部门应当建立健全城市管理与执法信息互通共享机制，及时通报行政执法信息和相关行政管理信息。
机构身份与应办事项记录
-/
def check_168518b7c9d2_38 : Rule :=
  ⟨"城市管理综合执法部门与有关行政主管部门", "建立健全城市管理与执法信息互通共享机制，及时通报行政执法信息和相关行政管理信息", .duty⟩
theorem rule_168518b7c9d2_38 (e : Evidence) :
    review check_168518b7c9d2_38 e = finding check_168518b7c9d2_38.role true ↔ e.sameCase = true ∧
    e.identity check_168518b7c9d2_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_168518b7c9d2_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_168518b7c9d2_38.office check_168518b7c9d2_38.remit = .yes :=
  seen_iff check_168518b7c9d2_38 e
example : tests check_168518b7c9d2_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第四十条（节选）　县级以上人民政府应当建立健全执法监督制度，加强对城市管理综合执法工作的监督。
机构身份与应办事项记录
-/
def check_168518b7c9d2_40 : Rule :=
  ⟨"县级以上人民政府", "建立健全执法监督制度，加强对城市管理综合执法工作的监督", .duty⟩
theorem rule_168518b7c9d2_40 (e : Evidence) :
    review check_168518b7c9d2_40 e = finding check_168518b7c9d2_40.role true ↔ e.sameCase = true ∧
    e.identity check_168518b7c9d2_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_168518b7c9d2_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_168518b7c9d2_40.office check_168518b7c9d2_40.remit = .yes :=
  seen_iff check_168518b7c9d2_40 e
example : tests check_168518b7c9d2_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第六条（节选）　外商投资企业应当在筹建企业的同时筹建工会，最迟在开业一年内建立工会。
机构身份与应办事项记录
-/
def check_56290dbb403d_6 : Rule :=
  ⟨"外商投资企业", "在筹建企业的同时筹建工会，最迟在开业一年内建立工会", .duty⟩
theorem rule_56290dbb403d_6 (e : Evidence) :
    review check_56290dbb403d_6 e = finding check_56290dbb403d_6.role true ↔ e.sameCase = true ∧
    e.identity check_56290dbb403d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_56290dbb403d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_56290dbb403d_6.office check_56290dbb403d_6.remit = .yes :=
  seen_iff check_56290dbb403d_6 e
example : tests check_56290dbb403d_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第十七条（节选）　外商投资企业工会有权代表职工与投资经营者举行劳资协商会议，就职工的雇用、解雇、劳动报酬、福利待遇、劳动保护、劳动保险、培训和奖惩等事项进行协商谈判，协调劳资关系。
机构身份与权利行使记录
-/
def check_56290dbb403d_17 : Rule :=
  ⟨"外商投资企业工会", "代表职工与投资经营者举行劳资协商会议，就职工的雇用、解雇、劳动报酬、福利待遇、劳动保护、劳动保险、培训和奖惩等事项进行协商谈判，协调劳资关系", .entitlement⟩
theorem rule_56290dbb403d_17 (e : Evidence) :
    review check_56290dbb403d_17 e = finding check_56290dbb403d_17.role true ↔ e.sameCase = true ∧
    e.identity check_56290dbb403d_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_56290dbb403d_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_56290dbb403d_17.office check_56290dbb403d_17.remit = .yes :=
  seen_iff check_56290dbb403d_17 e
example : tests check_56290dbb403d_17 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第二十二条（节选）　外商投资企业应当严格执行我国现行的工时制度和休假制度。
机构身份与应办事项记录
-/
def check_56290dbb403d_22 : Rule :=
  ⟨"外商投资企业", "严格执行我国现行的工时制度和休假制度", .duty⟩
theorem rule_56290dbb403d_22 (e : Evidence) :
    review check_56290dbb403d_22 e = finding check_56290dbb403d_22.role true ↔ e.sameCase = true ∧
    e.identity check_56290dbb403d_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_56290dbb403d_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_56290dbb403d_22.office check_56290dbb403d_22.remit = .yes :=
  seen_iff check_56290dbb403d_22 e
example : tests check_56290dbb403d_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第二十四条（节选）　外商投资企业工会应当教育职工遵守国家的法律、法规，履行劳动合同，遵守劳动纪律和企业的各项制度。
机构身份与应办事项记录
-/
def check_56290dbb403d_24 : Rule :=
  ⟨"外商投资企业工会", "教育职工遵守国家的法律、法规，履行劳动合同，遵守劳动纪律和企业的各项制度", .duty⟩
theorem rule_56290dbb403d_24 (e : Evidence) :
    review check_56290dbb403d_24 e = finding check_56290dbb403d_24.role true ↔ e.sameCase = true ∧
    e.identity check_56290dbb403d_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_56290dbb403d_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_56290dbb403d_24.office check_56290dbb403d_24.remit = .yes :=
  seen_iff check_56290dbb403d_24 e
example : tests check_56290dbb403d_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第二十五条（节选）　外商投资企业工会应当支持企业的合法经营、管理，组织职工开展劳动竞赛、合理化建议、技术革新和技术协作等活动，协助企业完成生产经营任务，促进企业提高经济效益。
机构身份与应办事项记录
-/
def check_56290dbb403d_25 : Rule :=
  ⟨"外商投资企业工会", "支持企业的合法经营、管理，组织职工开展劳动竞赛、合理化建议、技术革新和技术协作等活动，协助企业完成生产经营任务，促进企业提高经济效益", .duty⟩
theorem rule_56290dbb403d_25 (e : Evidence) :
    review check_56290dbb403d_25 e = finding check_56290dbb403d_25.role true ↔ e.sameCase = true ∧
    e.identity check_56290dbb403d_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_56290dbb403d_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_56290dbb403d_25.office check_56290dbb403d_25.remit = .yes :=
  seen_iff check_56290dbb403d_25 e
example : tests check_56290dbb403d_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第二十七条（节选）　外商投资企业工会应当关心职工的文化生活，组织职工开展健康的业余文娱、体育活动。
机构身份与应办事项记录
-/
def check_56290dbb403d_27 : Rule :=
  ⟨"外商投资企业工会", "关心职工的文化生活，组织职工开展健康的业余文娱、体育活动", .duty⟩
theorem rule_56290dbb403d_27 (e : Evidence) :
    review check_56290dbb403d_27 e = finding check_56290dbb403d_27.role true ↔ e.sameCase = true ∧
    e.identity check_56290dbb403d_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_56290dbb403d_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_56290dbb403d_27.office check_56290dbb403d_27.remit = .yes :=
  seen_iff check_56290dbb403d_27 e
example : tests check_56290dbb403d_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第二十八条（节选）　外商投资企业工会应当协助和监督企业合理使用职工奖励基金、福利基金，办好职工集体福利事业。
机构身份与应办事项记录
-/
def check_56290dbb403d_28 : Rule :=
  ⟨"外商投资企业工会", "协助和监督企业合理使用职工奖励基金、福利基金，办好职工集体福利事业", .duty⟩
theorem rule_56290dbb403d_28 (e : Evidence) :
    review check_56290dbb403d_28 e = finding check_56290dbb403d_28.role true ↔ e.sameCase = true ∧
    e.identity check_56290dbb403d_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_56290dbb403d_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_56290dbb403d_28.office check_56290dbb403d_28.remit = .yes :=
  seen_iff check_56290dbb403d_28 e
example : tests check_56290dbb403d_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e56ce32479
原文节选
第二十九条（节选）　外商投资企业应当为工会办公和开展活动，提供必要的物质条件。
机构身份与应办事项记录
-/
def check_56290dbb403d_29 : Rule :=
  ⟨"外商投资企业", "为工会办公和开展活动，提供必要的物质条件", .duty⟩
theorem rule_56290dbb403d_29 (e : Evidence) :
    review check_56290dbb403d_29 e = finding check_56290dbb403d_29.role true ↔ e.sameCase = true ∧
    e.identity check_56290dbb403d_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_56290dbb403d_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_56290dbb403d_29.office check_56290dbb403d_29.remit = .yes :=
  seen_iff check_56290dbb403d_29 e
example : tests check_56290dbb403d_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ea5c1105be9
原文节选
第八条（节选）　县级以上人民政府应当加强多元化解矛盾纠纷工作的组织协调，将多元化解矛盾纠纷工作纳入国民经济和社会发展规划、法治政府建设规划，指导、督促有关部门履行化解矛盾纠纷工作职责，加强非诉讼与诉讼解决方式的衔接，制定鼓励社会组织、引导社会资源参与化解矛盾纠纷的政策措施，建立健全跨区域、跨部门、跨行业的协调会商机制，及时妥善化解矛盾纠纷。
机构身份与应办事项记录
-/
def check_e482dc81a3c5_8 : Rule :=
  ⟨"县级以上人民政府", "加强多元化解矛盾纠纷工作的组织协调，将多元化解矛盾纠纷工作纳入国民经济和社会发展规划、法治政府建设规划，指导、督促有关部门履行化解矛盾纠纷工作职责，加强非诉讼与诉讼解决方式的衔接，制定鼓励社会组织、引导社会资源参与化解矛盾纠纷的政策措施，建立健全跨区域、跨部门、跨行业的协调会商机制，及时妥善化解矛盾纠纷", .duty⟩
theorem rule_e482dc81a3c5_8 (e : Evidence) :
    review check_e482dc81a3c5_8 e = finding check_e482dc81a3c5_8.role true ↔ e.sameCase = true ∧
    e.identity check_e482dc81a3c5_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e482dc81a3c5_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e482dc81a3c5_8.office check_e482dc81a3c5_8.remit = .yes :=
  seen_iff check_e482dc81a3c5_8 e
example : tests check_e482dc81a3c5_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
