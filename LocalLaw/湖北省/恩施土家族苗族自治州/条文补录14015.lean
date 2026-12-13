import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第四条（节选）　州人民政府负责本行政区域内传统村落、民族村寨保护和利用工作的统筹指导。
机构身份与职责记录
-/
def check_d877b82cdf5d_4 : Rule :=
  ⟨"州人民政府", "本行政区域内传统村落、民族村寨保护和利用工作的统筹指导", .responsible⟩
theorem rule_d877b82cdf5d_4 (e : Evidence) :
    review check_d877b82cdf5d_4 e = finding check_d877b82cdf5d_4.role true ↔ e.sameCase = true ∧
    e.identity check_d877b82cdf5d_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d877b82cdf5d_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d877b82cdf5d_4.office check_d877b82cdf5d_4.remit = .yes :=
  seen_iff check_d877b82cdf5d_4 e
example : tests check_d877b82cdf5d_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第六条（节选）　传统村落、民族村寨所在地村（居）民委员会应当协助乡（镇）人民政府、街道办事处开展工作，组织、引导村（居）民参与保护和利用，发挥村规民约、居民公约在保护和利用中的作用。
机构身份与应办事项记录
-/
def check_d877b82cdf5d_6 : Rule :=
  ⟨"传统村落、民族村寨所在地村（居）民委员会", "协助乡（镇）人民政府、街道办事处开展工作，组织、引导村（居）民参与保护和利用，发挥村规民约、居民公约在保护和利用中的作用", .duty⟩
theorem rule_d877b82cdf5d_6 (e : Evidence) :
    review check_d877b82cdf5d_6 e = finding check_d877b82cdf5d_6.role true ↔ e.sameCase = true ∧
    e.identity check_d877b82cdf5d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d877b82cdf5d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d877b82cdf5d_6.office check_d877b82cdf5d_6.remit = .yes :=
  seen_iff check_d877b82cdf5d_6 e
example : tests check_d877b82cdf5d_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第七条（节选）　州、县（市）、乡（镇）人民政府应当加强传统村落、民族村寨保护和利用的宣传教育，增强公众的保护和利用意识。
机构身份与应办事项记录
-/
def check_d877b82cdf5d_7 : Rule :=
  ⟨"州、县（市）、乡（镇）人民政府", "加强传统村落、民族村寨保护和利用的宣传教育，增强公众的保护和利用意识", .duty⟩
theorem rule_d877b82cdf5d_7 (e : Evidence) :
    review check_d877b82cdf5d_7 e = finding check_d877b82cdf5d_7.role true ↔ e.sameCase = true ∧
    e.identity check_d877b82cdf5d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d877b82cdf5d_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d877b82cdf5d_7.office check_d877b82cdf5d_7.remit = .yes :=
  seen_iff check_d877b82cdf5d_7 e
example : tests check_d877b82cdf5d_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第九条（节选）　州、县（市）人民政府应当鼓励企业、社会团体和个人以捐赠、赞助、投资等方式参与传统村落、民族村寨保护和利用。
机构身份与应办事项记录
-/
def check_d877b82cdf5d_9 : Rule :=
  ⟨"州、县（市）人民政府", "鼓励企业、社会团体和个人以捐赠、赞助、投资等方式参与传统村落、民族村寨保护和利用", .duty⟩
theorem rule_d877b82cdf5d_9 (e : Evidence) :
    review check_d877b82cdf5d_9 e = finding check_d877b82cdf5d_9.role true ↔ e.sameCase = true ∧
    e.identity check_d877b82cdf5d_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d877b82cdf5d_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d877b82cdf5d_9.office check_d877b82cdf5d_9.remit = .yes :=
  seen_iff check_d877b82cdf5d_9 e
example : tests check_d877b82cdf5d_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第十条（节选）　县（市）人民政府应当在本行政区域内组织开展传统村落、民族村寨资源普查，根据普查情况提出申报传统村落、民族村寨的建议名录。
机构身份与应办事项记录
-/
def check_d877b82cdf5d_10 : Rule :=
  ⟨"县（市）人民政府", "在本行政区域内组织开展传统村落、民族村寨资源普查，根据普查情况提出申报传统村落、民族村寨的建议名录", .duty⟩
theorem rule_d877b82cdf5d_10 (e : Evidence) :
    review check_d877b82cdf5d_10 e = finding check_d877b82cdf5d_10.role true ↔ e.sameCase = true ∧
    e.identity check_d877b82cdf5d_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d877b82cdf5d_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d877b82cdf5d_10.office check_d877b82cdf5d_10.remit = .yes :=
  seen_iff check_d877b82cdf5d_10 e
example : tests check_d877b82cdf5d_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第十八条（节选）　县（市）人民政府住房城乡建设、民族事务、文化和旅游主管部门应当按照一村一档要求，建立传统村落、民族村寨档案及信息管理系统。
机构身份与应办事项记录
-/
def check_d877b82cdf5d_18 : Rule :=
  ⟨"县（市）人民政府住房城乡建设、民族事务、文化和旅游主管部门", "按照一村一档要求，建立传统村落、民族村寨档案及信息管理系统", .duty⟩
theorem rule_d877b82cdf5d_18 (e : Evidence) :
    review check_d877b82cdf5d_18 e = finding check_d877b82cdf5d_18.role true ↔ e.sameCase = true ∧
    e.identity check_d877b82cdf5d_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d877b82cdf5d_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d877b82cdf5d_18.office check_d877b82cdf5d_18.remit = .yes :=
  seen_iff check_d877b82cdf5d_18 e
example : tests check_d877b82cdf5d_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第十九条（节选）　县（市）人民政府应当在传统村落、民族村寨的主要出入口按照有关规定设置标识。
机构身份与应办事项记录
-/
def check_d877b82cdf5d_19 : Rule :=
  ⟨"县（市）人民政府", "在传统村落、民族村寨的主要出入口按照有关规定设置标识", .duty⟩
theorem rule_d877b82cdf5d_19 (e : Evidence) :
    review check_d877b82cdf5d_19 e = finding check_d877b82cdf5d_19.role true ↔ e.sameCase = true ∧
    e.identity check_d877b82cdf5d_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d877b82cdf5d_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d877b82cdf5d_19.office check_d877b82cdf5d_19.remit = .yes :=
  seen_iff check_d877b82cdf5d_19 e
example : tests check_d877b82cdf5d_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第二十四条（节选）　州、县（市）、乡（镇）人民政府应当对传统村落、民族村寨传统工艺、技术的传承利用及传统材料的生产供应给予支持。
机构身份与应办事项记录
-/
def check_d877b82cdf5d_24 : Rule :=
  ⟨"州、县（市）、乡（镇）人民政府", "对传统村落、民族村寨传统工艺、技术的传承利用及传统材料的生产供应给予支持", .duty⟩
theorem rule_d877b82cdf5d_24 (e : Evidence) :
    review check_d877b82cdf5d_24 e = finding check_d877b82cdf5d_24.role true ↔ e.sameCase = true ∧
    e.identity check_d877b82cdf5d_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d877b82cdf5d_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d877b82cdf5d_24.office check_d877b82cdf5d_24.remit = .yes :=
  seen_iff check_d877b82cdf5d_24 e
example : tests check_d877b82cdf5d_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第二十七条（节选）　州、县（市）、乡（镇）人民政府应当对传统村落、民族村寨非物质文化遗产予以保护，鼓励非物质文化遗产项目代表性传承人开展传承活动，支持村（居）民开展健康有益的民俗文化活动。
机构身份与应办事项记录
-/
def check_d877b82cdf5d_27 : Rule :=
  ⟨"州、县（市）、乡（镇）人民政府", "对传统村落、民族村寨非物质文化遗产予以保护，鼓励非物质文化遗产项目代表性传承人开展传承活动，支持村（居）民开展健康有益的民俗文化活动", .duty⟩
theorem rule_d877b82cdf5d_27 (e : Evidence) :
    review check_d877b82cdf5d_27 e = finding check_d877b82cdf5d_27.role true ↔ e.sameCase = true ∧
    e.identity check_d877b82cdf5d_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d877b82cdf5d_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d877b82cdf5d_27.office check_d877b82cdf5d_27.remit = .yes :=
  seen_iff check_d877b82cdf5d_27 e
example : tests check_d877b82cdf5d_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第二十八条（节选）　州、县（市）人民政府应当建立传统村落、民族村寨保护和利用专家学者、传统工匠、民间艺人等人才库，采取培训、授予称号、给予补助等措施加强专业人才队伍建设，支持专业人才进行传统村落、民族村寨文化遗产收集、整理、研究、传承等工作。
机构身份与应办事项记录
-/
def check_d877b82cdf5d_28 : Rule :=
  ⟨"州、县（市）人民政府", "建立传统村落、民族村寨保护和利用专家学者、传统工匠、民间艺人等人才库，采取培训、授予称号、给予补助等措施加强专业人才队伍建设，支持专业人才进行传统村落、民族村寨文化遗产收集、整理、研究、传承等工作", .duty⟩
theorem rule_d877b82cdf5d_28 (e : Evidence) :
    review check_d877b82cdf5d_28 e = finding check_d877b82cdf5d_28.role true ↔ e.sameCase = true ∧
    e.identity check_d877b82cdf5d_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d877b82cdf5d_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d877b82cdf5d_28.office check_d877b82cdf5d_28.remit = .yes :=
  seen_iff check_d877b82cdf5d_28 e
example : tests check_d877b82cdf5d_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第三十一条（节选）　州、县（市）人民政府应当根据传统村落、民族村寨保护和利用的需要制定支持政策。
机构身份与应办事项记录
-/
def check_d877b82cdf5d_31 : Rule :=
  ⟨"州、县（市）人民政府", "根据传统村落、民族村寨保护和利用的需要制定支持政策", .duty⟩
theorem rule_d877b82cdf5d_31 (e : Evidence) :
    review check_d877b82cdf5d_31 e = finding check_d877b82cdf5d_31.role true ↔ e.sameCase = true ∧
    e.identity check_d877b82cdf5d_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d877b82cdf5d_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d877b82cdf5d_31.office check_d877b82cdf5d_31.remit = .yes :=
  seen_iff check_d877b82cdf5d_31 e
example : tests check_d877b82cdf5d_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第三十二条（节选）　州、县（市）、乡（镇）人民政府应当鼓励和支持各类市场主体依法利用传统村落、民族村寨资源，发展多种形式的适度规模经营，开发休闲农业、乡村旅游、民俗文化等特色产品。
机构身份与应办事项记录
-/
def check_d877b82cdf5d_32 : Rule :=
  ⟨"州、县（市）、乡（镇）人民政府", "鼓励和支持各类市场主体依法利用传统村落、民族村寨资源，发展多种形式的适度规模经营，开发休闲农业、乡村旅游、民俗文化等特色产品", .duty⟩
theorem rule_d877b82cdf5d_32 (e : Evidence) :
    review check_d877b82cdf5d_32 e = finding check_d877b82cdf5d_32.role true ↔ e.sameCase = true ∧
    e.identity check_d877b82cdf5d_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d877b82cdf5d_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d877b82cdf5d_32.office check_d877b82cdf5d_32.remit = .yes :=
  seen_iff check_d877b82cdf5d_32 e
example : tests check_d877b82cdf5d_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第三十三条（节选）　县（市）人民政府可以通过货币补偿或者产权置换的方式，依法征收传统村落、民族村寨保护范围内的传统建（构）筑物。
机构身份与可选事项记录
-/
def check_d877b82cdf5d_33 : Rule :=
  ⟨"县（市）人民政府", "通过货币补偿或者产权置换的方式，依法征收传统村落、民族村寨保护范围内的传统建（构）筑物", .permission⟩
theorem rule_d877b82cdf5d_33 (e : Evidence) :
    review check_d877b82cdf5d_33 e = finding check_d877b82cdf5d_33.role true ↔ e.sameCase = true ∧
    e.identity check_d877b82cdf5d_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d877b82cdf5d_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d877b82cdf5d_33.office check_d877b82cdf5d_33.remit = .yes :=
  seen_iff check_d877b82cdf5d_33 e
example : tests check_d877b82cdf5d_33 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第三十五条（节选）　州、县（市）、乡（镇）人民政府应当鼓励和支持利用传统村落、民族村寨的传统建筑、特色民居设立博物馆、陈列馆、传习所、传统作坊、传统商铺、传统工艺示范基地等，开展交流、培训、研究、传承等活动，展示、传播文化遗产。
机构身份与应办事项记录
-/
def check_d877b82cdf5d_35 : Rule :=
  ⟨"州、县（市）、乡（镇）人民政府", "鼓励和支持利用传统村落、民族村寨的传统建筑、特色民居设立博物馆、陈列馆、传习所、传统作坊、传统商铺、传统工艺示范基地等，开展交流、培训、研究、传承等活动，展示、传播文化遗产", .duty⟩
theorem rule_d877b82cdf5d_35 (e : Evidence) :
    review check_d877b82cdf5d_35 e = finding check_d877b82cdf5d_35.role true ↔ e.sameCase = true ∧
    e.identity check_d877b82cdf5d_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d877b82cdf5d_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d877b82cdf5d_35.office check_d877b82cdf5d_35.remit = .yes :=
  seen_iff check_d877b82cdf5d_35 e
example : tests check_d877b82cdf5d_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第三十七条（节选）　州、县（市）、乡（镇）人民政府应当利用互联网、物联网、人工智能等现代信息技术，推动传统村落、民族村寨的智慧乡村建设。
机构身份与应办事项记录
-/
def check_d877b82cdf5d_37 : Rule :=
  ⟨"州、县（市）、乡（镇）人民政府", "利用互联网、物联网、人工智能等现代信息技术，推动传统村落、民族村寨的智慧乡村建设", .duty⟩
theorem rule_d877b82cdf5d_37 (e : Evidence) :
    review check_d877b82cdf5d_37 e = finding check_d877b82cdf5d_37.role true ↔ e.sameCase = true ∧
    e.identity check_d877b82cdf5d_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d877b82cdf5d_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d877b82cdf5d_37.office check_d877b82cdf5d_37.remit = .yes :=
  seen_iff check_d877b82cdf5d_37 e
example : tests check_d877b82cdf5d_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93d8621b0d9e
原文节选
第三条（节选）　州、县（市）人民政府应当加强对本行政区域内茶产业发展工作的领导，将茶产业发展纳入国民经济和社会发展规划，制定茶产业发展专项规划，完善茶产业发展政策措施，建立健全茶产业发展工作机制。
机构身份与应办事项记录
-/
def check_da81aaf6bfe0_3 : Rule :=
  ⟨"州、县（市）人民政府", "加强对本行政区域内茶产业发展工作的领导，将茶产业发展纳入国民经济和社会发展规划，制定茶产业发展专项规划，完善茶产业发展政策措施，建立健全茶产业发展工作机制", .duty⟩
theorem rule_da81aaf6bfe0_3 (e : Evidence) :
    review check_da81aaf6bfe0_3 e = finding check_da81aaf6bfe0_3.role true ↔ e.sameCase = true ∧
    e.identity check_da81aaf6bfe0_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_da81aaf6bfe0_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_da81aaf6bfe0_3.office check_da81aaf6bfe0_3.remit = .yes :=
  seen_iff check_da81aaf6bfe0_3 e
example : tests check_da81aaf6bfe0_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93d8621b0d9e
原文节选
第四条（节选）　州、县（市）人民政府应当支持茶产业协会等茶行业社会组织健康发展，提升服务能力与水平。
机构身份与应办事项记录
-/
def check_da81aaf6bfe0_4 : Rule :=
  ⟨"州、县（市）人民政府", "支持茶产业协会等茶行业社会组织健康发展，提升服务能力与水平", .duty⟩
theorem rule_da81aaf6bfe0_4 (e : Evidence) :
    review check_da81aaf6bfe0_4 e = finding check_da81aaf6bfe0_4.role true ↔ e.sameCase = true ∧
    e.identity check_da81aaf6bfe0_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_da81aaf6bfe0_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_da81aaf6bfe0_4.office check_da81aaf6bfe0_4.remit = .yes :=
  seen_iff check_da81aaf6bfe0_4 e
example : tests check_da81aaf6bfe0_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93d8621b0d9e
原文节选
第十一条（节选）　州、县（市）人民政府应当挖掘整理地方茶叶历史、民俗、典籍、茶艺等茶文化资源，鼓励和支持申报与茶有关的文化遗产、创作茶文化作品、编辑出版相关著作、开展代表性传承人认定。
机构身份与应办事项记录
-/
def check_da81aaf6bfe0_11 : Rule :=
  ⟨"州、县（市）人民政府", "挖掘整理地方茶叶历史、民俗、典籍、茶艺等茶文化资源，鼓励和支持申报与茶有关的文化遗产、创作茶文化作品、编辑出版相关著作、开展代表性传承人认定", .duty⟩
theorem rule_da81aaf6bfe0_11 (e : Evidence) :
    review check_da81aaf6bfe0_11 e = finding check_da81aaf6bfe0_11.role true ↔ e.sameCase = true ∧
    e.identity check_da81aaf6bfe0_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_da81aaf6bfe0_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_da81aaf6bfe0_11.office check_da81aaf6bfe0_11.remit = .yes :=
  seen_iff check_da81aaf6bfe0_11 e
example : tests check_da81aaf6bfe0_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93d8621b0d9e
原文节选
第十二条（节选）　州、县（市）人民政府农业农村、文化和旅游等主管部门应当在符合生态环境保护要求的前提下，推进茶产业与特色旅游、休闲度假、研学体验、民族风情、历史文化、健康养生等融合发展，提升茶产业综合效益。
机构身份与应办事项记录
-/
def check_da81aaf6bfe0_12 : Rule :=
  ⟨"州、县（市）人民政府农业农村、文化和旅游等主管部门", "在符合生态环境保护要求的前提下，推进茶产业与特色旅游、休闲度假、研学体验、民族风情、历史文化、健康养生等融合发展，提升茶产业综合效益", .duty⟩
theorem rule_da81aaf6bfe0_12 (e : Evidence) :
    review check_da81aaf6bfe0_12 e = finding check_da81aaf6bfe0_12.role true ↔ e.sameCase = true ∧
    e.identity check_da81aaf6bfe0_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_da81aaf6bfe0_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_da81aaf6bfe0_12.office check_da81aaf6bfe0_12.remit = .yes :=
  seen_iff check_da81aaf6bfe0_12 e
example : tests check_da81aaf6bfe0_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93d8621b0d9e
原文节选
第十六条（节选）　州、县（市）人民政府市场监督管理部门应当加强对专利、商标、地理标志等茶产业知识产权的保护。
机构身份与应办事项记录
-/
def check_da81aaf6bfe0_16 : Rule :=
  ⟨"州、县（市）人民政府市场监督管理部门", "加强对专利、商标、地理标志等茶产业知识产权的保护", .duty⟩
theorem rule_da81aaf6bfe0_16 (e : Evidence) :
    review check_da81aaf6bfe0_16 e = finding check_da81aaf6bfe0_16.role true ↔ e.sameCase = true ∧
    e.identity check_da81aaf6bfe0_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_da81aaf6bfe0_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_da81aaf6bfe0_16.office check_da81aaf6bfe0_16.remit = .yes :=
  seen_iff check_da81aaf6bfe0_16 e
example : tests check_da81aaf6bfe0_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处负责本辖区爱国卫生工作。
机构身份与职责记录
-/
def check_5dcd7165284e_4 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "本辖区爱国卫生工作", .responsible⟩
theorem rule_5dcd7165284e_4 (e : Evidence) :
    review check_5dcd7165284e_4 e = finding check_5dcd7165284e_4.role true ↔ e.sameCase = true ∧
    e.identity check_5dcd7165284e_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5dcd7165284e_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5dcd7165284e_4.office check_5dcd7165284e_4.remit = .yes :=
  seen_iff check_5dcd7165284e_4 e
example : tests check_5dcd7165284e_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第六条（节选）　国家机关、企业事业单位和其他组织应当做好本单位的爱国卫生工作，落实爱国卫生工作责任，组织爱国卫生运动，引导公民养成健康的行为习惯和生活方式。
机构身份与应办事项记录
-/
def check_5dcd7165284e_6 : Rule :=
  ⟨"国家机关、企业事业单位和其他组织", "做好本单位的爱国卫生工作，落实爱国卫生工作责任，组织爱国卫生运动，引导公民养成健康的行为习惯和生活方式", .duty⟩
theorem rule_5dcd7165284e_6 (e : Evidence) :
    review check_5dcd7165284e_6 e = finding check_5dcd7165284e_6.role true ↔ e.sameCase = true ∧
    e.identity check_5dcd7165284e_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5dcd7165284e_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5dcd7165284e_6.office check_5dcd7165284e_6.remit = .yes :=
  seen_iff check_5dcd7165284e_6 e
example : tests check_5dcd7165284e_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第十一条（节选）　学校、幼儿园和托育机构应当按照国家、省有关要求设置卫生室或者保健室，配备校医或者保健教师、心理健康教育教师，开设健康教育课程，加强健康心理辅导，以多种教育教学形式对学生进行健康干预，提高学生自我保健能力和健康水平。
机构身份与应办事项记录
-/
def check_5dcd7165284e_11 : Rule :=
  ⟨"学校、幼儿园和托育机构", "按照国家、省有关要求设置卫生室或者保健室，配备校医或者保健教师、心理健康教育教师，开设健康教育课程，加强健康心理辅导，以多种教育教学形式对学生进行健康干预，提高学生自我保健能力和健康水平", .duty⟩
theorem rule_5dcd7165284e_11 (e : Evidence) :
    review check_5dcd7165284e_11 e = finding check_5dcd7165284e_11.role true ↔ e.sameCase = true ∧
    e.identity check_5dcd7165284e_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5dcd7165284e_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5dcd7165284e_11.office check_5dcd7165284e_11.remit = .yes :=
  seen_iff check_5dcd7165284e_11 e
example : tests check_5dcd7165284e_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第十三条（节选）　各级人民政府应当对城市老旧居民小区、城乡结合部、城中村、背街小巷、建筑工地等区域的环境卫生进行重点治理。
机构身份与应办事项记录
-/
def check_5dcd7165284e_13 : Rule :=
  ⟨"各级人民政府", "对城市老旧居民小区、城乡结合部、城中村、背街小巷、建筑工地等区域的环境卫生进行重点治理", .duty⟩
theorem rule_5dcd7165284e_13 (e : Evidence) :
    review check_5dcd7165284e_13 e = finding check_5dcd7165284e_13.role true ↔ e.sameCase = true ∧
    e.identity check_5dcd7165284e_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5dcd7165284e_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5dcd7165284e_13.office check_5dcd7165284e_13.remit = .yes :=
  seen_iff check_5dcd7165284e_13 e
example : tests check_5dcd7165284e_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第十五条（节选）　各级人民政府应当加强城乡生活垃圾处理基础设施建设，推行生活垃圾分类投放、收集、运输和处理，提高生活垃圾减量化、资源化和无害化水平。
机构身份与应办事项记录
-/
def check_5dcd7165284e_15 : Rule :=
  ⟨"各级人民政府", "加强城乡生活垃圾处理基础设施建设，推行生活垃圾分类投放、收集、运输和处理，提高生活垃圾减量化、资源化和无害化水平", .duty⟩
theorem rule_5dcd7165284e_15 (e : Evidence) :
    review check_5dcd7165284e_15 e = finding check_5dcd7165284e_15.role true ↔ e.sameCase = true ∧
    e.identity check_5dcd7165284e_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5dcd7165284e_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5dcd7165284e_15.office check_5dcd7165284e_15.remit = .yes :=
  seen_iff check_5dcd7165284e_15 e
example : tests check_5dcd7165284e_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第十六条（节选）　各级人民政府应当加强城乡生活污水处理设施建设和管理，建立城乡生活污水处理系统，提高城乡生活污水处理能力。
机构身份与应办事项记录
-/
def check_5dcd7165284e_16 : Rule :=
  ⟨"各级人民政府", "加强城乡生活污水处理设施建设和管理，建立城乡生活污水处理系统，提高城乡生活污水处理能力", .duty⟩
theorem rule_5dcd7165284e_16 (e : Evidence) :
    review check_5dcd7165284e_16 e = finding check_5dcd7165284e_16.role true ↔ e.sameCase = true ∧
    e.identity check_5dcd7165284e_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5dcd7165284e_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5dcd7165284e_16.office check_5dcd7165284e_16.remit = .yes :=
  seen_iff check_5dcd7165284e_16 e
example : tests check_5dcd7165284e_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第十八条（节选）　各级人民政府应当加强生活饮用水卫生设施建设和管理，推进城市供水管网向周边农村延伸，推进农村规模化集中供水工程建设。
机构身份与应办事项记录
-/
def check_5dcd7165284e_18 : Rule :=
  ⟨"各级人民政府", "加强生活饮用水卫生设施建设和管理，推进城市供水管网向周边农村延伸，推进农村规模化集中供水工程建设", .duty⟩
theorem rule_5dcd7165284e_18 (e : Evidence) :
    review check_5dcd7165284e_18 e = finding check_5dcd7165284e_18.role true ↔ e.sameCase = true ∧
    e.identity check_5dcd7165284e_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5dcd7165284e_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5dcd7165284e_18.office check_5dcd7165284e_18.remit = .yes :=
  seen_iff check_5dcd7165284e_18 e
example : tests check_5dcd7165284e_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第二十二条（节选）　各级人民政府应当科学精准加强秸秆、落叶等焚烧的组织、指导和管理。
机构身份与应办事项记录
-/
def check_5dcd7165284e_22 : Rule :=
  ⟨"各级人民政府", "科学精准加强秸秆、落叶等焚烧的组织、指导和管理", .duty⟩
theorem rule_5dcd7165284e_22 (e : Evidence) :
    review check_5dcd7165284e_22 e = finding check_5dcd7165284e_22.role true ↔ e.sameCase = true ∧
    e.identity check_5dcd7165284e_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5dcd7165284e_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5dcd7165284e_22.office check_5dcd7165284e_22.remit = .yes :=
  seen_iff check_5dcd7165284e_22 e
example : tests check_5dcd7165284e_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第四条（节选）　州、县（市）、乡（镇）人民政府和街道办事处负责本行政区域内硒资源保护与利用工作。
机构身份与职责记录
-/
def check_8aceb647e993_4 : Rule :=
  ⟨"州、县（市）、乡（镇）人民政府和街道办事处", "本行政区域内硒资源保护与利用工作", .responsible⟩
theorem rule_8aceb647e993_4 (e : Evidence) :
    review check_8aceb647e993_4 e = finding check_8aceb647e993_4.role true ↔ e.sameCase = true ∧
    e.identity check_8aceb647e993_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8aceb647e993_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8aceb647e993_4.office check_8aceb647e993_4.remit = .yes :=
  seen_iff check_8aceb647e993_4 e
example : tests check_8aceb647e993_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第五条（节选）　州、县（市）人民政府应当建立硒资源保护与利用工作协调机制，统筹协调推进相关工作。
机构身份与应办事项记录
-/
def check_8aceb647e993_5 : Rule :=
  ⟨"州、县（市）人民政府", "建立硒资源保护与利用工作协调机制，统筹协调推进相关工作", .duty⟩
theorem rule_8aceb647e993_5 (e : Evidence) :
    review check_8aceb647e993_5 e = finding check_8aceb647e993_5.role true ↔ e.sameCase = true ∧
    e.identity check_8aceb647e993_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8aceb647e993_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8aceb647e993_5.office check_8aceb647e993_5.remit = .yes :=
  seen_iff check_8aceb647e993_5 e
example : tests check_8aceb647e993_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第六条（节选）　州、县（市）人民政府硒资源保护与利用管理部门负责组织、协调有关部门做好硒资源保护与利用工作。
机构身份与职责记录
-/
def check_8aceb647e993_6 : Rule :=
  ⟨"州、县（市）人民政府硒资源保护与利用管理部门", "组织、协调有关部门做好硒资源保护与利用工作", .responsible⟩
theorem rule_8aceb647e993_6 (e : Evidence) :
    review check_8aceb647e993_6 e = finding check_8aceb647e993_6.role true ↔ e.sameCase = true ∧
    e.identity check_8aceb647e993_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8aceb647e993_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8aceb647e993_6.office check_8aceb647e993_6.remit = .yes :=
  seen_iff check_8aceb647e993_6 e
example : tests check_8aceb647e993_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第八条（节选）　州、县（市）人民政府应当对在硒资源保护与利用工作中贡献突出的单位和个人给予褒扬、激励。
机构身份与应办事项记录
-/
def check_8aceb647e993_8 : Rule :=
  ⟨"州、县（市）人民政府", "对在硒资源保护与利用工作中贡献突出的单位和个人给予褒扬、激励", .duty⟩
theorem rule_8aceb647e993_8 (e : Evidence) :
    review check_8aceb647e993_8 e = finding check_8aceb647e993_8.role true ↔ e.sameCase = true ∧
    e.identity check_8aceb647e993_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8aceb647e993_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8aceb647e993_8.office check_8aceb647e993_8.remit = .yes :=
  seen_iff check_8aceb647e993_8 e
example : tests check_8aceb647e993_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第十条（节选）　州、县（市）人民政府应当组织相关部门根据勘查、调查结果建立硒资源档案和数据库，明确分布区域，确定保护名录，制定保护措施，并予以公示。
机构身份与应办事项记录
-/
def check_8aceb647e993_10 : Rule :=
  ⟨"州、县（市）人民政府", "组织相关部门根据勘查、调查结果建立硒资源档案和数据库，明确分布区域，确定保护名录，制定保护措施，并予以公示", .duty⟩
theorem rule_8aceb647e993_10 (e : Evidence) :
    review check_8aceb647e993_10 e = finding check_8aceb647e993_10.role true ↔ e.sameCase = true ∧
    e.identity check_8aceb647e993_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8aceb647e993_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8aceb647e993_10.office check_8aceb647e993_10.remit = .yes :=
  seen_iff check_8aceb647e993_10 e
example : tests check_8aceb647e993_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第十二条（节选）　州人民政府应当在已探明的独立硒矿床区域设立保护区，对以硒矿床为核心的生态系统进行保护，按照有关规定和程序划定或调整硒资源保护区范围。
机构身份与应办事项记录
-/
def check_8aceb647e993_12 : Rule :=
  ⟨"州人民政府", "在已探明的独立硒矿床区域设立保护区，对以硒矿床为核心的生态系统进行保护，按照有关规定和程序划定或调整硒资源保护区范围", .duty⟩
theorem rule_8aceb647e993_12 (e : Evidence) :
    review check_8aceb647e993_12 e = finding check_8aceb647e993_12.role true ↔ e.sameCase = true ∧
    e.identity check_8aceb647e993_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8aceb647e993_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8aceb647e993_12.office check_8aceb647e993_12.remit = .yes :=
  seen_iff check_8aceb647e993_12 e
example : tests check_8aceb647e993_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第十五条（节选）　州、县（市）人民政府应当将发展硒产业作为长期战略，推进协同创新，延伸产业链条，促进产业融合发展。
机构身份与应办事项记录
-/
def check_8aceb647e993_15 : Rule :=
  ⟨"州、县（市）人民政府", "将发展硒产业作为长期战略，推进协同创新，延伸产业链条，促进产业融合发展", .duty⟩
theorem rule_8aceb647e993_15 (e : Evidence) :
    review check_8aceb647e993_15 e = finding check_8aceb647e993_15.role true ↔ e.sameCase = true ∧
    e.identity check_8aceb647e993_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8aceb647e993_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8aceb647e993_15.office check_8aceb647e993_15.remit = .yes :=
  seen_iff check_8aceb647e993_15 e
example : tests check_8aceb647e993_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第十六条（节选）　州、县（市）人民政府应当整合科研资源，建设科研平台，组织开展硒资源基础研究和应用研究。
机构身份与应办事项记录
-/
def check_8aceb647e993_16 : Rule :=
  ⟨"州、县（市）人民政府", "整合科研资源，建设科研平台，组织开展硒资源基础研究和应用研究", .duty⟩
theorem rule_8aceb647e993_16 (e : Evidence) :
    review check_8aceb647e993_16 e = finding check_8aceb647e993_16.role true ↔ e.sameCase = true ∧
    e.identity check_8aceb647e993_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8aceb647e993_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8aceb647e993_16.office check_8aceb647e993_16.remit = .yes :=
  seen_iff check_8aceb647e993_16 e
example : tests check_8aceb647e993_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第十八条（节选）　州、县（市）人民政府可以按照有关规定统筹整合产业发展资金，发挥财政资金的引导作用，用于支持硒资源利用和硒产业发展。
机构身份与可选事项记录
-/
def check_8aceb647e993_18 : Rule :=
  ⟨"州、县（市）人民政府", "按照有关规定统筹整合产业发展资金，发挥财政资金的引导作用，用于支持硒资源利用和硒产业发展", .permission⟩
theorem rule_8aceb647e993_18 (e : Evidence) :
    review check_8aceb647e993_18 e = finding check_8aceb647e993_18.role true ↔ e.sameCase = true ∧
    e.identity check_8aceb647e993_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8aceb647e993_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8aceb647e993_18.office check_8aceb647e993_18.remit = .yes :=
  seen_iff check_8aceb647e993_18 e
example : tests check_8aceb647e993_18 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第二十二条（节选）　州人民政府应当定期在州域内举办硒产品博览交易会，促进硒产业市场化发展。
机构身份与应办事项记录
-/
def check_8aceb647e993_22 : Rule :=
  ⟨"州人民政府", "定期在州域内举办硒产品博览交易会，促进硒产业市场化发展", .duty⟩
theorem rule_8aceb647e993_22 (e : Evidence) :
    review check_8aceb647e993_22 e = finding check_8aceb647e993_22.role true ↔ e.sameCase = true ∧
    e.identity check_8aceb647e993_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8aceb647e993_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8aceb647e993_22.office check_8aceb647e993_22.remit = .yes :=
  seen_iff check_8aceb647e993_22 e
example : tests check_8aceb647e993_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第二十三条（节选）　州、县（市）人民政府应当对本行政区域内硒资源保护与利用的监督管理工作负责，支持、督促有关部门依法履行监督管理职责。
机构身份与应办事项记录
-/
def check_8aceb647e993_23 : Rule :=
  ⟨"州、县（市）人民政府", "对本行政区域内硒资源保护与利用的监督管理工作负责，支持、督促有关部门依法履行监督管理职责", .duty⟩
theorem rule_8aceb647e993_23 (e : Evidence) :
    review check_8aceb647e993_23 e = finding check_8aceb647e993_23.role true ↔ e.sameCase = true ∧
    e.identity check_8aceb647e993_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8aceb647e993_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8aceb647e993_23.office check_8aceb647e993_23.remit = .yes :=
  seen_iff check_8aceb647e993_23 e
example : tests check_8aceb647e993_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第五条（节选）　酉水河流域的县级人民政府负责本行政区域内酉水河的保护工作，并向同级人民代表大会常务委员会报告本行政区域内酉水河保护工作情况。
机构身份与职责记录
-/
def check_7d43e321c21c_5 : Rule :=
  ⟨"酉水河流域的县级人民政府", "本行政区域内酉水河的保护工作，并向同级人民代表大会常务委员会报告本行政区域内酉水河保护工作情况", .responsible⟩
theorem rule_7d43e321c21c_5 (e : Evidence) :
    review check_7d43e321c21c_5 e = finding check_7d43e321c21c_5.role true ↔ e.sameCase = true ∧
    e.identity check_7d43e321c21c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d43e321c21c_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d43e321c21c_5.office check_7d43e321c21c_5.remit = .yes :=
  seen_iff check_7d43e321c21c_5 e
example : tests check_7d43e321c21c_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第七条（节选）　酉水河流域的县级以上人民政府应当设立酉水河生态环境保护专项资金，列入本级财政预算。
机构身份与应办事项记录
-/
def check_7d43e321c21c_7 : Rule :=
  ⟨"酉水河流域的县级以上人民政府", "设立酉水河生态环境保护专项资金，列入本级财政预算", .duty⟩
theorem rule_7d43e321c21c_7 (e : Evidence) :
    review check_7d43e321c21c_7 e = finding check_7d43e321c21c_7.role true ↔ e.sameCase = true ∧
    e.identity check_7d43e321c21c_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d43e321c21c_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d43e321c21c_7.office check_7d43e321c21c_7.remit = .yes :=
  seen_iff check_7d43e321c21c_7 e
example : tests check_7d43e321c21c_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第十条（节选）　酉水河流域的乡（镇）以上人民政府及行政主管部门应当组织开展相关法律法规和生态环境保护知识的宣传普及工作，营造酉水河保护的良好社会环境。
机构身份与应办事项记录
-/
def check_7d43e321c21c_10 : Rule :=
  ⟨"酉水河流域的乡（镇）以上人民政府及行政主管部门", "组织开展相关法律法规和生态环境保护知识的宣传普及工作，营造酉水河保护的良好社会环境", .duty⟩
theorem rule_7d43e321c21c_10 (e : Evidence) :
    review check_7d43e321c21c_10 e = finding check_7d43e321c21c_10.role true ↔ e.sameCase = true ∧
    e.identity check_7d43e321c21c_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d43e321c21c_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d43e321c21c_10.office check_7d43e321c21c_10.remit = .yes :=
  seen_iff check_7d43e321c21c_10 e
example : tests check_7d43e321c21c_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第十二条（节选）　酉水河流域的县级以上人民政府应当鼓励社会组织、公民参与酉水河保护。
机构身份与应办事项记录
-/
def check_7d43e321c21c_12 : Rule :=
  ⟨"酉水河流域的县级以上人民政府", "鼓励社会组织、公民参与酉水河保护", .duty⟩
theorem rule_7d43e321c21c_12 (e : Evidence) :
    review check_7d43e321c21c_12 e = finding check_7d43e321c21c_12.role true ↔ e.sameCase = true ∧
    e.identity check_7d43e321c21c_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d43e321c21c_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d43e321c21c_12.office check_7d43e321c21c_12.remit = .yes :=
  seen_iff check_7d43e321c21c_12 e
example : tests check_7d43e321c21c_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第十四条（节选）　酉水河流域的县级以上人民代表大会常务委员会应当与相邻同级人民代表大会常务委员会建立协同执法检查机制，监督本行政区域内跨行政区域保护协调制度的实施情况。
机构身份与应办事项记录
-/
def check_7d43e321c21c_14 : Rule :=
  ⟨"酉水河流域的县级以上人民代表大会常务委员会", "与相邻同级人民代表大会常务委员会建立协同执法检查机制，监督本行政区域内跨行政区域保护协调制度的实施情况", .duty⟩
theorem rule_7d43e321c21c_14 (e : Evidence) :
    review check_7d43e321c21c_14 e = finding check_7d43e321c21c_14.role true ↔ e.sameCase = true ∧
    e.identity check_7d43e321c21c_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d43e321c21c_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d43e321c21c_14.office check_7d43e321c21c_14.remit = .yes :=
  seen_iff check_7d43e321c21c_14 e
example : tests check_7d43e321c21c_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第十九条（节选）　酉水河流域的县级以上人民政府应当建立河流交界断面的水生态环境质量考核机制，并定期向社会公布考核情况。
机构身份与应办事项记录
-/
def check_7d43e321c21c_19 : Rule :=
  ⟨"酉水河流域的县级以上人民政府", "建立河流交界断面的水生态环境质量考核机制，并定期向社会公布考核情况", .duty⟩
theorem rule_7d43e321c21c_19 (e : Evidence) :
    review check_7d43e321c21c_19 e = finding check_7d43e321c21c_19.role true ↔ e.sameCase = true ∧
    e.identity check_7d43e321c21c_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d43e321c21c_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d43e321c21c_19.office check_7d43e321c21c_19.remit = .yes :=
  seen_iff check_7d43e321c21c_19 e
example : tests check_7d43e321c21c_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第二十五条（节选）　酉水河流域的各级人民政府应当采取有效措施，保护和改善渔业水域生态环境。
机构身份与应办事项记录
-/
def check_7d43e321c21c_25 : Rule :=
  ⟨"酉水河流域的各级人民政府", "采取有效措施，保护和改善渔业水域生态环境", .duty⟩
theorem rule_7d43e321c21c_25 (e : Evidence) :
    review check_7d43e321c21c_25 e = finding check_7d43e321c21c_25.role true ↔ e.sameCase = true ∧
    e.identity check_7d43e321c21c_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d43e321c21c_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d43e321c21c_25.office check_7d43e321c21c_25.remit = .yes :=
  seen_iff check_7d43e321c21c_25 e
example : tests check_7d43e321c21c_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第二十七条（节选）　州、县人民政府应当对酉水河水域岸线等水生态空间实行分区管理，严格控制开发利用强度，最大程度保持岸线自然形态。
机构身份与应办事项记录
-/
def check_7d43e321c21c_27 : Rule :=
  ⟨"州、县人民政府", "对酉水河水域岸线等水生态空间实行分区管理，严格控制开发利用强度，最大程度保持岸线自然形态", .duty⟩
theorem rule_7d43e321c21c_27 (e : Evidence) :
    review check_7d43e321c21c_27 e = finding check_7d43e321c21c_27.role true ↔ e.sameCase = true ∧
    e.identity check_7d43e321c21c_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d43e321c21c_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d43e321c21c_27.office check_7d43e321c21c_27.remit = .yes :=
  seen_iff check_7d43e321c21c_27 e
example : tests check_7d43e321c21c_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第四条（节选）　州、县（市）人民政府应当将饮用水水源地保护工作纳入国民经济和社会发展规划，将保护经费纳入本级财政预算。
机构身份与应办事项记录
-/
def check_ed6b243ef825_4 : Rule :=
  ⟨"州、县（市）人民政府", "将饮用水水源地保护工作纳入国民经济和社会发展规划，将保护经费纳入本级财政预算", .duty⟩
theorem rule_ed6b243ef825_4 (e : Evidence) :
    review check_ed6b243ef825_4 e = finding check_ed6b243ef825_4.role true ↔ e.sameCase = true ∧
    e.identity check_ed6b243ef825_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ed6b243ef825_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ed6b243ef825_4.office check_ed6b243ef825_4.remit = .yes :=
  seen_iff check_ed6b243ef825_4 e
example : tests check_ed6b243ef825_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第六条（节选）　州、县（市）人民政府应当建立饮用水水源地生态保护补偿机制，合理确定补偿范围、对象、标准、方式，统筹安排补偿资金。
机构身份与应办事项记录
-/
def check_ed6b243ef825_6 : Rule :=
  ⟨"州、县（市）人民政府", "建立饮用水水源地生态保护补偿机制，合理确定补偿范围、对象、标准、方式，统筹安排补偿资金", .duty⟩
theorem rule_ed6b243ef825_6 (e : Evidence) :
    review check_ed6b243ef825_6 e = finding check_ed6b243ef825_6.role true ↔ e.sameCase = true ∧
    e.identity check_ed6b243ef825_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ed6b243ef825_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ed6b243ef825_6.office check_ed6b243ef825_6.remit = .yes :=
  seen_iff check_ed6b243ef825_6 e
example : tests check_ed6b243ef825_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第七条（节选）　州、县（市）、乡（镇）人民政府应当建立饮用水水源地保护信息公开制度，加强饮用水水源地保护法律法规和知识的宣传教育，增强公众保护意识，引导公众参与饮用水水源地保护工作。
机构身份与应办事项记录
-/
def check_ed6b243ef825_7 : Rule :=
  ⟨"州、县（市）、乡（镇）人民政府", "建立饮用水水源地保护信息公开制度，加强饮用水水源地保护法律法规和知识的宣传教育，增强公众保护意识，引导公众参与饮用水水源地保护工作", .duty⟩
theorem rule_ed6b243ef825_7 (e : Evidence) :
    review check_ed6b243ef825_7 e = finding check_ed6b243ef825_7.role true ↔ e.sameCase = true ∧
    e.identity check_ed6b243ef825_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ed6b243ef825_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ed6b243ef825_7.office check_ed6b243ef825_7.remit = .yes :=
  seen_iff check_ed6b243ef825_7 e
example : tests check_ed6b243ef825_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第八条（节选）　县（市）、乡（镇）人民政府应当组织开展饮用水水源地的调查工作，按照水量充足、水质优良、风险可控的原则确定饮用水水源地。
机构身份与应办事项记录
-/
def check_ed6b243ef825_8 : Rule :=
  ⟨"县（市）、乡（镇）人民政府", "组织开展饮用水水源地的调查工作，按照水量充足、水质优良、风险可控的原则确定饮用水水源地", .duty⟩
theorem rule_ed6b243ef825_8 (e : Evidence) :
    review check_ed6b243ef825_8 e = finding check_ed6b243ef825_8.role true ↔ e.sameCase = true ∧
    e.identity check_ed6b243ef825_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ed6b243ef825_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ed6b243ef825_8.office check_ed6b243ef825_8.remit = .yes :=
  seen_iff check_ed6b243ef825_8 e
example : tests check_ed6b243ef825_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第九条（节选）　州、县（市）人民政府应当提出饮用水水源保护区划定方案，按程序报请批准。
机构身份与应办事项记录
-/
def check_ed6b243ef825_9 : Rule :=
  ⟨"州、县（市）人民政府", "提出饮用水水源保护区划定方案，按程序报请批准", .duty⟩
theorem rule_ed6b243ef825_9 (e : Evidence) :
    review check_ed6b243ef825_9 e = finding check_ed6b243ef825_9.role true ↔ e.sameCase = true ∧
    e.identity check_ed6b243ef825_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ed6b243ef825_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ed6b243ef825_9.office check_ed6b243ef825_9.remit = .yes :=
  seen_iff check_ed6b243ef825_9 e
example : tests check_ed6b243ef825_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第十九条（节选）　州、县（市）、乡（镇）人民政府应当在饮用水水源保护区和保护范围内，开展植树造林、封山育林，实施湿地、水源涵养林等生态环境治理与保护工程。
机构身份与应办事项记录
-/
def check_ed6b243ef825_19 : Rule :=
  ⟨"州、县（市）、乡（镇）人民政府", "在饮用水水源保护区和保护范围内，开展植树造林、封山育林，实施湿地、水源涵养林等生态环境治理与保护工程", .duty⟩
theorem rule_ed6b243ef825_19 (e : Evidence) :
    review check_ed6b243ef825_19 e = finding check_ed6b243ef825_19.role true ↔ e.sameCase = true ∧
    e.identity check_ed6b243ef825_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ed6b243ef825_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ed6b243ef825_19.office check_ed6b243ef825_19.remit = .yes :=
  seen_iff check_ed6b243ef825_19 e
example : tests check_ed6b243ef825_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第二十条（节选）　州、县（市）、乡（镇）人民政府应当支持在符合条件的分散式饮用水水源地兴建集中供水工程，推进饮用水安全城乡一体化建设。
机构身份与应办事项记录
-/
def check_ed6b243ef825_20 : Rule :=
  ⟨"州、县（市）、乡（镇）人民政府", "支持在符合条件的分散式饮用水水源地兴建集中供水工程，推进饮用水安全城乡一体化建设", .duty⟩
theorem rule_ed6b243ef825_20 (e : Evidence) :
    review check_ed6b243ef825_20 e = finding check_ed6b243ef825_20.role true ↔ e.sameCase = true ∧
    e.identity check_ed6b243ef825_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ed6b243ef825_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ed6b243ef825_20.office check_ed6b243ef825_20.remit = .yes :=
  seen_iff check_ed6b243ef825_20 e
example : tests check_ed6b243ef825_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第二十一条（节选）　县（市）、乡（镇）人民政府应当鼓励和支持村（居）民委员会、村（居）民对服务人口五百人以下的分散式饮用水水源地建立自治机制，加强饮用水水源地保护。
机构身份与应办事项记录
-/
def check_ed6b243ef825_21 : Rule :=
  ⟨"县（市）、乡（镇）人民政府", "鼓励和支持村（居）民委员会、村（居）民对服务人口五百人以下的分散式饮用水水源地建立自治机制，加强饮用水水源地保护", .duty⟩
theorem rule_ed6b243ef825_21 (e : Evidence) :
    review check_ed6b243ef825_21 e = finding check_ed6b243ef825_21.role true ↔ e.sameCase = true ∧
    e.identity check_ed6b243ef825_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ed6b243ef825_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ed6b243ef825_21.office check_ed6b243ef825_21.remit = .yes :=
  seen_iff check_ed6b243ef825_21 e
example : tests check_ed6b243ef825_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第二十四条（节选）　水行政主管部门应当负责饮用水水源保护区和保护范围内饮用水资源利用、节约和保护工作，加强农村饮用水工程建设的监督管理。
机构身份与应办事项记录
-/
def check_ed6b243ef825_24 : Rule :=
  ⟨"水行政主管部门", "负责饮用水水源保护区和保护范围内饮用水资源利用、节约和保护工作，加强农村饮用水工程建设的监督管理", .duty⟩
theorem rule_ed6b243ef825_24 (e : Evidence) :
    review check_ed6b243ef825_24 e = finding check_ed6b243ef825_24.role true ↔ e.sameCase = true ∧
    e.identity check_ed6b243ef825_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ed6b243ef825_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ed6b243ef825_24.office check_ed6b243ef825_24.remit = .yes :=
  seen_iff check_ed6b243ef825_24 e
example : tests check_ed6b243ef825_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第二十六条（节选）　林业主管部门应当负责饮用水水源保护区和保护范围内湿地、水源涵养林、护岸林的建设和生态修复，对林地资源的保护、利用和建设等进行监督管理。
机构身份与应办事项记录
-/
def check_ed6b243ef825_26 : Rule :=
  ⟨"林业主管部门", "负责饮用水水源保护区和保护范围内湿地、水源涵养林、护岸林的建设和生态修复，对林地资源的保护、利用和建设等进行监督管理", .duty⟩
theorem rule_ed6b243ef825_26 (e : Evidence) :
    review check_ed6b243ef825_26 e = finding check_ed6b243ef825_26.role true ↔ e.sameCase = true ∧
    e.identity check_ed6b243ef825_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ed6b243ef825_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ed6b243ef825_26.office check_ed6b243ef825_26.remit = .yes :=
  seen_iff check_ed6b243ef825_26 e
example : tests check_ed6b243ef825_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第二十九条（节选）　住房城乡建设主管部门应当组织对饮用水水源保护区和保护范围内生活垃圾进行清扫、收集、运输和处理，组织建设与保护饮用水水源地有关的城镇污水集中处理设施及配套管网，对城镇污水集中处理设施运营进行监督管理。
机构身份与应办事项记录
-/
def check_ed6b243ef825_29 : Rule :=
  ⟨"住房城乡建设主管部门", "组织对饮用水水源保护区和保护范围内生活垃圾进行清扫、收集、运输和处理，组织建设与保护饮用水水源地有关的城镇污水集中处理设施及配套管网，对城镇污水集中处理设施运营进行监督管理", .duty⟩
theorem rule_ed6b243ef825_29 (e : Evidence) :
    review check_ed6b243ef825_29 e = finding check_ed6b243ef825_29.role true ↔ e.sameCase = true ∧
    e.identity check_ed6b243ef825_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ed6b243ef825_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ed6b243ef825_29.office check_ed6b243ef825_29.remit = .yes :=
  seen_iff check_ed6b243ef825_29 e
example : tests check_ed6b243ef825_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第三十条（节选）　州、县（市）人民政府应当组织生态环境、水行政等主管部门和供水单位，建立饮用水水源地日常巡查机制，依法处置影响饮用水水源地安全的行为。
机构身份与应办事项记录
-/
def check_ed6b243ef825_30 : Rule :=
  ⟨"州、县（市）人民政府", "组织生态环境、水行政等主管部门和供水单位，建立饮用水水源地日常巡查机制，依法处置影响饮用水水源地安全的行为", .duty⟩
theorem rule_ed6b243ef825_30 (e : Evidence) :
    review check_ed6b243ef825_30 e = finding check_ed6b243ef825_30.role true ↔ e.sameCase = true ∧
    e.identity check_ed6b243ef825_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ed6b243ef825_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ed6b243ef825_30.office check_ed6b243ef825_30.remit = .yes :=
  seen_iff check_ed6b243ef825_30 e
example : tests check_ed6b243ef825_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
