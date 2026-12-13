import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第三十六条（节选）　省、市、县体育行政部门对高危险性体育项目经营活动，依法履行监督检查职责。
明示公共机构与工作事项核对
-/
def check_8524f5f043c9_36 : Rule :=
  ⟨"省、市、县体育行政部门", "对高危险性体育项目经营活动，依法履行监督检查职责", .responsible⟩
theorem rule_8524f5f043c9_36 (e : Evidence) :
    review check_8524f5f043c9_36 e = finding check_8524f5f043c9_36.role true ↔ e.sameCase = true ∧
    e.identity check_8524f5f043c9_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8524f5f043c9_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8524f5f043c9_36.office check_8524f5f043c9_36.remit = .yes :=
  seen_iff check_8524f5f043c9_36 e
example : tests check_8524f5f043c9_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第四十条（节选）　县级人民代表大会常务委员会或者乡、镇的人民代表大会主席团根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单。
明示公共机构与工作事项核对
-/
def check_d2e74a1f21c2_40 : Rule :=
  ⟨"县级人民代表大会常务委员会或者乡、镇的人民代表大会主席团", "根据代表资格审查委员会提出的报告，确认代表的资格或者确定代表的当选无效，在每届人民代表大会第一次会议前公布代表名单", .responsible⟩
theorem rule_d2e74a1f21c2_40 (e : Evidence) :
    review check_d2e74a1f21c2_40 e = finding check_d2e74a1f21c2_40.role true ↔ e.sameCase = true ∧
    e.identity check_d2e74a1f21c2_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d2e74a1f21c2_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d2e74a1f21c2_40.office check_d2e74a1f21c2_40.remit = .yes :=
  seen_iff check_d2e74a1f21c2_40 e
example : tests check_d2e74a1f21c2_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《辽宁省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75de75fd78ec
原文节选
第二条（节选）　县级人大常委会街道工作委员会（以下简称街道人大工委）是县级人大常委会依法在街道设立的工作机构，向县级人大常委会报告工作。
明示公共机构与工作事项核对
-/
def check_d6cbd0c27456_2 : Rule :=
  ⟨"县级人大常委会街道工作委员会（以下简称街道人大工委）是县级人大常委会", "依法在街道设立的工作机构，向县级人大常委会报告工作", .responsible⟩
theorem rule_d6cbd0c27456_2 (e : Evidence) :
    review check_d6cbd0c27456_2 e = finding check_d6cbd0c27456_2.role true ↔ e.sameCase = true ∧
    e.identity check_d6cbd0c27456_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d6cbd0c27456_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d6cbd0c27456_2.office check_d6cbd0c27456_2.remit = .yes :=
  seen_iff check_d6cbd0c27456_2 e
example : tests check_d6cbd0c27456_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第六十九条（节选）　常务委员会行使监督职权的情况，向社会公开。
明示公共机构与工作事项核对
-/
def check_2f9819b82902_69 : Rule :=
  ⟨"常务委员会", "行使监督职权的情况，向社会公开", .responsible⟩
theorem rule_2f9819b82902_69 (e : Evidence) :
    review check_2f9819b82902_69 e = finding check_2f9819b82902_69.role true ↔ e.sameCase = true ∧
    e.identity check_2f9819b82902_69.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2f9819b82902_69.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2f9819b82902_69.office check_2f9819b82902_69.remit = .yes :=
  seen_iff check_2f9819b82902_69 e
example : tests check_2f9819b82902_69 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第五十一条（节选）　县级以上人民政府管理矿山企业的主管部门根据需要配备矿山安全管理人员，对本行业矿山企业安全生产行使管理职责。
明示公共机构与工作事项核对
-/
def check_8b7aaf407bf8_51 : Rule :=
  ⟨"县级以上人民政府管理矿山企业的主管部门", "根据需要配备矿山安全管理人员，对本行业矿山企业安全生产行使管理职责", .responsible⟩
theorem rule_8b7aaf407bf8_51 (e : Evidence) :
    review check_8b7aaf407bf8_51 e = finding check_8b7aaf407bf8_51.role true ↔ e.sameCase = true ∧
    e.identity check_8b7aaf407bf8_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8b7aaf407bf8_51.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8b7aaf407bf8_51.office check_8b7aaf407bf8_51.remit = .yes :=
  seen_iff check_8b7aaf407bf8_51 e
example : tests check_8b7aaf407bf8_51 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第五条（节选）　县级以上人民政府对本行政区域内的节能工作负责，完善工作责任制和协调机制，建立保障和支撑体系，形成长效机制，将节能纳入政府绩效评估和考核体系。
明示公共机构与工作事项核对
-/
def check_4aae65160395_5 : Rule :=
  ⟨"县级以上人民政府", "对本行政区域内的节能工作负责，完善工作责任制和协调机制，建立保障和支撑体系，形成长效机制，将节能纳入政府绩效评估和考核体系", .responsible⟩
theorem rule_4aae65160395_5 (e : Evidence) :
    review check_4aae65160395_5 e = finding check_4aae65160395_5.role true ↔ e.sameCase = true ∧
    e.identity check_4aae65160395_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4aae65160395_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4aae65160395_5.office check_4aae65160395_5.remit = .yes :=
  seen_iff check_4aae65160395_5 e
example : tests check_4aae65160395_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
