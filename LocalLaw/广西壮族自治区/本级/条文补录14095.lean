import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第二十四条（节选）　县级以上人民政府应当统筹整合各类政府性资金，通过贷款贴息、担保费补贴等方式，扶持投资者融资和发展。
机构身份与应办事项记录
-/
def check_589507efeda6_24 : Rule :=
  ⟨"县级以上人民政府", "统筹整合各类政府性资金，通过贷款贴息、担保费补贴等方式，扶持投资者融资和发展", .duty⟩
theorem rule_589507efeda6_24 (e : Evidence) :
    review check_589507efeda6_24 e = finding check_589507efeda6_24.role true ↔ e.sameCase = true ∧
    e.identity check_589507efeda6_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_589507efeda6_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_589507efeda6_24.office check_589507efeda6_24.remit = .yes :=
  seen_iff check_589507efeda6_24 e
example : tests check_589507efeda6_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第二十六条（节选）　县级以上人民政府可以建立政府与企业相互交流制度，通过政府部门派员入驻重点企业、重点企业的人员到政府部门跟班学习等形式，推动形成良性互动的政商关系。
机构身份与可选事项记录
-/
def check_589507efeda6_26 : Rule :=
  ⟨"县级以上人民政府", "建立政府与企业相互交流制度，通过政府部门派员入驻重点企业、重点企业的人员到政府部门跟班学习等形式，推动形成良性互动的政商关系", .permission⟩
theorem rule_589507efeda6_26 (e : Evidence) :
    review check_589507efeda6_26 e = finding check_589507efeda6_26.role true ↔ e.sameCase = true ∧
    e.identity check_589507efeda6_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_589507efeda6_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_589507efeda6_26.office check_589507efeda6_26.remit = .yes :=
  seen_iff check_589507efeda6_26 e
example : tests check_589507efeda6_26 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第二十七条（节选）　县级以上人民政府应当组织本级负责投资促进工作的机构、其他有关部门和园区管理机构，建立健全投资项目引荐、落地实施、全程代办、跟踪服务机制，及时协调解决项目推进中遇到的困难和问题。
机构身份与应办事项记录
-/
def check_589507efeda6_27 : Rule :=
  ⟨"县级以上人民政府", "组织本级负责投资促进工作的机构、其他有关部门和园区管理机构，建立健全投资项目引荐、落地实施、全程代办、跟踪服务机制，及时协调解决项目推进中遇到的困难和问题", .duty⟩
theorem rule_589507efeda6_27 (e : Evidence) :
    review check_589507efeda6_27 e = finding check_589507efeda6_27.role true ↔ e.sameCase = true ∧
    e.identity check_589507efeda6_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_589507efeda6_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_589507efeda6_27.office check_589507efeda6_27.remit = .yes :=
  seen_iff check_589507efeda6_27 e
example : tests check_589507efeda6_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第三十七条（节选）　县级以上人民政府应当建立健全投诉举报制度，设立投资投诉举报平台，通过政务服务便民热线，向社会公开投诉举报的渠道，受理并及时办理有关投资的投诉举报。
机构身份与应办事项记录
-/
def check_589507efeda6_37 : Rule :=
  ⟨"县级以上人民政府", "建立健全投诉举报制度，设立投资投诉举报平台，通过政务服务便民热线，向社会公开投诉举报的渠道，受理并及时办理有关投资的投诉举报", .duty⟩
theorem rule_589507efeda6_37 (e : Evidence) :
    review check_589507efeda6_37 e = finding check_589507efeda6_37.role true ↔ e.sameCase = true ∧
    e.identity check_589507efeda6_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_589507efeda6_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_589507efeda6_37.office check_589507efeda6_37.remit = .yes :=
  seen_iff check_589507efeda6_37 e
example : tests check_589507efeda6_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第四十条（节选）　上级人民政府应当对未依照本条例规定履行投资促进职责和年度投资促进考评不合格的下一级人民政府主要负责人进行约谈。
机构身份与应办事项记录
-/
def check_589507efeda6_40 : Rule :=
  ⟨"上级人民政府", "对未依照本条例规定履行投资促进职责和年度投资促进考评不合格的下一级人民政府主要负责人进行约谈", .duty⟩
theorem rule_589507efeda6_40 (e : Evidence) :
    review check_589507efeda6_40 e = finding check_589507efeda6_40.role true ↔ e.sameCase = true ∧
    e.identity check_589507efeda6_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_589507efeda6_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_589507efeda6_40.office check_589507efeda6_40.remit = .yes :=
  seen_iff check_589507efeda6_40 e
example : tests check_589507efeda6_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第四十四条（节选）　县级以上人民政府应当定期清理违约的投资项目，对根本违约或者因客观条件变化无法实现的投资项目，依法执行退出机制，确保要素资源有效利用。
机构身份与应办事项记录
-/
def check_589507efeda6_44 : Rule :=
  ⟨"县级以上人民政府", "定期清理违约的投资项目，对根本违约或者因客观条件变化无法实现的投资项目，依法执行退出机制，确保要素资源有效利用", .duty⟩
theorem rule_589507efeda6_44 (e : Evidence) :
    review check_589507efeda6_44 e = finding check_589507efeda6_44.role true ↔ e.sameCase = true ∧
    e.identity check_589507efeda6_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_589507efeda6_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_589507efeda6_44.office check_589507efeda6_44.remit = .yes :=
  seen_iff check_589507efeda6_44 e
example : tests check_589507efeda6_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第四条（节选）　各级人民政府应当落实抗旱工作行政首长负责制，建立健全统一指挥、部门协作、分级负责、属地管理、社会参与的抗旱工作机制。
机构身份与应办事项记录
-/
def check_3c0ff846b905_4 : Rule :=
  ⟨"各级人民政府", "落实抗旱工作行政首长负责制，建立健全统一指挥、部门协作、分级负责、属地管理、社会参与的抗旱工作机制", .duty⟩
theorem rule_3c0ff846b905_4 (e : Evidence) :
    review check_3c0ff846b905_4 e = finding check_3c0ff846b905_4.role true ↔ e.sameCase = true ∧
    e.identity check_3c0ff846b905_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3c0ff846b905_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3c0ff846b905_4.office check_3c0ff846b905_4.remit = .yes :=
  seen_iff check_3c0ff846b905_4 e
example : tests check_3c0ff846b905_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第五条（节选）　村民委员会、居民委员会和抗旱服务组织应当协助当地人民政府开展抗旱减灾工作。
机构身份与应办事项记录
-/
def check_3c0ff846b905_5 : Rule :=
  ⟨"村民委员会、居民委员会和抗旱服务组织", "协助当地人民政府开展抗旱减灾工作", .duty⟩
theorem rule_3c0ff846b905_5 (e : Evidence) :
    review check_3c0ff846b905_5 e = finding check_3c0ff846b905_5.role true ↔ e.sameCase = true ∧
    e.identity check_3c0ff846b905_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3c0ff846b905_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3c0ff846b905_5.office check_3c0ff846b905_5.remit = .yes :=
  seen_iff check_3c0ff846b905_5 e
example : tests check_3c0ff846b905_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第七条（节选）　县级以上人民政府防汛抗旱指挥机构应当建立抗旱督察体系，完善抗旱督察工作制度。
机构身份与应办事项记录
-/
def check_3c0ff846b905_7 : Rule :=
  ⟨"县级以上人民政府防汛抗旱指挥机构", "建立抗旱督察体系，完善抗旱督察工作制度", .duty⟩
theorem rule_3c0ff846b905_7 (e : Evidence) :
    review check_3c0ff846b905_7 e = finding check_3c0ff846b905_7.role true ↔ e.sameCase = true ∧
    e.identity check_3c0ff846b905_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3c0ff846b905_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3c0ff846b905_7.office check_3c0ff846b905_7.remit = .yes :=
  seen_iff check_3c0ff846b905_7 e
example : tests check_3c0ff846b905_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第九条（节选）　县级以上人民政府水行政主管部门应当会同同级有关部门编制本行政区域抗旱规划，报本级人民政府批准后实施，并抄送上一级人民政府水行政主管部门。
机构身份与应办事项记录
-/
def check_3c0ff846b905_9 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "会同同级有关部门编制本行政区域抗旱规划，报本级人民政府批准后实施，并抄送上一级人民政府水行政主管部门", .duty⟩
theorem rule_3c0ff846b905_9 (e : Evidence) :
    review check_3c0ff846b905_9 e = finding check_3c0ff846b905_9.role true ↔ e.sameCase = true ∧
    e.identity check_3c0ff846b905_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3c0ff846b905_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3c0ff846b905_9.office check_3c0ff846b905_9.remit = .yes :=
  seen_iff check_3c0ff846b905_9 e
example : tests check_3c0ff846b905_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第十二条（节选）　县级以上人民政府应当采取政策引导、资金补助等形式，鼓励、扶持社会组织和个人建设、经营、管理抗旱工程设施。
机构身份与应办事项记录
-/
def check_3c0ff846b905_12 : Rule :=
  ⟨"县级以上人民政府", "采取政策引导、资金补助等形式，鼓励、扶持社会组织和个人建设、经营、管理抗旱工程设施", .duty⟩
theorem rule_3c0ff846b905_12 (e : Evidence) :
    review check_3c0ff846b905_12 e = finding check_3c0ff846b905_12.role true ↔ e.sameCase = true ∧
    e.identity check_3c0ff846b905_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3c0ff846b905_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3c0ff846b905_12.office check_3c0ff846b905_12.remit = .yes :=
  seen_iff check_3c0ff846b905_12 e
example : tests check_3c0ff846b905_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第十五条（节选）　县级以上人民政府防汛抗旱指挥机构应当根据成员单位提供的天气、雨情、水情、水质、墒情、农情和供水用水等信息，组织有关部门开展旱情、灾情会商，对旱情、灾情发展趋势作出预测和评估，为抗旱指挥决策提供依据。
机构身份与应办事项记录
-/
def check_3c0ff846b905_15 : Rule :=
  ⟨"县级以上人民政府防汛抗旱指挥机构", "根据成员单位提供的天气、雨情、水情、水质、墒情、农情和供水用水等信息，组织有关部门开展旱情、灾情会商，对旱情、灾情发展趋势作出预测和评估，为抗旱指挥决策提供依据", .duty⟩
theorem rule_3c0ff846b905_15 (e : Evidence) :
    review check_3c0ff846b905_15 e = finding check_3c0ff846b905_15.role true ↔ e.sameCase = true ∧
    e.identity check_3c0ff846b905_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3c0ff846b905_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3c0ff846b905_15.office check_3c0ff846b905_15.remit = .yes :=
  seen_iff check_3c0ff846b905_15 e
example : tests check_3c0ff846b905_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829206f6bf3
原文节选
第十八条（节选）　流域梯级水电站的管理单位必须保证必要的下泄流量，保障下游抗旱用水。
机构身份与应办事项记录
-/
def check_3c0ff846b905_18 : Rule :=
  ⟨"流域梯级水电站的管理单位", "保证必要的下泄流量，保障下游抗旱用水", .duty⟩
theorem rule_3c0ff846b905_18 (e : Evidence) :
    review check_3c0ff846b905_18 e = finding check_3c0ff846b905_18.role true ↔ e.sameCase = true ∧
    e.identity check_3c0ff846b905_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3c0ff846b905_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3c0ff846b905_18.office check_3c0ff846b905_18.remit = .yes :=
  seen_iff check_3c0ff846b905_18 e
example : tests check_3c0ff846b905_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第四条（节选）　设区的市、县（市）财政部门负责本级收据的领核、稽查和使用监督管理工作。
机构身份与职责记录
-/
def check_a4b86dedb239_4 : Rule :=
  ⟨"设区的市、县（市）财政部门", "本级收据的领核、稽查和使用监督管理工作", .responsible⟩
theorem rule_a4b86dedb239_4 (e : Evidence) :
    review check_a4b86dedb239_4 e = finding check_a4b86dedb239_4.role true ↔ e.sameCase = true ∧
    e.identity check_a4b86dedb239_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a4b86dedb239_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a4b86dedb239_4.office check_a4b86dedb239_4.remit = .yes :=
  seen_iff check_a4b86dedb239_4 e
example : tests check_a4b86dedb239_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区收据管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0746172037db
原文节选
第二十四条（节选）　各级财政部门应当建立健全收据的稽查制度。
机构身份与应办事项记录
-/
def check_a4b86dedb239_24 : Rule :=
  ⟨"各级财政部门", "建立健全收据的稽查制度", .duty⟩
theorem rule_a4b86dedb239_24 (e : Evidence) :
    review check_a4b86dedb239_24 e = finding check_a4b86dedb239_24.role true ↔ e.sameCase = true ∧
    e.identity check_a4b86dedb239_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a4b86dedb239_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a4b86dedb239_24.office check_a4b86dedb239_24.remit = .yes :=
  seen_iff check_a4b86dedb239_24 e
example : tests check_a4b86dedb239_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第五条（节选）　各级人民政府应当加强政府非税收入管理，将政府非税收入纳入综合财政预算，统筹安排，严格实行收支两条线管理。
机构身份与应办事项记录
-/
def check_875437753adb_5 : Rule :=
  ⟨"各级人民政府", "加强政府非税收入管理，将政府非税收入纳入综合财政预算，统筹安排，严格实行收支两条线管理", .duty⟩
theorem rule_875437753adb_5 (e : Evidence) :
    review check_875437753adb_5 e = finding check_875437753adb_5.role true ↔ e.sameCase = true ∧
    e.identity check_875437753adb_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_875437753adb_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_875437753adb_5.office check_875437753adb_5.remit = .yes :=
  seen_iff check_875437753adb_5 e
example : tests check_875437753adb_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第六条（节选）　县级以上人民政府财政部门主管政府非税收入。
机构身份与职责记录
-/
def check_875437753adb_6 : Rule :=
  ⟨"县级以上人民政府财政部门", "政府非税收入", .responsible⟩
theorem rule_875437753adb_6 (e : Evidence) :
    review check_875437753adb_6 e = finding check_875437753adb_6.role true ↔ e.sameCase = true ∧
    e.identity check_875437753adb_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_875437753adb_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_875437753adb_6.office check_875437753adb_6.remit = .yes :=
  seen_iff check_875437753adb_6 e
example : tests check_875437753adb_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第二十条（节选）　县级以上人民政府应当向本级人民代表大会及其常务委员会报告政府非税收入征收、管理、审计情况，接受本级人民代表大会及其常务委员会的监督。
机构身份与应办事项记录
-/
def check_875437753adb_20 : Rule :=
  ⟨"县级以上人民政府", "向本级人民代表大会及其常务委员会报告政府非税收入征收、管理、审计情况，接受本级人民代表大会及其常务委员会的监督", .duty⟩
theorem rule_875437753adb_20 (e : Evidence) :
    review check_875437753adb_20 e = finding check_875437753adb_20.role true ↔ e.sameCase = true ∧
    e.identity check_875437753adb_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_875437753adb_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_875437753adb_20.office check_875437753adb_20.remit = .yes :=
  seen_iff check_875437753adb_20 e
example : tests check_875437753adb_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128493bb10838
原文节选
第二十二条（节选）　县级以上人民政府审计、物价、监察等部门应当按照各自的职责，依法做好政府非税收入的有关监督工作。
机构身份与应办事项记录
-/
def check_875437753adb_22 : Rule :=
  ⟨"县级以上人民政府审计、物价、监察等部门", "按照各自的职责，依法做好政府非税收入的有关监督工作", .duty⟩
theorem rule_875437753adb_22 (e : Evidence) :
    review check_875437753adb_22 e = finding check_875437753adb_22.role true ↔ e.sameCase = true ∧
    e.identity check_875437753adb_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_875437753adb_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_875437753adb_22.office check_875437753adb_22.remit = .yes :=
  seen_iff check_875437753adb_22 e
example : tests check_875437753adb_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第五条（节选）　县级以上人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，并将文明行为促进工作所需经费纳入预算，推动文明行为促进工作与经济社会协调发展。
机构身份与应办事项记录
-/
def check_641e3d33b94c_5 : Rule :=
  ⟨"县级以上人民政府", "将文明行为促进工作纳入国民经济和社会发展规划，并将文明行为促进工作所需经费纳入预算，推动文明行为促进工作与经济社会协调发展", .duty⟩
theorem rule_641e3d33b94c_5 (e : Evidence) :
    review check_641e3d33b94c_5 e = finding check_641e3d33b94c_5.role true ↔ e.sameCase = true ∧
    e.identity check_641e3d33b94c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_641e3d33b94c_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_641e3d33b94c_5.office check_641e3d33b94c_5.remit = .yes :=
  seen_iff check_641e3d33b94c_5 e
example : tests check_641e3d33b94c_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当按照上级人民政府和精神文明建设工作机构要求，做好本辖区文明行为促进工作。
机构身份与应办事项记录
-/
def check_641e3d33b94c_7 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "按照上级人民政府和精神文明建设工作机构要求，做好本辖区文明行为促进工作", .duty⟩
theorem rule_641e3d33b94c_7 (e : Evidence) :
    review check_641e3d33b94c_7 e = finding check_641e3d33b94c_7.role true ↔ e.sameCase = true ∧
    e.identity check_641e3d33b94c_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_641e3d33b94c_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_641e3d33b94c_7.office check_641e3d33b94c_7.remit = .yes :=
  seen_iff check_641e3d33b94c_7 e
example : tests check_641e3d33b94c_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第九条（节选）　县级以上人民政府及其有关部门应当建立不文明行为举报、投诉、查处制度，公布举报投诉电话、信箱等，及时受理、查处不文明行为，将受理、查处情况反馈实名举报人、投诉人。
机构身份与应办事项记录
-/
def check_641e3d33b94c_9 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "建立不文明行为举报、投诉、查处制度，公布举报投诉电话、信箱等，及时受理、查处不文明行为，将受理、查处情况反馈实名举报人、投诉人", .duty⟩
theorem rule_641e3d33b94c_9 (e : Evidence) :
    review check_641e3d33b94c_9 e = finding check_641e3d33b94c_9.role true ↔ e.sameCase = true ∧
    e.identity check_641e3d33b94c_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_641e3d33b94c_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_641e3d33b94c_9.office check_641e3d33b94c_9.remit = .yes :=
  seen_iff check_641e3d33b94c_9 e
example : tests check_641e3d33b94c_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第三十条（节选）　供水、供电、燃气、银行、邮政、通信等经营者应当根据经营服务范围和规模，合理布局服务网点，规范设置服务窗口，及时有序为经营服务对象办理相关业务。
机构身份与应办事项记录
-/
def check_641e3d33b94c_30 : Rule :=
  ⟨"供水、供电、燃气、银行、邮政、通信等经营者", "根据经营服务范围和规模，合理布局服务网点，规范设置服务窗口，及时有序为经营服务对象办理相关业务", .duty⟩
theorem rule_641e3d33b94c_30 (e : Evidence) :
    review check_641e3d33b94c_30 e = finding check_641e3d33b94c_30.role true ↔ e.sameCase = true ∧
    e.identity check_641e3d33b94c_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_641e3d33b94c_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_641e3d33b94c_30.office check_641e3d33b94c_30.remit = .yes :=
  seen_iff check_641e3d33b94c_30 e
example : tests check_641e3d33b94c_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第三十三条（节选）　邮政、快递业务经营者应当遵守邮政、快递服务管理规定，及时准确安全送达邮件，不损毁寄递物品，不收集、泄露、买卖寄件人和收件人信息。
机构身份与应办事项记录
-/
def check_641e3d33b94c_33 : Rule :=
  ⟨"邮政、快递业务经营者", "遵守邮政、快递服务管理规定，及时准确安全送达邮件，不损毁寄递物品，不收集、泄露、买卖寄件人和收件人信息", .duty⟩
theorem rule_641e3d33b94c_33 (e : Evidence) :
    review check_641e3d33b94c_33 e = finding check_641e3d33b94c_33.role true ↔ e.sameCase = true ∧
    e.identity check_641e3d33b94c_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_641e3d33b94c_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_641e3d33b94c_33.office check_641e3d33b94c_33.remit = .yes :=
  seen_iff check_641e3d33b94c_33 e
example : tests check_641e3d33b94c_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第三十五条（节选）　县级以上人民政府及有关部门、精神文明建设工作机构应当建立健全文明行为表彰奖励制度。
机构身份与应办事项记录
-/
def check_641e3d33b94c_35 : Rule :=
  ⟨"县级以上人民政府及有关部门、精神文明建设工作机构", "建立健全文明行为表彰奖励制度", .duty⟩
theorem rule_641e3d33b94c_35 (e : Evidence) :
    review check_641e3d33b94c_35 e = finding check_641e3d33b94c_35.role true ↔ e.sameCase = true ∧
    e.identity check_641e3d33b94c_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_641e3d33b94c_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_641e3d33b94c_35.office check_641e3d33b94c_35.remit = .yes :=
  seen_iff check_641e3d33b94c_35 e
example : tests check_641e3d33b94c_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第三十六条（节选）　县级以上人民政府及有关部门应当支持依法建立志愿服务组织，建立志愿服务激励嘉许、适度回馈制度，鼓励和支持单位和个人依法从事志愿服务。
机构身份与应办事项记录
-/
def check_641e3d33b94c_36 : Rule :=
  ⟨"县级以上人民政府及有关部门", "支持依法建立志愿服务组织，建立志愿服务激励嘉许、适度回馈制度，鼓励和支持单位和个人依法从事志愿服务", .duty⟩
theorem rule_641e3d33b94c_36 (e : Evidence) :
    review check_641e3d33b94c_36 e = finding check_641e3d33b94c_36.role true ↔ e.sameCase = true ∧
    e.identity check_641e3d33b94c_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_641e3d33b94c_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_641e3d33b94c_36.office check_641e3d33b94c_36.remit = .yes :=
  seen_iff check_641e3d33b94c_36 e
example : tests check_641e3d33b94c_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第四十三条（节选）　县级以上人民政府应当组织开展文明城市、卫生城市、环境保护模范城市等创建活动，加强城市规划建设管理，保护城市历史文化和特色风貌，创造美丽整洁的生活环境、规范有序的社会秩序、丰富多彩的文化生活，提供便捷高效的公共服务，促进城市文明和谐宜居。
机构身份与应办事项记录
-/
def check_641e3d33b94c_43 : Rule :=
  ⟨"县级以上人民政府", "组织开展文明城市、卫生城市、环境保护模范城市等创建活动，加强城市规划建设管理，保护城市历史文化和特色风貌，创造美丽整洁的生活环境、规范有序的社会秩序、丰富多彩的文化生活，提供便捷高效的公共服务，促进城市文明和谐宜居", .duty⟩
theorem rule_641e3d33b94c_43 (e : Evidence) :
    review check_641e3d33b94c_43 e = finding check_641e3d33b94c_43.role true ↔ e.sameCase = true ∧
    e.identity check_641e3d33b94c_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_641e3d33b94c_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_641e3d33b94c_43.office check_641e3d33b94c_43.remit = .yes :=
  seen_iff check_641e3d33b94c_43 e
example : tests check_641e3d33b94c_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第四十九条（节选）　设区的市人民政府可以根据本市文明行为促进工作的现状和目标，依照本条例确定实施重点治理的时段和区域，并制定相应的工作方案向社会公布。
机构身份与可选事项记录
-/
def check_641e3d33b94c_49 : Rule :=
  ⟨"设区的市人民政府", "根据本市文明行为促进工作的现状和目标，依照本条例确定实施重点治理的时段和区域，并制定相应的工作方案向社会公布", .permission⟩
theorem rule_641e3d33b94c_49 (e : Evidence) :
    review check_641e3d33b94c_49 e = finding check_641e3d33b94c_49.role true ↔ e.sameCase = true ∧
    e.identity check_641e3d33b94c_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_641e3d33b94c_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_641e3d33b94c_49.office check_641e3d33b94c_49.remit = .yes :=
  seen_iff check_641e3d33b94c_49 e
example : tests check_641e3d33b94c_49 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第五十条（节选）　设区的市、县级人民政府可以根据文明行为促进工作需要，确定需要列入重点治理清单的其他不文明行为。
机构身份与可选事项记录
-/
def check_641e3d33b94c_50 : Rule :=
  ⟨"设区的市、县级人民政府", "根据文明行为促进工作需要，确定需要列入重点治理清单的其他不文明行为", .permission⟩
theorem rule_641e3d33b94c_50 (e : Evidence) :
    review check_641e3d33b94c_50 e = finding check_641e3d33b94c_50.role true ↔ e.sameCase = true ∧
    e.identity check_641e3d33b94c_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_641e3d33b94c_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_641e3d33b94c_50.office check_641e3d33b94c_50.remit = .yes :=
  seen_iff check_641e3d33b94c_50 e
example : tests check_641e3d33b94c_50 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第五十五条（节选）　各级人民政府及有关部门、精神文明建设工作机构应当积极创新基层思想政治和精神文明建设的工作载体，通过道德讲堂、新时代文明实践中心（所、站）建设等方式，开展中华优秀传统文化、传统美德、社会公德、职业道德、家庭美德、个人品德以及法律法规等宣传教育，培育和引导公民养成文明行为习惯，树立科学精神，自觉远离封建迷信及其他低俗活动。
机构身份与应办事项记录
-/
def check_641e3d33b94c_55 : Rule :=
  ⟨"各级人民政府及有关部门、精神文明建设工作机构", "积极创新基层思想政治和精神文明建设的工作载体，通过道德讲堂、新时代文明实践中心（所、站）建设等方式，开展中华优秀传统文化、传统美德、社会公德、职业道德、家庭美德、个人品德以及法律法规等宣传教育，培育和引导公民养成文明行为习惯，树立科学精神，自觉远离封建迷信及其他低俗活动", .duty⟩
theorem rule_641e3d33b94c_55 (e : Evidence) :
    review check_641e3d33b94c_55 e = finding check_641e3d33b94c_55.role true ↔ e.sameCase = true ∧
    e.identity check_641e3d33b94c_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_641e3d33b94c_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_641e3d33b94c_55.office check_641e3d33b94c_55.remit = .yes :=
  seen_iff check_641e3d33b94c_55 e
example : tests check_641e3d33b94c_55 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第五十六条（节选）　各级人民政府及有关部门、精神文明建设工作机构应当指导、支持行业协会、基层自治组织、住宅小区等，依法制定服务规范、自律章程、村规民约、业主公约等自律自治规范，推动相关单位、行业和基层文明行为促进工作。
机构身份与应办事项记录
-/
def check_641e3d33b94c_56 : Rule :=
  ⟨"各级人民政府及有关部门、精神文明建设工作机构", "指导、支持行业协会、基层自治组织、住宅小区等，依法制定服务规范、自律章程、村规民约、业主公约等自律自治规范，推动相关单位、行业和基层文明行为促进工作", .duty⟩
theorem rule_641e3d33b94c_56 (e : Evidence) :
    review check_641e3d33b94c_56 e = finding check_641e3d33b94c_56.role true ↔ e.sameCase = true ∧
    e.identity check_641e3d33b94c_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_641e3d33b94c_56.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_641e3d33b94c_56.office check_641e3d33b94c_56.remit = .yes :=
  seen_iff check_641e3d33b94c_56 e
example : tests check_641e3d33b94c_56 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016ccbe0b2a511c2
原文节选
第六十四条（节选）　县级以上人大常委会、乡镇人大主席团应当通过听取和审议专项工作报告、开展执法检查等方式，依法对本级人民政府文明行为促进工作进行监督。
机构身份与应办事项记录
-/
def check_641e3d33b94c_64 : Rule :=
  ⟨"县级以上人大常委会、乡镇人大主席团", "通过听取和审议专项工作报告、开展执法检查等方式，依法对本级人民政府文明行为促进工作进行监督", .duty⟩
theorem rule_641e3d33b94c_64 (e : Evidence) :
    review check_641e3d33b94c_64 e = finding check_641e3d33b94c_64.role true ↔ e.sameCase = true ∧
    e.identity check_641e3d33b94c_64.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_641e3d33b94c_64.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_641e3d33b94c_64.office check_641e3d33b94c_64.remit = .yes :=
  seen_iff check_641e3d33b94c_64 e
example : tests check_641e3d33b94c_64 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第三条（节选）　各级人民政府负责本行政区域内的文物保护工作。
机构身份与职责记录
-/
def check_9a7551d8aa07_3 : Rule :=
  ⟨"各级人民政府", "本行政区域内的文物保护工作", .responsible⟩
theorem rule_9a7551d8aa07_3 (e : Evidence) :
    review check_9a7551d8aa07_3 e = finding check_9a7551d8aa07_3.role true ↔ e.sameCase = true ∧
    e.identity check_9a7551d8aa07_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9a7551d8aa07_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9a7551d8aa07_3.office check_9a7551d8aa07_3.remit = .yes :=
  seen_iff check_9a7551d8aa07_3 e
example : tests check_9a7551d8aa07_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第五条（节选）　各级人民政府以及有关部门应当加强文物保护的宣传教育，提高全民文物保护的意识。
机构身份与应办事项记录
-/
def check_9a7551d8aa07_5 : Rule :=
  ⟨"各级人民政府以及有关部门", "加强文物保护的宣传教育，提高全民文物保护的意识", .duty⟩
theorem rule_9a7551d8aa07_5 (e : Evidence) :
    review check_9a7551d8aa07_5 e = finding check_9a7551d8aa07_5.role true ↔ e.sameCase = true ∧
    e.identity check_9a7551d8aa07_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9a7551d8aa07_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9a7551d8aa07_5.office check_9a7551d8aa07_5.remit = .yes :=
  seen_iff check_9a7551d8aa07_5 e
example : tests check_9a7551d8aa07_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第十二条（节选）　全国重点文物保护单位不得拆除，需要迁移的由自治区人民政府报国务院批准。
机构身份与禁止事项记录
-/
def check_9a7551d8aa07_12 : Rule :=
  ⟨"全国重点文物保护单位", "拆除，需要迁移的由自治区人民政府报国务院批准", .prohibition⟩
theorem rule_9a7551d8aa07_12 (e : Evidence) :
    review check_9a7551d8aa07_12 e = finding check_9a7551d8aa07_12.role true ↔ e.sameCase = true ∧
    e.identity check_9a7551d8aa07_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9a7551d8aa07_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9a7551d8aa07_12.office check_9a7551d8aa07_12.remit = .yes :=
  seen_iff check_9a7551d8aa07_12 e
example : tests check_9a7551d8aa07_12 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第二十二条（节选）　县级以上人民政府可以根据本地实际建立博物馆。
机构身份与可选事项记录
-/
def check_9a7551d8aa07_22 : Rule :=
  ⟨"县级以上人民政府", "根据本地实际建立博物馆", .permission⟩
theorem rule_9a7551d8aa07_22 (e : Evidence) :
    review check_9a7551d8aa07_22 e = finding check_9a7551d8aa07_22.role true ↔ e.sameCase = true ∧
    e.identity check_9a7551d8aa07_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9a7551d8aa07_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9a7551d8aa07_22.office check_9a7551d8aa07_22.remit = .yes :=
  seen_iff check_9a7551d8aa07_22 e
example : tests check_9a7551d8aa07_22 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第二十五条（节选）　文物收藏单位应当自征集活动结束之日起三个月内，将文物征集情况报自治区人民政府文物行政部门。
机构身份与应办事项记录
-/
def check_9a7551d8aa07_25 : Rule :=
  ⟨"文物收藏单位", "自征集活动结束之日起三个月内，将文物征集情况报自治区人民政府文物行政部门", .duty⟩
theorem rule_9a7551d8aa07_25 (e : Evidence) :
    review check_9a7551d8aa07_25 e = finding check_9a7551d8aa07_25.role true ↔ e.sameCase = true ∧
    e.identity check_9a7551d8aa07_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9a7551d8aa07_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9a7551d8aa07_25.office check_9a7551d8aa07_25.remit = .yes :=
  seen_iff check_9a7551d8aa07_25 e
example : tests check_9a7551d8aa07_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第二十七条（节选）　县级以上人民政府应当组织编制文物保护单位的保护规划。
机构身份与应办事项记录
-/
def check_9a7551d8aa07_27 : Rule :=
  ⟨"县级以上人民政府", "组织编制文物保护单位的保护规划", .duty⟩
theorem rule_9a7551d8aa07_27 (e : Evidence) :
    review check_9a7551d8aa07_27 e = finding check_9a7551d8aa07_27.role true ↔ e.sameCase = true ∧
    e.identity check_9a7551d8aa07_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9a7551d8aa07_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9a7551d8aa07_27.office check_9a7551d8aa07_27.remit = .yes :=
  seen_iff check_9a7551d8aa07_27 e
example : tests check_9a7551d8aa07_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第四条（节选）　各级人民政府应当加强对发展新型墙体材料工作的领导和协调，将发展新型墙体材料工作纳入国民经济和社会发展规划，采取有效措施促进新型墙体材料发展。
机构身份与应办事项记录
-/
def check_e11178799758_4 : Rule :=
  ⟨"各级人民政府", "加强对发展新型墙体材料工作的领导和协调，将发展新型墙体材料工作纳入国民经济和社会发展规划，采取有效措施促进新型墙体材料发展", .duty⟩
theorem rule_e11178799758_4 (e : Evidence) :
    review check_e11178799758_4 e = finding check_e11178799758_4.role true ↔ e.sameCase = true ∧
    e.identity check_e11178799758_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e11178799758_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e11178799758_4.office check_e11178799758_4.remit = .yes :=
  seen_iff check_e11178799758_4 e
example : tests check_e11178799758_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第九条（节选）　现有粘土砖生产企业应当逐步转产新型墙体材料。
机构身份与应办事项记录
-/
def check_e11178799758_9 : Rule :=
  ⟨"现有粘土砖生产企业", "逐步转产新型墙体材料", .duty⟩
theorem rule_e11178799758_9 (e : Evidence) :
    review check_e11178799758_9 e = finding check_e11178799758_9.role true ↔ e.sameCase = true ∧
    e.identity check_e11178799758_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e11178799758_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e11178799758_9.office check_e11178799758_9.remit = .yes :=
  seen_iff check_e11178799758_9 e
example : tests check_e11178799758_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第十条（节选）　现有粘土砖生产企业不得擅自扩大粘土采掘用地范围。
机构身份与禁止事项记录
-/
def check_e11178799758_10 : Rule :=
  ⟨"现有粘土砖生产企业", "擅自扩大粘土采掘用地范围", .prohibition⟩
theorem rule_e11178799758_10 (e : Evidence) :
    review check_e11178799758_10 e = finding check_e11178799758_10.role true ↔ e.sameCase = true ∧
    e.identity check_e11178799758_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e11178799758_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e11178799758_10.office check_e11178799758_10.remit = .yes :=
  seen_iff check_e11178799758_10 e
example : tests check_e11178799758_10 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第十四条（节选）　县级以上住房城乡建设行政主管部门以及墙体材料改革管理机构应当组织编制和实施发展新型墙体材料规划，指导新型墙体材料科研、生产和推广应用。
机构身份与应办事项记录
-/
def check_e11178799758_14 : Rule :=
  ⟨"县级以上住房城乡建设行政主管部门以及墙体材料改革管理机构", "组织编制和实施发展新型墙体材料规划，指导新型墙体材料科研、生产和推广应用", .duty⟩
theorem rule_e11178799758_14 (e : Evidence) :
    review check_e11178799758_14 e = finding check_e11178799758_14.role true ↔ e.sameCase = true ∧
    e.identity check_e11178799758_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e11178799758_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e11178799758_14.office check_e11178799758_14.remit = .yes :=
  seen_iff check_e11178799758_14 e
example : tests check_e11178799758_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第十六条（节选）　墙体材料生产企业应当将其名称、地址、生产条件、工艺和设备状况等情况向当地墙体材料改革管理机构备案。
机构身份与应办事项记录
-/
def check_e11178799758_16 : Rule :=
  ⟨"墙体材料生产企业", "将其名称、地址、生产条件、工艺和设备状况等情况向当地墙体材料改革管理机构备案", .duty⟩
theorem rule_e11178799758_16 (e : Evidence) :
    review check_e11178799758_16 e = finding check_e11178799758_16.role true ↔ e.sameCase = true ∧
    e.identity check_e11178799758_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e11178799758_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e11178799758_16.office check_e11178799758_16.remit = .yes :=
  seen_iff check_e11178799758_16 e
example : tests check_e11178799758_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d3e268bc4718
原文节选
第二十条（节选）　设计单位应当按照本条例规定，在建筑工程设计中采用新型墙体材料。
机构身份与应办事项记录
-/
def check_e11178799758_20 : Rule :=
  ⟨"设计单位", "按照本条例规定，在建筑工程设计中采用新型墙体材料", .duty⟩
theorem rule_e11178799758_20 (e : Evidence) :
    review check_e11178799758_20 e = finding check_e11178799758_20.role true ↔ e.sameCase = true ∧
    e.identity check_e11178799758_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e11178799758_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e11178799758_20.office check_e11178799758_20.remit = .yes :=
  seen_iff check_e11178799758_20 e
example : tests check_e11178799758_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第四条（节选）　县级以上人民政府应当加强对旅游工作的组织和领导，将旅游业发展纳入国民经济和社会发展规划，建立健全旅游业发展综合协调机制和激励机制，加大对旅游业的资金投入和政策扶持,加强旅游公共服务体系建设，促进旅游业与相关产业融合发展。
机构身份与应办事项记录
-/
def check_568236a136d9_4 : Rule :=
  ⟨"县级以上人民政府", "加强对旅游工作的组织和领导，将旅游业发展纳入国民经济和社会发展规划，建立健全旅游业发展综合协调机制和激励机制，加大对旅游业的资金投入和政策扶持,加强旅游公共服务体系建设，促进旅游业与相关产业融合发展", .duty⟩
theorem rule_568236a136d9_4 (e : Evidence) :
    review check_568236a136d9_4 e = finding check_568236a136d9_4.role true ↔ e.sameCase = true ∧
    e.identity check_568236a136d9_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_568236a136d9_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_568236a136d9_4.office check_568236a136d9_4.remit = .yes :=
  seen_iff check_568236a136d9_4 e
example : tests check_568236a136d9_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第五条（节选）　县级以上人民政府旅游主管部门负责本行政区域旅游业的指导、协调、管理、服务和监督工作，县级以上人民政府其他有关部门按照各自职责做好旅游工作。
机构身份与职责记录
-/
def check_568236a136d9_5 : Rule :=
  ⟨"县级以上人民政府旅游主管部门", "本行政区域旅游业的指导、协调、管理、服务和监督工作，县级以上人民政府其他有关部门按照各自职责做好旅游工作", .responsible⟩
theorem rule_568236a136d9_5 (e : Evidence) :
    review check_568236a136d9_5 e = finding check_568236a136d9_5.role true ↔ e.sameCase = true ∧
    e.identity check_568236a136d9_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_568236a136d9_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_568236a136d9_5.office check_568236a136d9_5.remit = .yes :=
  seen_iff check_568236a136d9_5 e
example : tests check_568236a136d9_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第十三条（节选）　县级以上人民政府应当结合实际，对涉及景区的道路交通、安全保障、环境卫生、供水供电、自然环境和文化遗产保护等配套设施的建设给予支持。
机构身份与应办事项记录
-/
def check_568236a136d9_13 : Rule :=
  ⟨"县级以上人民政府", "结合实际，对涉及景区的道路交通、安全保障、环境卫生、供水供电、自然环境和文化遗产保护等配套设施的建设给予支持", .duty⟩
theorem rule_568236a136d9_13 (e : Evidence) :
    review check_568236a136d9_13 e = finding check_568236a136d9_13.role true ↔ e.sameCase = true ∧
    e.identity check_568236a136d9_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_568236a136d9_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_568236a136d9_13.office check_568236a136d9_13.remit = .yes :=
  seen_iff check_568236a136d9_13 e
example : tests check_568236a136d9_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第十五条（节选）　县级以上人民政府应当逐步完善旅游公共服务体系，为旅游者提供高效的信息咨询、安全保障、公共交通等服务。
机构身份与应办事项记录
-/
def check_568236a136d9_15 : Rule :=
  ⟨"县级以上人民政府", "逐步完善旅游公共服务体系，为旅游者提供高效的信息咨询、安全保障、公共交通等服务", .duty⟩
theorem rule_568236a136d9_15 (e : Evidence) :
    review check_568236a136d9_15 e = finding check_568236a136d9_15.role true ↔ e.sameCase = true ∧
    e.identity check_568236a136d9_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_568236a136d9_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_568236a136d9_15.office check_568236a136d9_15.remit = .yes :=
  seen_iff check_568236a136d9_15 e
example : tests check_568236a136d9_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第十六条（节选）　县级以上人民政府旅游主管部门应当建立和完善旅游宣传推广体系，全面拓展旅游市场。
机构身份与应办事项记录
-/
def check_568236a136d9_16 : Rule :=
  ⟨"县级以上人民政府旅游主管部门", "建立和完善旅游宣传推广体系，全面拓展旅游市场", .duty⟩
theorem rule_568236a136d9_16 (e : Evidence) :
    review check_568236a136d9_16 e = finding check_568236a136d9_16.role true ↔ e.sameCase = true ∧
    e.identity check_568236a136d9_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_568236a136d9_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_568236a136d9_16.office check_568236a136d9_16.remit = .yes :=
  seen_iff check_568236a136d9_16 e
example : tests check_568236a136d9_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第十八条（节选）　县级以上人民政府应当创新旅游投融资平台，鼓励和支持金融机构开发针对旅游企业、旅游项目和旅游者的信贷产品、融资授信、融资担保和支付结算等金融服务，扩大旅游投融资渠道。
机构身份与应办事项记录
-/
def check_568236a136d9_18 : Rule :=
  ⟨"县级以上人民政府", "创新旅游投融资平台，鼓励和支持金融机构开发针对旅游企业、旅游项目和旅游者的信贷产品、融资授信、融资担保和支付结算等金融服务，扩大旅游投融资渠道", .duty⟩
theorem rule_568236a136d9_18 (e : Evidence) :
    review check_568236a136d9_18 e = finding check_568236a136d9_18.role true ↔ e.sameCase = true ∧
    e.identity check_568236a136d9_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_568236a136d9_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_568236a136d9_18.office check_568236a136d9_18.remit = .yes :=
  seen_iff check_568236a136d9_18 e
example : tests check_568236a136d9_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第十九条（节选）　县级以上人民政府应当推进旅游服务标准化建设。
机构身份与应办事项记录
-/
def check_568236a136d9_19 : Rule :=
  ⟨"县级以上人民政府", "推进旅游服务标准化建设", .duty⟩
theorem rule_568236a136d9_19 (e : Evidence) :
    review check_568236a136d9_19 e = finding check_568236a136d9_19.role true ↔ e.sameCase = true ∧
    e.identity check_568236a136d9_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_568236a136d9_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_568236a136d9_19.office check_568236a136d9_19.remit = .yes :=
  seen_iff check_568236a136d9_19 e
example : tests check_568236a136d9_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第二十二条（节选）　县级以上人民政府应当组织对本级政府编制的旅游发展规划和旅游专项规划的执行情况进行评估，并向社会公布。
机构身份与应办事项记录
-/
def check_568236a136d9_22 : Rule :=
  ⟨"县级以上人民政府", "组织对本级政府编制的旅游发展规划和旅游专项规划的执行情况进行评估，并向社会公布", .duty⟩
theorem rule_568236a136d9_22 (e : Evidence) :
    review check_568236a136d9_22 e = finding check_568236a136d9_22.role true ↔ e.sameCase = true ∧
    e.identity check_568236a136d9_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_568236a136d9_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_568236a136d9_22.office check_568236a136d9_22.remit = .yes :=
  seen_iff check_568236a136d9_22 e
example : tests check_568236a136d9_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第二十三条（节选）　县级以上人民政府旅游主管部门负责组织对本行政区域的旅游资源进行普查、评估、登记，建立旅游资源信息库，及时更新信息，向同级人民政府有关部门通报并向社会公布。
机构身份与职责记录
-/
def check_568236a136d9_23 : Rule :=
  ⟨"县级以上人民政府旅游主管部门", "组织对本行政区域的旅游资源进行普查、评估、登记，建立旅游资源信息库，及时更新信息，向同级人民政府有关部门通报并向社会公布", .responsible⟩
theorem rule_568236a136d9_23 (e : Evidence) :
    review check_568236a136d9_23 e = finding check_568236a136d9_23.role true ↔ e.sameCase = true ∧
    e.identity check_568236a136d9_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_568236a136d9_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_568236a136d9_23.office check_568236a136d9_23.remit = .yes :=
  seen_iff check_568236a136d9_23 e
example : tests check_568236a136d9_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第二十四条（节选）　县级以上人民政府旅游主管部门会同有关部门负责指导、协调、监督本行政区域内旅游资源的保护、开发和利用。
机构身份与职责记录
-/
def check_568236a136d9_24 : Rule :=
  ⟨"县级以上人民政府旅游主管部门会同有关部门", "指导、协调、监督本行政区域内旅游资源的保护、开发和利用", .responsible⟩
theorem rule_568236a136d9_24 (e : Evidence) :
    review check_568236a136d9_24 e = finding check_568236a136d9_24.role true ↔ e.sameCase = true ∧
    e.identity check_568236a136d9_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_568236a136d9_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_568236a136d9_24.office check_568236a136d9_24.remit = .yes :=
  seen_iff check_568236a136d9_24 e
example : tests check_568236a136d9_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第三十条（节选）　红色旅游资源丰富的设区的市和县级人民政府负责组织统筹协调本行政区域红色旅游发展，改善红色旅游基础设施。
机构身份与职责记录
-/
def check_568236a136d9_30 : Rule :=
  ⟨"红色旅游资源丰富的设区的市和县级人民政府", "组织统筹协调本行政区域红色旅游发展，改善红色旅游基础设施", .responsible⟩
theorem rule_568236a136d9_30 (e : Evidence) :
    review check_568236a136d9_30 e = finding check_568236a136d9_30.role true ↔ e.sameCase = true ∧
    e.identity check_568236a136d9_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_568236a136d9_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_568236a136d9_30.office check_568236a136d9_30.remit = .yes :=
  seen_iff check_568236a136d9_30 e
example : tests check_568236a136d9_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第四十六条（节选）　县级以上人民政府价格主管部门应当依法查处拒不执行政府定价或者政府指导价、串通涨价、哄抬价格和价格欺诈等违法行为，维护旅游价格市场秩序。
机构身份与应办事项记录
-/
def check_568236a136d9_46 : Rule :=
  ⟨"县级以上人民政府价格主管部门", "依法查处拒不执行政府定价或者政府指导价、串通涨价、哄抬价格和价格欺诈等违法行为，维护旅游价格市场秩序", .duty⟩
theorem rule_568236a136d9_46 (e : Evidence) :
    review check_568236a136d9_46 e = finding check_568236a136d9_46.role true ↔ e.sameCase = true ∧
    e.identity check_568236a136d9_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_568236a136d9_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_568236a136d9_46.office check_568236a136d9_46.remit = .yes :=
  seen_iff check_568236a136d9_46 e
example : tests check_568236a136d9_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第四十九条（节选）　当地人民政府旅游主管部门应当对景区接待旅游者承载量情况进行监督。
机构身份与应办事项记录
-/
def check_568236a136d9_49 : Rule :=
  ⟨"当地人民政府旅游主管部门", "对景区接待旅游者承载量情况进行监督", .duty⟩
theorem rule_568236a136d9_49 (e : Evidence) :
    review check_568236a136d9_49 e = finding check_568236a136d9_49.role true ↔ e.sameCase = true ∧
    e.identity check_568236a136d9_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_568236a136d9_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_568236a136d9_49.office check_568236a136d9_49.remit = .yes :=
  seen_iff check_568236a136d9_49 e
example : tests check_568236a136d9_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第五十二条（节选）　旅行社、住宿、旅游交通以及高风险旅游项目的经营者应当根据国家有关规定投保相关责任保险，提示并协助旅游者购买相关人身意外保险。
机构身份与应办事项记录
-/
def check_568236a136d9_52 : Rule :=
  ⟨"旅行社、住宿、旅游交通以及高风险旅游项目的经营者", "根据国家有关规定投保相关责任保险，提示并协助旅游者购买相关人身意外保险", .duty⟩
theorem rule_568236a136d9_52 (e : Evidence) :
    review check_568236a136d9_52 e = finding check_568236a136d9_52.role true ↔ e.sameCase = true ∧
    e.identity check_568236a136d9_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_568236a136d9_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_568236a136d9_52.office check_568236a136d9_52.remit = .yes :=
  seen_iff check_568236a136d9_52 e
example : tests check_568236a136d9_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第五十五条（节选）　县级以上人民政府旅游主管部门应当建立统一的旅游监督管理平台，加强对旅游市场的服务和监督。
机构身份与应办事项记录
-/
def check_568236a136d9_55 : Rule :=
  ⟨"县级以上人民政府旅游主管部门", "建立统一的旅游监督管理平台，加强对旅游市场的服务和监督", .duty⟩
theorem rule_568236a136d9_55 (e : Evidence) :
    review check_568236a136d9_55 e = finding check_568236a136d9_55.role true ↔ e.sameCase = true ∧
    e.identity check_568236a136d9_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_568236a136d9_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_568236a136d9_55.office check_568236a136d9_55.remit = .yes :=
  seen_iff check_568236a136d9_55 e
example : tests check_568236a136d9_55 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bd0dd0aa4
原文节选
第五十六条（节选）　县级以上人民政府旅游主管部门应当加强旅游诚信体系建设，完善旅游行业诚信记录，公示旅游经营者和旅游从业人员资质、经营服务质量、失信惩戒记录等信息，公布违法旅游经营者及其从业人员名单，保障旅游者知情权和监督权。
机构身份与应办事项记录
-/
def check_568236a136d9_56 : Rule :=
  ⟨"县级以上人民政府旅游主管部门", "加强旅游诚信体系建设，完善旅游行业诚信记录，公示旅游经营者和旅游从业人员资质、经营服务质量、失信惩戒记录等信息，公布违法旅游经营者及其从业人员名单，保障旅游者知情权和监督权", .duty⟩
theorem rule_568236a136d9_56 (e : Evidence) :
    review check_568236a136d9_56 e = finding check_568236a136d9_56.role true ↔ e.sameCase = true ∧
    e.identity check_568236a136d9_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_568236a136d9_56.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_568236a136d9_56.office check_568236a136d9_56.remit = .yes :=
  seen_iff check_568236a136d9_56 e
example : tests check_568236a136d9_56 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第四条（节选）　沿海县级以上人民政府应当将无居民海岛保护和合理使用纳入国民经济和社会发展规划，加强无居民海岛的保护和管理，保护无居民海岛及其周边海域的生态系统，确保无居民海岛的合理开发与可持续利用。
机构身份与应办事项记录
-/
def check_33235bf33820_4 : Rule :=
  ⟨"沿海县级以上人民政府", "将无居民海岛保护和合理使用纳入国民经济和社会发展规划，加强无居民海岛的保护和管理，保护无居民海岛及其周边海域的生态系统，确保无居民海岛的合理开发与可持续利用", .duty⟩
theorem rule_33235bf33820_4 (e : Evidence) :
    review check_33235bf33820_4 e = finding check_33235bf33820_4.role true ↔ e.sameCase = true ∧
    e.identity check_33235bf33820_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_33235bf33820_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_33235bf33820_4.office check_33235bf33820_4.remit = .yes :=
  seen_iff check_33235bf33820_4 e
example : tests check_33235bf33820_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第七条（节选）　沿海县级以上人民政府应当安排无居民海岛保存和修复专项经费，纳入本级预算。
机构身份与应办事项记录
-/
def check_33235bf33820_7 : Rule :=
  ⟨"沿海县级以上人民政府", "安排无居民海岛保存和修复专项经费，纳入本级预算", .duty⟩
theorem rule_33235bf33820_7 (e : Evidence) :
    review check_33235bf33820_7 e = finding check_33235bf33820_7.role true ↔ e.sameCase = true ∧
    e.identity check_33235bf33820_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_33235bf33820_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_33235bf33820_7.office check_33235bf33820_7.remit = .yes :=
  seen_iff check_33235bf33820_7 e
example : tests check_33235bf33820_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第九条（节选）　沿海县级以上人民政府应当按照国家规定设置无居民海岛名称标志，并对名称标志加以保护。
机构身份与应办事项记录
-/
def check_33235bf33820_9 : Rule :=
  ⟨"沿海县级以上人民政府", "按照国家规定设置无居民海岛名称标志，并对名称标志加以保护", .duty⟩
theorem rule_33235bf33820_9 (e : Evidence) :
    review check_33235bf33820_9 e = finding check_33235bf33820_9.role true ↔ e.sameCase = true ∧
    e.identity check_33235bf33820_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_33235bf33820_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_33235bf33820_9.office check_33235bf33820_9.remit = .yes :=
  seen_iff check_33235bf33820_9 e
example : tests check_33235bf33820_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第二十一条（节选）　沿海设区的市、县级人民政府海洋主管部门应当委托评估机构对拟出让的无居民海岛使用权进行价值评估，并确定出让底价。
机构身份与应办事项记录
-/
def check_33235bf33820_21 : Rule :=
  ⟨"沿海设区的市、县级人民政府海洋主管部门", "委托评估机构对拟出让的无居民海岛使用权进行价值评估，并确定出让底价", .duty⟩
theorem rule_33235bf33820_21 (e : Evidence) :
    review check_33235bf33820_21 e = finding check_33235bf33820_21.role true ↔ e.sameCase = true ∧
    e.identity check_33235bf33820_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_33235bf33820_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_33235bf33820_21.office check_33235bf33820_21.remit = .yes :=
  seen_iff check_33235bf33820_21 e
example : tests check_33235bf33820_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第二十三条（节选）　沿海设区的市、县级人民政府海洋主管部门应当自无居民海岛使用权招标、拍卖、挂牌完成之日起七个工作日内与中标人或者买受人签订无居民海岛使用权出让合同。
机构身份与应办事项记录
-/
def check_33235bf33820_23 : Rule :=
  ⟨"沿海设区的市、县级人民政府海洋主管部门", "自无居民海岛使用权招标、拍卖、挂牌完成之日起七个工作日内与中标人或者买受人签订无居民海岛使用权出让合同", .duty⟩
theorem rule_33235bf33820_23 (e : Evidence) :
    review check_33235bf33820_23 e = finding check_33235bf33820_23.role true ↔ e.sameCase = true ∧
    e.identity check_33235bf33820_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_33235bf33820_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_33235bf33820_23.office check_33235bf33820_23.remit = .yes :=
  seen_iff check_33235bf33820_23 e
example : tests check_33235bf33820_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区无居民海岛保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df81ad1e61
原文节选
第三十三条（节选）　沿海县级以上人民政府海洋主管部门及海洋执法机构应当加强对无居民海岛保护和使用情况、海岛周边海域生态系统保护情况进行监督检查，并及时公开监督检查的结果。
机构身份与应办事项记录
-/
def check_33235bf33820_33 : Rule :=
  ⟨"沿海县级以上人民政府海洋主管部门及海洋执法机构", "加强对无居民海岛保护和使用情况、海岛周边海域生态系统保护情况进行监督检查，并及时公开监督检查的结果", .duty⟩
theorem rule_33235bf33820_33 (e : Evidence) :
    review check_33235bf33820_33 e = finding check_33235bf33820_33.role true ↔ e.sameCase = true ∧
    e.identity check_33235bf33820_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_33235bf33820_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_33235bf33820_33.office check_33235bf33820_33.remit = .yes :=
  seen_iff check_33235bf33820_33 e
example : tests check_33235bf33820_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第五条（节选）　县级以上基层群众自治指导监督部门负责村民委员会选举工作的指导和监督。
机构身份与职责记录
-/
def check_94fa0fd9c1e6_5 : Rule :=
  ⟨"县级以上基层群众自治指导监督部门", "村民委员会选举工作的指导和监督", .responsible⟩
theorem rule_94fa0fd9c1e6_5 (e : Evidence) :
    review check_94fa0fd9c1e6_5 e = finding check_94fa0fd9c1e6_5.role true ↔ e.sameCase = true ∧
    e.identity check_94fa0fd9c1e6_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_94fa0fd9c1e6_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_94fa0fd9c1e6_5.office check_94fa0fd9c1e6_5.remit = .yes :=
  seen_iff check_94fa0fd9c1e6_5 e
example : tests check_94fa0fd9c1e6_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第十五条（节选）　村民选举委员会应当将村民委员会成员候选人名单按规定提交有关组织协助进行资格审查。
机构身份与应办事项记录
-/
def check_94fa0fd9c1e6_15 : Rule :=
  ⟨"村民选举委员会", "将村民委员会成员候选人名单按规定提交有关组织协助进行资格审查", .duty⟩
theorem rule_94fa0fd9c1e6_15 (e : Evidence) :
    review check_94fa0fd9c1e6_15 e = finding check_94fa0fd9c1e6_15.role true ↔ e.sameCase = true ∧
    e.identity check_94fa0fd9c1e6_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_94fa0fd9c1e6_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_94fa0fd9c1e6_15.office check_94fa0fd9c1e6_15.remit = .yes :=
  seen_iff check_94fa0fd9c1e6_15 e
example : tests check_94fa0fd9c1e6_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第二十七条（节选）　新一届村民委员会第一次会议应当在选举结果公布后七日内召开。
机构身份与应办事项记录
-/
def check_94fa0fd9c1e6_27 : Rule :=
  ⟨"新一届村民委员会第一次会议", "在选举结果公布后七日内召开", .duty⟩
theorem rule_94fa0fd9c1e6_27 (e : Evidence) :
    review check_94fa0fd9c1e6_27 e = finding check_94fa0fd9c1e6_27.role true ↔ e.sameCase = true ∧
    e.identity check_94fa0fd9c1e6_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_94fa0fd9c1e6_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_94fa0fd9c1e6_27.office check_94fa0fd9c1e6_27.remit = .yes :=
  seen_iff check_94fa0fd9c1e6_27 e
example : tests check_94fa0fd9c1e6_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第五条（节选）　县级以上人民政府应当对本行政区域内的林木种苗工作所需经费予以保障。
机构身份与应办事项记录
-/
def check_a1748d8fa2ae_5 : Rule :=
  ⟨"县级以上人民政府", "对本行政区域内的林木种苗工作所需经费予以保障", .duty⟩
theorem rule_a1748d8fa2ae_5 (e : Evidence) :
    review check_a1748d8fa2ae_5 e = finding check_a1748d8fa2ae_5.role true ↔ e.sameCase = true ∧
    e.identity check_a1748d8fa2ae_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1748d8fa2ae_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1748d8fa2ae_5.office check_a1748d8fa2ae_5.remit = .yes :=
  seen_iff check_a1748d8fa2ae_5 e
example : tests check_a1748d8fa2ae_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第二十五条（节选）　电子商务平台经营者应当要求申请进入平台销售林木种苗或者提供林木种苗服务的生产经营者提交其身份、地址、联系方式、行政许可等真实信息，并进行核验、登记，建立登记档案，定期核验更新，依法协助林业主管部门进行监督检查。
机构身份与应办事项记录
-/
def check_a1748d8fa2ae_25 : Rule :=
  ⟨"电子商务平台经营者", "要求申请进入平台销售林木种苗或者提供林木种苗服务的生产经营者提交其身份、地址、联系方式、行政许可等真实信息，并进行核验、登记，建立登记档案，定期核验更新，依法协助林业主管部门进行监督检查", .duty⟩
theorem rule_a1748d8fa2ae_25 (e : Evidence) :
    review check_a1748d8fa2ae_25 e = finding check_a1748d8fa2ae_25.role true ↔ e.sameCase = true ∧
    e.identity check_a1748d8fa2ae_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1748d8fa2ae_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1748d8fa2ae_25.office check_a1748d8fa2ae_25.remit = .yes :=
  seen_iff check_a1748d8fa2ae_25 e
example : tests check_a1748d8fa2ae_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第二十六条（节选）　林木种苗生产经营者应当建立和保存包括林木种苗来源、产地、数量、质量、销售去向、销售日期和有关责任人员等内容的生产经营档案。
机构身份与应办事项记录
-/
def check_a1748d8fa2ae_26 : Rule :=
  ⟨"林木种苗生产经营者", "建立和保存包括林木种苗来源、产地、数量、质量、销售去向、销售日期和有关责任人员等内容的生产经营档案", .duty⟩
theorem rule_a1748d8fa2ae_26 (e : Evidence) :
    review check_a1748d8fa2ae_26 e = finding check_a1748d8fa2ae_26.role true ↔ e.sameCase = true ∧
    e.identity check_a1748d8fa2ae_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1748d8fa2ae_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1748d8fa2ae_26.office check_a1748d8fa2ae_26.remit = .yes :=
  seen_iff check_a1748d8fa2ae_26 e
example : tests check_a1748d8fa2ae_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第二十八条（节选）　县级以上人民政府林业主管部门所属的林木种苗机构可以受委托开展林木种苗执法相关工作。
机构身份与可选事项记录
-/
def check_a1748d8fa2ae_28 : Rule :=
  ⟨"县级以上人民政府林业主管部门所属的林木种苗机构", "受委托开展林木种苗执法相关工作", .permission⟩
theorem rule_a1748d8fa2ae_28 (e : Evidence) :
    review check_a1748d8fa2ae_28 e = finding check_a1748d8fa2ae_28.role true ↔ e.sameCase = true ∧
    e.identity check_a1748d8fa2ae_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1748d8fa2ae_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1748d8fa2ae_28.office check_a1748d8fa2ae_28.remit = .yes :=
  seen_iff check_a1748d8fa2ae_28 e
example : tests check_a1748d8fa2ae_28 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第二十九条（节选）　县级以上人民政府林业主管部门应当按照有关国家标准、行业标准、地方标准对林木种苗质量进行监督管理。
机构身份与应办事项记录
-/
def check_a1748d8fa2ae_29 : Rule :=
  ⟨"县级以上人民政府林业主管部门", "按照有关国家标准、行业标准、地方标准对林木种苗质量进行监督管理", .duty⟩
theorem rule_a1748d8fa2ae_29 (e : Evidence) :
    review check_a1748d8fa2ae_29 e = finding check_a1748d8fa2ae_29.role true ↔ e.sameCase = true ∧
    e.identity check_a1748d8fa2ae_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1748d8fa2ae_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1748d8fa2ae_29.office check_a1748d8fa2ae_29.remit = .yes :=
  seen_iff check_a1748d8fa2ae_29 e
example : tests check_a1748d8fa2ae_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第三十条（节选）　县级以上人民政府林业主管部门应当建立健全监督管理制度，加强对林木种苗生产经营活动的监督检查，并将监督检查结果向社会公开。
机构身份与应办事项记录
-/
def check_a1748d8fa2ae_30 : Rule :=
  ⟨"县级以上人民政府林业主管部门", "建立健全监督管理制度，加强对林木种苗生产经营活动的监督检查，并将监督检查结果向社会公开", .duty⟩
theorem rule_a1748d8fa2ae_30 (e : Evidence) :
    review check_a1748d8fa2ae_30 e = finding check_a1748d8fa2ae_30.role true ↔ e.sameCase = true ∧
    e.identity check_a1748d8fa2ae_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1748d8fa2ae_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1748d8fa2ae_30.office check_a1748d8fa2ae_30.remit = .yes :=
  seen_iff check_a1748d8fa2ae_30 e
example : tests check_a1748d8fa2ae_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第三十二条（节选）　县级以上人民政府林业主管部门和其他有关主管部门应当建立投诉举报处理制度，受理林木种苗生产经营违法行为投诉和举报并及时予以处理和反馈。
机构身份与应办事项记录
-/
def check_a1748d8fa2ae_32 : Rule :=
  ⟨"县级以上人民政府林业主管部门和其他有关主管部门", "建立投诉举报处理制度，受理林木种苗生产经营违法行为投诉和举报并及时予以处理和反馈", .duty⟩
theorem rule_a1748d8fa2ae_32 (e : Evidence) :
    review check_a1748d8fa2ae_32 e = finding check_a1748d8fa2ae_32.role true ↔ e.sameCase = true ∧
    e.identity check_a1748d8fa2ae_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1748d8fa2ae_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1748d8fa2ae_32.office check_a1748d8fa2ae_32.remit = .yes :=
  seen_iff check_a1748d8fa2ae_32 e
example : tests check_a1748d8fa2ae_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第三十三条（节选）　县级以上人民政府林业主管部门应当收集并记录林木种苗生产经营者的信用信息，及时向全国信用信息共享平台提供相关信息，依法实施失信联合惩戒和守信激励制度。
机构身份与应办事项记录
-/
def check_a1748d8fa2ae_33 : Rule :=
  ⟨"县级以上人民政府林业主管部门", "收集并记录林木种苗生产经营者的信用信息，及时向全国信用信息共享平台提供相关信息，依法实施失信联合惩戒和守信激励制度", .duty⟩
theorem rule_a1748d8fa2ae_33 (e : Evidence) :
    review check_a1748d8fa2ae_33 e = finding check_a1748d8fa2ae_33.role true ↔ e.sameCase = true ∧
    e.identity check_a1748d8fa2ae_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1748d8fa2ae_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1748d8fa2ae_33.office check_a1748d8fa2ae_33.remit = .yes :=
  seen_iff check_a1748d8fa2ae_33 e
example : tests check_a1748d8fa2ae_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第三十四条（节选）　设区的市和县级人民政府林业主管部门应当将其林木种苗管理信息纳入自治区林木种苗管理信息系统，提高林木种苗管理能力和信息化水平。
机构身份与应办事项记录
-/
def check_a1748d8fa2ae_34 : Rule :=
  ⟨"设区的市和县级人民政府林业主管部门", "将其林木种苗管理信息纳入自治区林木种苗管理信息系统，提高林木种苗管理能力和信息化水平", .duty⟩
theorem rule_a1748d8fa2ae_34 (e : Evidence) :
    review check_a1748d8fa2ae_34 e = finding check_a1748d8fa2ae_34.role true ↔ e.sameCase = true ∧
    e.identity check_a1748d8fa2ae_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1748d8fa2ae_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1748d8fa2ae_34.office check_a1748d8fa2ae_34.remit = .yes :=
  seen_iff check_a1748d8fa2ae_34 e
example : tests check_a1748d8fa2ae_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第三十八条（节选）　县级以上人民政府可以采取贷款贴息、担保贴费、风险补偿等方式，引导金融资本和社会资本投向林木种业创新和发展。
机构身份与可选事项记录
-/
def check_a1748d8fa2ae_38 : Rule :=
  ⟨"县级以上人民政府", "采取贷款贴息、担保贴费、风险补偿等方式，引导金融资本和社会资本投向林木种业创新和发展", .permission⟩
theorem rule_a1748d8fa2ae_38 (e : Evidence) :
    review check_a1748d8fa2ae_38 e = finding check_a1748d8fa2ae_38.role true ↔ e.sameCase = true ∧
    e.identity check_a1748d8fa2ae_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1748d8fa2ae_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1748d8fa2ae_38.office check_a1748d8fa2ae_38.remit = .yes :=
  seen_iff check_a1748d8fa2ae_38 e
example : tests check_a1748d8fa2ae_38 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第三十九条（节选）　县级以上人民政府应当采取保险费补贴等措施，支持发展林木种苗生产保险。
机构身份与应办事项记录
-/
def check_a1748d8fa2ae_39 : Rule :=
  ⟨"县级以上人民政府", "采取保险费补贴等措施，支持发展林木种苗生产保险", .duty⟩
theorem rule_a1748d8fa2ae_39 (e : Evidence) :
    review check_a1748d8fa2ae_39 e = finding check_a1748d8fa2ae_39.role true ↔ e.sameCase = true ∧
    e.identity check_a1748d8fa2ae_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1748d8fa2ae_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1748d8fa2ae_39.office check_a1748d8fa2ae_39.remit = .yes :=
  seen_iff check_a1748d8fa2ae_39 e
example : tests check_a1748d8fa2ae_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53b625017b5c2691540d6d
原文节选
第四十条（节选）　县级以上人民政府应当对符合农机具购置补贴范围的林木种苗生产机械按照国家有关规定给予购置补贴。
机构身份与应办事项记录
-/
def check_a1748d8fa2ae_40 : Rule :=
  ⟨"县级以上人民政府", "对符合农机具购置补贴范围的林木种苗生产机械按照国家有关规定给予购置补贴", .duty⟩
theorem rule_a1748d8fa2ae_40 (e : Evidence) :
    review check_a1748d8fa2ae_40 e = finding check_a1748d8fa2ae_40.role true ↔ e.sameCase = true ∧
    e.identity check_a1748d8fa2ae_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1748d8fa2ae_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1748d8fa2ae_40.office check_a1748d8fa2ae_40.remit = .yes :=
  seen_iff check_a1748d8fa2ae_40 e
example : tests check_a1748d8fa2ae_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181986536cb019872f0399b1bc5
原文节选
第四条（节选）　县级以上档案主管部门主管本行政区域内的档案工作，对本行政区域内机关、团体、企业事业单位和其他组织的档案工作实行监督和指导。
机构身份与职责记录
-/
def check_067042761f6a_4 : Rule :=
  ⟨"县级以上档案主管部门", "本行政区域内的档案工作，对本行政区域内机关、团体、企业事业单位和其他组织的档案工作实行监督和指导", .responsible⟩
theorem rule_067042761f6a_4 (e : Evidence) :
    review check_067042761f6a_4 e = finding check_067042761f6a_4.role true ↔ e.sameCase = true ∧
    e.identity check_067042761f6a_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_067042761f6a_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_067042761f6a_4.office check_067042761f6a_4.remit = .yes :=
  seen_iff check_067042761f6a_4 e
example : tests check_067042761f6a_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181986536cb019872f0399b1bc5
原文节选
第八条（节选）　档案馆以及其他档案保管单位应当加强红色档案保护和管理工作，特别是与广西有关的重大事件、重要会议和重要人物的红色档案的调查、收集和整理工作。
机构身份与应办事项记录
-/
def check_067042761f6a_8 : Rule :=
  ⟨"档案馆以及其他档案保管单位", "加强红色档案保护和管理工作，特别是与广西有关的重大事件、重要会议和重要人物的红色档案的调查、收集和整理工作", .duty⟩
theorem rule_067042761f6a_8 (e : Evidence) :
    review check_067042761f6a_8 e = finding check_067042761f6a_8.role true ↔ e.sameCase = true ∧
    e.identity check_067042761f6a_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_067042761f6a_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_067042761f6a_8.office check_067042761f6a_8.remit = .yes :=
  seen_iff check_067042761f6a_8 e
example : tests check_067042761f6a_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181986536cb019872f0399b1bc5
原文节选
第十一条（节选）　县级以上人民政府应当统筹推进本行政区域内档案信息化建设，推动人工智能等新技术在档案收集、整理、保护、利用方面的应用，实现档案管理的现代化。
机构身份与应办事项记录
-/
def check_067042761f6a_11 : Rule :=
  ⟨"县级以上人民政府", "统筹推进本行政区域内档案信息化建设，推动人工智能等新技术在档案收集、整理、保护、利用方面的应用，实现档案管理的现代化", .duty⟩
theorem rule_067042761f6a_11 (e : Evidence) :
    review check_067042761f6a_11 e = finding check_067042761f6a_11.role true ↔ e.sameCase = true ∧
    e.identity check_067042761f6a_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_067042761f6a_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_067042761f6a_11.office check_067042761f6a_11.remit = .yes :=
  seen_iff check_067042761f6a_11 e
example : tests check_067042761f6a_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区梧州骑楼文化街区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834
原文节选
第十六条（节选）　梧州市人民政府应当在骑楼街区重点保护范围设置保护标志。
机构身份与应办事项记录
-/
def check_224adb9e9170_16 : Rule :=
  ⟨"梧州市人民政府", "在骑楼街区重点保护范围设置保护标志", .duty⟩
theorem rule_224adb9e9170_16 (e : Evidence) :
    review check_224adb9e9170_16 e = finding check_224adb9e9170_16.role true ↔ e.sameCase = true ∧
    e.identity check_224adb9e9170_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_224adb9e9170_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_224adb9e9170_16.office check_224adb9e9170_16.remit = .yes :=
  seen_iff check_224adb9e9170_16 e
example : tests check_224adb9e9170_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区梧州骑楼文化街区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d94efc1834
原文节选
第十七条（节选）　梧州市人民政府应当挖掘、整理骑楼文化、民俗文化，举办骑楼传统文化活动，展示骑楼文化产品和民间工艺。
机构身份与应办事项记录
-/
def check_224adb9e9170_17 : Rule :=
  ⟨"梧州市人民政府", "挖掘、整理骑楼文化、民俗文化，举办骑楼传统文化活动，展示骑楼文化产品和民间工艺", .duty⟩
theorem rule_224adb9e9170_17 (e : Evidence) :
    review check_224adb9e9170_17 e = finding check_224adb9e9170_17.role true ↔ e.sameCase = true ∧
    e.identity check_224adb9e9170_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_224adb9e9170_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_224adb9e9170_17.office check_224adb9e9170_17.remit = .yes :=
  seen_iff check_224adb9e9170_17 e
example : tests check_224adb9e9170_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第十一条（节选）　各级人民政府、森林防火指挥机构以及林业主管部门应当组织开展经常性的森林防火宣传工作，普及森林防火法律、法规和森林防火安全知识，增强全社会森林防火意识，提高自防自救能力。
机构身份与应办事项记录
-/
def check_5b45c14116b7_11 : Rule :=
  ⟨"各级人民政府、森林防火指挥机构以及林业主管部门", "组织开展经常性的森林防火宣传工作，普及森林防火法律、法规和森林防火安全知识，增强全社会森林防火意识，提高自防自救能力", .duty⟩
theorem rule_5b45c14116b7_11 (e : Evidence) :
    review check_5b45c14116b7_11 e = finding check_5b45c14116b7_11.role true ↔ e.sameCase = true ∧
    e.identity check_5b45c14116b7_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5b45c14116b7_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5b45c14116b7_11.office check_5b45c14116b7_11.remit = .yes :=
  seen_iff check_5b45c14116b7_11 e
example : tests check_5b45c14116b7_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第十四条（节选）　县级以上人民政府应当根据森林防火规划，加强森林防火基础设施建设。
机构身份与应办事项记录
-/
def check_5b45c14116b7_14 : Rule :=
  ⟨"县级以上人民政府", "根据森林防火规划，加强森林防火基础设施建设", .duty⟩
theorem rule_5b45c14116b7_14 (e : Evidence) :
    review check_5b45c14116b7_14 e = finding check_5b45c14116b7_14.role true ↔ e.sameCase = true ∧
    e.identity check_5b45c14116b7_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5b45c14116b7_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5b45c14116b7_14.office check_5b45c14116b7_14.remit = .yes :=
  seen_iff check_5b45c14116b7_14 e
example : tests check_5b45c14116b7_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第二十四条（节选）　县级以上人民政府气象主管机构应当按照本级人民政府批准的人工影响天气工作计划，适时组织开展人工影响天气作业，降低森林火险等级。
机构身份与应办事项记录
-/
def check_5b45c14116b7_24 : Rule :=
  ⟨"县级以上人民政府气象主管机构", "按照本级人民政府批准的人工影响天气工作计划，适时组织开展人工影响天气作业，降低森林火险等级", .duty⟩
theorem rule_5b45c14116b7_24 (e : Evidence) :
    review check_5b45c14116b7_24 e = finding check_5b45c14116b7_24.role true ↔ e.sameCase = true ∧
    e.identity check_5b45c14116b7_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5b45c14116b7_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5b45c14116b7_24.office check_5b45c14116b7_24.remit = .yes :=
  seen_iff check_5b45c14116b7_24 e
example : tests check_5b45c14116b7_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda6841c6e
原文节选
第三十条（节选）　接到报告的当地人民政府或者森林防火指挥机构应当立即派人赶赴现场，调查核实，采取相应的处置措施，并按照规定逐级报上级人民政府和森林防火指挥机构。
机构身份与应办事项记录
-/
def check_5b45c14116b7_30 : Rule :=
  ⟨"接到报告的当地人民政府或者森林防火指挥机构", "立即派人赶赴现场，调查核实，采取相应的处置措施，并按照规定逐级报上级人民政府和森林防火指挥机构", .duty⟩
theorem rule_5b45c14116b7_30 (e : Evidence) :
    review check_5b45c14116b7_30 e = finding check_5b45c14116b7_30.role true ↔ e.sameCase = true ∧
    e.identity check_5b45c14116b7_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5b45c14116b7_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5b45c14116b7_30.office check_5b45c14116b7_30.remit = .yes :=
  seen_iff check_5b45c14116b7_30 e
example : tests check_5b45c14116b7_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第四条（节选）　各级人民政府应当加强对殡葬工作的领导，把殡葬设施的建设和改造列入当地的城乡建设规划和基本建设计划。
机构身份与应办事项记录
-/
def check_357a4e09601b_4 : Rule :=
  ⟨"各级人民政府", "加强对殡葬工作的领导，把殡葬设施的建设和改造列入当地的城乡建设规划和基本建设计划", .duty⟩
theorem rule_357a4e09601b_4 (e : Evidence) :
    review check_357a4e09601b_4 e = finding check_357a4e09601b_4.role true ↔ e.sameCase = true ∧
    e.identity check_357a4e09601b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_357a4e09601b_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_357a4e09601b_4.office check_357a4e09601b_4.remit = .yes :=
  seen_iff check_357a4e09601b_4 e
example : tests check_357a4e09601b_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第五条（节选）　乡、镇人民政府应当协助县级人民政府民政部门做好本辖区殡葬事务监督管理工作。
机构身份与应办事项记录
-/
def check_357a4e09601b_5 : Rule :=
  ⟨"乡、镇人民政府", "协助县级人民政府民政部门做好本辖区殡葬事务监督管理工作", .duty⟩
theorem rule_357a4e09601b_5 (e : Evidence) :
    review check_357a4e09601b_5 e = finding check_357a4e09601b_5.role true ↔ e.sameCase = true ∧
    e.identity check_357a4e09601b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_357a4e09601b_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_357a4e09601b_5.office check_357a4e09601b_5.remit = .yes :=
  seen_iff check_357a4e09601b_5 e
example : tests check_357a4e09601b_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第六条（节选）　机关、团体、企业事业单位和村（居）民委员会应当宣传殡葬改革，引导公民文明节俭办丧事。
机构身份与应办事项记录
-/
def check_357a4e09601b_6 : Rule :=
  ⟨"机关、团体、企业事业单位和村（居）民委员会", "宣传殡葬改革，引导公民文明节俭办丧事", .duty⟩
theorem rule_357a4e09601b_6 (e : Evidence) :
    review check_357a4e09601b_6 e = finding check_357a4e09601b_6.role true ↔ e.sameCase = true ∧
    e.identity check_357a4e09601b_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_357a4e09601b_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_357a4e09601b_6.office check_357a4e09601b_6.remit = .yes :=
  seen_iff check_357a4e09601b_6 e
example : tests check_357a4e09601b_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a177390410f72
原文节选
第十八条（节选）　各级人民政府应当按照合理、需要、便民的原则，结合本地实际，搞好殡葬设施建设，逐步提高火化率，缩小土葬区。
机构身份与应办事项记录
-/
def check_357a4e09601b_18 : Rule :=
  ⟨"各级人民政府", "按照合理、需要、便民的原则，结合本地实际，搞好殡葬设施建设，逐步提高火化率，缩小土葬区", .duty⟩
theorem rule_357a4e09601b_18 (e : Evidence) :
    review check_357a4e09601b_18 e = finding check_357a4e09601b_18.role true ↔ e.sameCase = true ∧
    e.identity check_357a4e09601b_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_357a4e09601b_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_357a4e09601b_18.office check_357a4e09601b_18.remit = .yes :=
  seen_iff check_357a4e09601b_18 e
example : tests check_357a4e09601b_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第三条（节选）　县级以上人民政府应当把民用建筑节能纳入国民经济和社会发展规划、年度计划，安排民用建筑节能资金，落实民用建筑节能目标责任制和考核评价制度。
机构身份与应办事项记录
-/
def check_bc71b5b9cbe7_3 : Rule :=
  ⟨"县级以上人民政府", "把民用建筑节能纳入国民经济和社会发展规划、年度计划，安排民用建筑节能资金，落实民用建筑节能目标责任制和考核评价制度", .duty⟩
theorem rule_bc71b5b9cbe7_3 (e : Evidence) :
    review check_bc71b5b9cbe7_3 e = finding check_bc71b5b9cbe7_3.role true ↔ e.sameCase = true ∧
    e.identity check_bc71b5b9cbe7_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc71b5b9cbe7_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc71b5b9cbe7_3.office check_bc71b5b9cbe7_3.remit = .yes :=
  seen_iff check_bc71b5b9cbe7_3 e
example : tests check_bc71b5b9cbe7_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第四条（节选）　县级以上人民政府住房城乡建设主管部门负责民用建筑节能监督管理工作，发展改革、科学技术、财政、自然资源、生态环境、机关事务管理等部门按照各自职责负责民用建筑节能管理的相关工作。
机构身份与职责记录
-/
def check_bc71b5b9cbe7_4 : Rule :=
  ⟨"县级以上人民政府住房城乡建设主管部门", "民用建筑节能监督管理工作，发展改革、科学技术、财政、自然资源、生态环境、机关事务管理等部门按照各自职责负责民用建筑节能管理的相关工作", .responsible⟩
theorem rule_bc71b5b9cbe7_4 (e : Evidence) :
    review check_bc71b5b9cbe7_4 e = finding check_bc71b5b9cbe7_4.role true ↔ e.sameCase = true ∧
    e.identity check_bc71b5b9cbe7_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc71b5b9cbe7_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc71b5b9cbe7_4.office check_bc71b5b9cbe7_4.remit = .yes :=
  seen_iff check_bc71b5b9cbe7_4 e
example : tests check_bc71b5b9cbe7_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第六条（节选）　县级以上人民政府住房城乡建设主管部门应当加强民用建筑节能法律、法规和有关知识的宣传，将民用建筑节能知识纳入相关从业人员教育培训内容。
机构身份与应办事项记录
-/
def check_bc71b5b9cbe7_6 : Rule :=
  ⟨"县级以上人民政府住房城乡建设主管部门", "加强民用建筑节能法律、法规和有关知识的宣传，将民用建筑节能知识纳入相关从业人员教育培训内容", .duty⟩
theorem rule_bc71b5b9cbe7_6 (e : Evidence) :
    review check_bc71b5b9cbe7_6 e = finding check_bc71b5b9cbe7_6.role true ↔ e.sameCase = true ∧
    e.identity check_bc71b5b9cbe7_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc71b5b9cbe7_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc71b5b9cbe7_6.office check_bc71b5b9cbe7_6.remit = .yes :=
  seen_iff check_bc71b5b9cbe7_6 e
example : tests check_bc71b5b9cbe7_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第十一条（节选）　建设单位应当在施工现场显著位置公布在建建筑物的能源消耗指标，太阳能、浅层地能利用以及保温隔热节能工程措施等民用建筑节能信息。
机构身份与应办事项记录
-/
def check_bc71b5b9cbe7_11 : Rule :=
  ⟨"建设单位", "在施工现场显著位置公布在建建筑物的能源消耗指标，太阳能、浅层地能利用以及保温隔热节能工程措施等民用建筑节能信息", .duty⟩
theorem rule_bc71b5b9cbe7_11 (e : Evidence) :
    review check_bc71b5b9cbe7_11 e = finding check_bc71b5b9cbe7_11.role true ↔ e.sameCase = true ∧
    e.identity check_bc71b5b9cbe7_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc71b5b9cbe7_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc71b5b9cbe7_11.office check_bc71b5b9cbe7_11.remit = .yes :=
  seen_iff check_bc71b5b9cbe7_11 e
example : tests check_bc71b5b9cbe7_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第十四条（节选）　建设单位应当将民用建筑节能工程竣工验收结果随同建设工程竣工验收报告报建筑物所在地的人民政府住房城乡建设主管部门备案。
机构身份与应办事项记录
-/
def check_bc71b5b9cbe7_14 : Rule :=
  ⟨"建设单位", "将民用建筑节能工程竣工验收结果随同建设工程竣工验收报告报建筑物所在地的人民政府住房城乡建设主管部门备案", .duty⟩
theorem rule_bc71b5b9cbe7_14 (e : Evidence) :
    review check_bc71b5b9cbe7_14 e = finding check_bc71b5b9cbe7_14.role true ↔ e.sameCase = true ∧
    e.identity check_bc71b5b9cbe7_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc71b5b9cbe7_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc71b5b9cbe7_14.office check_bc71b5b9cbe7_14.remit = .yes :=
  seen_iff check_bc71b5b9cbe7_14 e
example : tests check_bc71b5b9cbe7_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0bac3284de4
原文节选
第十五条（节选）　民用建筑能效测评机构不得与项目相关的建设单位、勘察单位、设计单位、施工单位、监理单位以及建筑材料、建筑构配件和设备供应单位有隶属关系或者其他利害关系。
机构身份与禁止事项记录
-/
def check_bc71b5b9cbe7_15 : Rule :=
  ⟨"民用建筑能效测评机构", "与项目相关的建设单位、勘察单位、设计单位、施工单位、监理单位以及建筑材料、建筑构配件和设备供应单位有隶属关系或者其他利害关系", .prohibition⟩
theorem rule_bc71b5b9cbe7_15 (e : Evidence) :
    review check_bc71b5b9cbe7_15 e = finding check_bc71b5b9cbe7_15.role true ↔ e.sameCase = true ∧
    e.identity check_bc71b5b9cbe7_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc71b5b9cbe7_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc71b5b9cbe7_15.office check_bc71b5b9cbe7_15.remit = .yes :=
  seen_iff check_bc71b5b9cbe7_15 e
example : tests check_bc71b5b9cbe7_15 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
