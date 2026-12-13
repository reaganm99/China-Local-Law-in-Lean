import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《黔南布依族苗族自治州天然林保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
原文节选
第七条（节选）　县级以上人民政府应当按照有关规定，对在天然林保护管理和利用工作中作出突出贡献的单位和个人给予奖励。
机构身份与应办事项记录
-/
def check_10e42e71b973_7 : Rule :=
  ⟨"县级以上人民政府", "按照有关规定，对在天然林保护管理和利用工作中作出突出贡献的单位和个人给予奖励", .duty⟩
theorem rule_10e42e71b973_7 (e : Evidence) :
    review check_10e42e71b973_7 e = finding check_10e42e71b973_7.role true ↔ e.sameCase = true ∧
    e.identity check_10e42e71b973_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_10e42e71b973_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_10e42e71b973_7.office check_10e42e71b973_7.remit = .yes :=
  seen_iff check_10e42e71b973_7 e
example : tests check_10e42e71b973_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州天然林保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
原文节选
第八条（节选）　县级以上人民政府林业行政主管部门应当每五年编制一次本行政区域内的天然林保护管理和利用规划，报本级人民政府批准实施。
机构身份与应办事项记录
-/
def check_10e42e71b973_8 : Rule :=
  ⟨"县级以上人民政府林业行政主管部门", "每五年编制一次本行政区域内的天然林保护管理和利用规划，报本级人民政府批准实施", .duty⟩
theorem rule_10e42e71b973_8 (e : Evidence) :
    review check_10e42e71b973_8 e = finding check_10e42e71b973_8.role true ↔ e.sameCase = true ∧
    e.identity check_10e42e71b973_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_10e42e71b973_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_10e42e71b973_8.office check_10e42e71b973_8.remit = .yes :=
  seen_iff check_10e42e71b973_8 e
example : tests check_10e42e71b973_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州天然林保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
原文节选
第十条（节选）　县级人民政府应当在划定的天然林保护范围内设立统一标识，明确四至界限、管控等级、面积、权属、管护责任单位、责任人和监督电话。
机构身份与应办事项记录
-/
def check_10e42e71b973_10 : Rule :=
  ⟨"县级人民政府", "在划定的天然林保护范围内设立统一标识，明确四至界限、管控等级、面积、权属、管护责任单位、责任人和监督电话", .duty⟩
theorem rule_10e42e71b973_10 (e : Evidence) :
    review check_10e42e71b973_10 e = finding check_10e42e71b973_10.role true ↔ e.sameCase = true ∧
    e.identity check_10e42e71b973_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_10e42e71b973_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_10e42e71b973_10.office check_10e42e71b973_10.remit = .yes :=
  seen_iff check_10e42e71b973_10 e
example : tests check_10e42e71b973_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州天然林保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
原文节选
第十一条（节选）　县级以上人民政府应当将天然林保护工作纳入目标责任制考核内容，逐级落实天然林保护管理责任，实行政府行政首长责任制。
机构身份与应办事项记录
-/
def check_10e42e71b973_11 : Rule :=
  ⟨"县级以上人民政府", "将天然林保护工作纳入目标责任制考核内容，逐级落实天然林保护管理责任，实行政府行政首长责任制", .duty⟩
theorem rule_10e42e71b973_11 (e : Evidence) :
    review check_10e42e71b973_11 e = finding check_10e42e71b973_11.role true ↔ e.sameCase = true ∧
    e.identity check_10e42e71b973_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_10e42e71b973_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_10e42e71b973_11.office check_10e42e71b973_11.remit = .yes :=
  seen_iff check_10e42e71b973_11 e
example : tests check_10e42e71b973_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州天然林保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
原文节选
第十三条（节选）　县级人民政府林业行政主管部门应当对天然林资源进行清查，建立健全天然林保护智能化管理信息资源数据库，运用现代信息技术，实现动态管理和信息共享。
机构身份与应办事项记录
-/
def check_10e42e71b973_13 : Rule :=
  ⟨"县级人民政府林业行政主管部门", "对天然林资源进行清查，建立健全天然林保护智能化管理信息资源数据库，运用现代信息技术，实现动态管理和信息共享", .duty⟩
theorem rule_10e42e71b973_13 (e : Evidence) :
    review check_10e42e71b973_13 e = finding check_10e42e71b973_13.role true ↔ e.sameCase = true ∧
    e.identity check_10e42e71b973_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_10e42e71b973_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_10e42e71b973_13.office check_10e42e71b973_13.remit = .yes :=
  seen_iff check_10e42e71b973_13 e
example : tests check_10e42e71b973_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州天然林保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0163fc3157cc70ba
原文节选
第十八条（节选）　县级以上人民政府林业行政主管部门应当根据实际制定护林育林措施，提升天然林质量。
机构身份与应办事项记录
-/
def check_10e42e71b973_18 : Rule :=
  ⟨"县级以上人民政府林业行政主管部门", "根据实际制定护林育林措施，提升天然林质量", .duty⟩
theorem rule_10e42e71b973_18 (e : Evidence) :
    review check_10e42e71b973_18 e = finding check_10e42e71b973_18.role true ↔ e.sameCase = true ∧
    e.identity check_10e42e71b973_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_10e42e71b973_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_10e42e71b973_18.office check_10e42e71b973_18.remit = .yes :=
  seen_iff check_10e42e71b973_18 e
example : tests check_10e42e71b973_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第十三条（节选）　县（市）人民政府应当于每年1月31日前向州人民政府报告本行政区域上一年度幼儿园布局专项规划执行情况。
机构身份与应办事项记录
-/
def check_25a9e8f2d5c8_13 : Rule :=
  ⟨"县（市）人民政府", "于每年1月31日前向州人民政府报告本行政区域上一年度幼儿园布局专项规划执行情况", .duty⟩
theorem rule_25a9e8f2d5c8_13 (e : Evidence) :
    review check_25a9e8f2d5c8_13 e = finding check_25a9e8f2d5c8_13.role true ↔ e.sameCase = true ∧
    e.identity check_25a9e8f2d5c8_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25a9e8f2d5c8_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25a9e8f2d5c8_13.office check_25a9e8f2d5c8_13.remit = .yes :=
  seen_iff check_25a9e8f2d5c8_13 e
example : tests check_25a9e8f2d5c8_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第三十条（节选）　县（市）人民政府应当发挥城乡社区公共服务设施的婴幼儿托育机构功能，加强社区婴幼儿托育机构与社区服务中心（站）及社区卫生、文化、体育等设施的功能衔接。
机构身份与应办事项记录
-/
def check_25a9e8f2d5c8_30 : Rule :=
  ⟨"县（市）人民政府", "发挥城乡社区公共服务设施的婴幼儿托育机构功能，加强社区婴幼儿托育机构与社区服务中心（站）及社区卫生、文化、体育等设施的功能衔接", .duty⟩
theorem rule_25a9e8f2d5c8_30 (e : Evidence) :
    review check_25a9e8f2d5c8_30 e = finding check_25a9e8f2d5c8_30.role true ↔ e.sameCase = true ∧
    e.identity check_25a9e8f2d5c8_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_25a9e8f2d5c8_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_25a9e8f2d5c8_30.office check_25a9e8f2d5c8_30.remit = .yes :=
  seen_iff check_25a9e8f2d5c8_30 e
example : tests check_25a9e8f2d5c8_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1
原文节选
第十四条（节选）　校外托管机构应当与托管学生监护人签订托管服务合同。
机构身份与应办事项记录
-/
def check_058ec2872ee9_14 : Rule :=
  ⟨"校外托管机构", "与托管学生监护人签订托管服务合同", .duty⟩
theorem rule_058ec2872ee9_14 (e : Evidence) :
    review check_058ec2872ee9_14 e = finding check_058ec2872ee9_14.role true ↔ e.sameCase = true ∧
    e.identity check_058ec2872ee9_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_058ec2872ee9_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_058ec2872ee9_14.office check_058ec2872ee9_14.remit = .yes :=
  seen_iff check_058ec2872ee9_14 e
example : tests check_058ec2872ee9_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州校外托管机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c7277eb38f1
原文节选
第十七条（节选）　校外托管机构应当加强日常安全管理，健全学生欺凌防控工作制度。
机构身份与应办事项记录
-/
def check_058ec2872ee9_17 : Rule :=
  ⟨"校外托管机构", "加强日常安全管理，健全学生欺凌防控工作制度", .duty⟩
theorem rule_058ec2872ee9_17 (e : Evidence) :
    review check_058ec2872ee9_17 e = finding check_058ec2872ee9_17.role true ↔ e.sameCase = true ∧
    e.identity check_058ec2872ee9_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_058ec2872ee9_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_058ec2872ee9_17.office check_058ec2872ee9_17.remit = .yes :=
  seen_iff check_058ec2872ee9_17 e
example : tests check_058ec2872ee9_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第十一条（节选）　樟江流域内县级人民政府应当根据樟江流域保护综合规划及相关技术规范划定生态保护红线，确定生态保护红线区域并向社会公布。
机构身份与应办事项记录
-/
def check_8afa5423811a_11 : Rule :=
  ⟨"樟江流域内县级人民政府", "根据樟江流域保护综合规划及相关技术规范划定生态保护红线，确定生态保护红线区域并向社会公布", .duty⟩
theorem rule_8afa5423811a_11 (e : Evidence) :
    review check_8afa5423811a_11 e = finding check_8afa5423811a_11.role true ↔ e.sameCase = true ∧
    e.identity check_8afa5423811a_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8afa5423811a_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8afa5423811a_11.office check_8afa5423811a_11.remit = .yes :=
  seen_iff check_8afa5423811a_11 e
example : tests check_8afa5423811a_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第十三条（节选）　樟江流域内县级人民政府应当根据樟江流域保护综合规划和樟江流域区域保护规划，在游览通道沿线划定禁建区和控制区进行保护。
机构身份与应办事项记录
-/
def check_8afa5423811a_13 : Rule :=
  ⟨"樟江流域内县级人民政府", "根据樟江流域保护综合规划和樟江流域区域保护规划，在游览通道沿线划定禁建区和控制区进行保护", .duty⟩
theorem rule_8afa5423811a_13 (e : Evidence) :
    review check_8afa5423811a_13 e = finding check_8afa5423811a_13.role true ↔ e.sameCase = true ∧
    e.identity check_8afa5423811a_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8afa5423811a_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8afa5423811a_13.office check_8afa5423811a_13.remit = .yes :=
  seen_iff check_8afa5423811a_13 e
example : tests check_8afa5423811a_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第十四条（节选）　樟江流域内县级人民政府应当根据生态环境保护的要求，划定封山育林区域、设置界桩、标志牌，并向社会公布。
机构身份与应办事项记录
-/
def check_8afa5423811a_14 : Rule :=
  ⟨"樟江流域内县级人民政府", "根据生态环境保护的要求，划定封山育林区域、设置界桩、标志牌，并向社会公布", .duty⟩
theorem rule_8afa5423811a_14 (e : Evidence) :
    review check_8afa5423811a_14 e = finding check_8afa5423811a_14.role true ↔ e.sameCase = true ∧
    e.identity check_8afa5423811a_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8afa5423811a_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8afa5423811a_14.office check_8afa5423811a_14.remit = .yes :=
  seen_iff check_8afa5423811a_14 e
example : tests check_8afa5423811a_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第十五条（节选）　樟江流域内县级人民政府应当对二十五度以上坡耕地和十五度以上至二十五度以下饮用水水源地坡耕地退耕还林，增加流域内林草植被，涵养水源，改善樟江流域生态环境。
机构身份与应办事项记录
-/
def check_8afa5423811a_15 : Rule :=
  ⟨"樟江流域内县级人民政府", "对二十五度以上坡耕地和十五度以上至二十五度以下饮用水水源地坡耕地退耕还林，增加流域内林草植被，涵养水源，改善樟江流域生态环境", .duty⟩
theorem rule_8afa5423811a_15 (e : Evidence) :
    review check_8afa5423811a_15 e = finding check_8afa5423811a_15.role true ↔ e.sameCase = true ∧
    e.identity check_8afa5423811a_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8afa5423811a_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8afa5423811a_15.office check_8afa5423811a_15.remit = .yes :=
  seen_iff check_8afa5423811a_15 e
example : tests check_8afa5423811a_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州樟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06639a0cb6f9b
原文节选
第二十六条（节选）　樟江流域内各级人民政府应当采取措施，引导和鼓励发展生态农业，加大科技投入，防止农业面源污染。
机构身份与应办事项记录
-/
def check_8afa5423811a_26 : Rule :=
  ⟨"樟江流域内各级人民政府", "采取措施，引导和鼓励发展生态农业，加大科技投入，防止农业面源污染", .duty⟩
theorem rule_8afa5423811a_26 (e : Evidence) :
    review check_8afa5423811a_26 e = finding check_8afa5423811a_26.role true ↔ e.sameCase = true ∧
    e.identity check_8afa5423811a_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8afa5423811a_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8afa5423811a_26.office check_8afa5423811a_26.remit = .yes :=
  seen_iff check_8afa5423811a_26 e
example : tests check_8afa5423811a_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第四条（节选）　涟江流域内各级人民政府应当建立健全流域综合协调机制，运用大数据加强管理，推动流域保护工作。
机构身份与应办事项记录
-/
def check_045539edf29e_4 : Rule :=
  ⟨"涟江流域内各级人民政府", "建立健全流域综合协调机制，运用大数据加强管理，推动流域保护工作", .duty⟩
theorem rule_045539edf29e_4 (e : Evidence) :
    review check_045539edf29e_4 e = finding check_045539edf29e_4.role true ↔ e.sameCase = true ∧
    e.identity check_045539edf29e_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_045539edf29e_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_045539edf29e_4.office check_045539edf29e_4.remit = .yes :=
  seen_iff check_045539edf29e_4 e
example : tests check_045539edf29e_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第五条（节选）　涟江流域内县级以上人民政府应当将涟江流域保护工作纳入国民经济和社会发展规划，并将所需经费纳入本级财政预算。
机构身份与应办事项记录
-/
def check_045539edf29e_5 : Rule :=
  ⟨"涟江流域内县级以上人民政府", "将涟江流域保护工作纳入国民经济和社会发展规划，并将所需经费纳入本级财政预算", .duty⟩
theorem rule_045539edf29e_5 (e : Evidence) :
    review check_045539edf29e_5 e = finding check_045539edf29e_5.role true ↔ e.sameCase = true ∧
    e.identity check_045539edf29e_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_045539edf29e_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_045539edf29e_5.office check_045539edf29e_5.remit = .yes :=
  seen_iff check_045539edf29e_5 e
example : tests check_045539edf29e_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第七条（节选）　涟江流域内县级以上人民政府应当建立生态保护补偿机制，加大对生态补偿和生态环境保护的支持力度，推动流域生态安全。
机构身份与应办事项记录
-/
def check_045539edf29e_7 : Rule :=
  ⟨"涟江流域内县级以上人民政府", "建立生态保护补偿机制，加大对生态补偿和生态环境保护的支持力度，推动流域生态安全", .duty⟩
theorem rule_045539edf29e_7 (e : Evidence) :
    review check_045539edf29e_7 e = finding check_045539edf29e_7.role true ↔ e.sameCase = true ∧
    e.identity check_045539edf29e_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_045539edf29e_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_045539edf29e_7.office check_045539edf29e_7.remit = .yes :=
  seen_iff check_045539edf29e_7 e
example : tests check_045539edf29e_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第八条（节选）　涟江流域内各级人民政府及有关部门应当加强涟江流域保护的宣传教育，增强公民保护意识。
机构身份与应办事项记录
-/
def check_045539edf29e_8 : Rule :=
  ⟨"涟江流域内各级人民政府及有关部门", "加强涟江流域保护的宣传教育，增强公民保护意识", .duty⟩
theorem rule_045539edf29e_8 (e : Evidence) :
    review check_045539edf29e_8 e = finding check_045539edf29e_8.role true ↔ e.sameCase = true ∧
    e.identity check_045539edf29e_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_045539edf29e_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_045539edf29e_8.office check_045539edf29e_8.remit = .yes :=
  seen_iff check_045539edf29e_8 e
example : tests check_045539edf29e_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第十四条（节选）　涟江流域内县级以上人民政府应当按照涟江流域保护规划，综合用水方式，合理开发饮用水制造业、水电能源等涉水产业，促进水资源开发利用。
机构身份与应办事项记录
-/
def check_045539edf29e_14 : Rule :=
  ⟨"涟江流域内县级以上人民政府", "按照涟江流域保护规划，综合用水方式，合理开发饮用水制造业、水电能源等涉水产业，促进水资源开发利用", .duty⟩
theorem rule_045539edf29e_14 (e : Evidence) :
    review check_045539edf29e_14 e = finding check_045539edf29e_14.role true ↔ e.sameCase = true ∧
    e.identity check_045539edf29e_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_045539edf29e_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_045539edf29e_14.office check_045539edf29e_14.remit = .yes :=
  seen_iff check_045539edf29e_14 e
example : tests check_045539edf29e_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第十五条（节选）　涟江流域内县级人民政府及有关部门应当按照产业发展规划，合理开发生态、文化、乡村等旅游项目，促进旅游业发展。
机构身份与应办事项记录
-/
def check_045539edf29e_15 : Rule :=
  ⟨"涟江流域内县级人民政府及有关部门", "按照产业发展规划，合理开发生态、文化、乡村等旅游项目，促进旅游业发展", .duty⟩
theorem rule_045539edf29e_15 (e : Evidence) :
    review check_045539edf29e_15 e = finding check_045539edf29e_15.role true ↔ e.sameCase = true ∧
    e.identity check_045539edf29e_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_045539edf29e_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_045539edf29e_15.office check_045539edf29e_15.remit = .yes :=
  seen_iff check_045539edf29e_15 e
example : tests check_045539edf29e_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第二十三条（节选）　涟江流域内县级以上人民政府应当加强重要生态保护区、水源涵养区的保护，组织开展水生态环境调查或河（库）健康评估，采取有效措施对水生态系统进行综合治理，保障涟江流域生态环境安全。
机构身份与应办事项记录
-/
def check_045539edf29e_23 : Rule :=
  ⟨"涟江流域内县级以上人民政府", "加强重要生态保护区、水源涵养区的保护，组织开展水生态环境调查或河（库）健康评估，采取有效措施对水生态系统进行综合治理，保障涟江流域生态环境安全", .duty⟩
theorem rule_045539edf29e_23 (e : Evidence) :
    review check_045539edf29e_23 e = finding check_045539edf29e_23.role true ↔ e.sameCase = true ∧
    e.identity check_045539edf29e_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_045539edf29e_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_045539edf29e_23.office check_045539edf29e_23.remit = .yes :=
  seen_iff check_045539edf29e_23 e
example : tests check_045539edf29e_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第二十四条（节选）　涟江流域内县级以上人民政府生态环境行政主管部门应当加强饮用水水源保护，开展集中式饮用水源地规范化建设，保证城乡居民饮用水安全。
机构身份与应办事项记录
-/
def check_045539edf29e_24 : Rule :=
  ⟨"涟江流域内县级以上人民政府生态环境行政主管部门", "加强饮用水水源保护，开展集中式饮用水源地规范化建设，保证城乡居民饮用水安全", .duty⟩
theorem rule_045539edf29e_24 (e : Evidence) :
    review check_045539edf29e_24 e = finding check_045539edf29e_24.role true ↔ e.sameCase = true ∧
    e.identity check_045539edf29e_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_045539edf29e_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_045539edf29e_24.office check_045539edf29e_24.remit = .yes :=
  seen_iff check_045539edf29e_24 e
example : tests check_045539edf29e_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第三十条（节选）　涟江流域内县级人民政府应当加大对农村污水处理设施的投入，因地制宜选择适合农村生活污水收集处理模式和处理工艺，促进生活污水治理全覆盖，推进生态河道综合治理。
机构身份与应办事项记录
-/
def check_045539edf29e_30 : Rule :=
  ⟨"涟江流域内县级人民政府", "加大对农村污水处理设施的投入，因地制宜选择适合农村生活污水收集处理模式和处理工艺，促进生活污水治理全覆盖，推进生态河道综合治理", .duty⟩
theorem rule_045539edf29e_30 (e : Evidence) :
    review check_045539edf29e_30 e = finding check_045539edf29e_30.role true ↔ e.sameCase = true ∧
    e.identity check_045539edf29e_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_045539edf29e_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_045539edf29e_30.office check_045539edf29e_30.remit = .yes :=
  seen_iff check_045539edf29e_30 e
example : tests check_045539edf29e_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第三十一条（节选）　涟江流域内各级人民政府应当加大生活垃圾收运设施建设的投入，建立生活垃圾多元化处理的基础设施建设和运营管理机制。
机构身份与应办事项记录
-/
def check_045539edf29e_31 : Rule :=
  ⟨"涟江流域内各级人民政府", "加大生活垃圾收运设施建设的投入，建立生活垃圾多元化处理的基础设施建设和运营管理机制", .duty⟩
theorem rule_045539edf29e_31 (e : Evidence) :
    review check_045539edf29e_31 e = finding check_045539edf29e_31.role true ↔ e.sameCase = true ∧
    e.identity check_045539edf29e_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_045539edf29e_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_045539edf29e_31.office check_045539edf29e_31.remit = .yes :=
  seen_iff check_045539edf29e_31 e
example : tests check_045539edf29e_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
