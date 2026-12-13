import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《湖南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e4229e5a35ac
原文节选
第二十条（节选）　设区的市、自治州、县（市、区）人民代表大会常务委员会可以参照本规定，结合当地实际情况，制定本级人民代表大会常务委员会讨论、决定本行政区域内重大事项的规定。
机构身份与可选事项记录
-/
def check_89b11d5aa2ba_20 : Rule :=
  ⟨"设区的市、自治州、县（市、区）人民代表大会常务委员会", "参照本规定，结合当地实际情况，制定本级人民代表大会常务委员会讨论、决定本行政区域内重大事项的规定", .permission⟩
theorem rule_89b11d5aa2ba_20 (e : Evidence) :
    review check_89b11d5aa2ba_20 e = finding check_89b11d5aa2ba_20.role true ↔ e.sameCase = true ∧
    e.identity check_89b11d5aa2ba_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_89b11d5aa2ba_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_89b11d5aa2ba_20.office check_89b11d5aa2ba_20.remit = .yes :=
  seen_iff check_89b11d5aa2ba_20 e
example : tests check_89b11d5aa2ba_20 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第九条（节选）　设区的市、县（市、区）人民政府可以采取购买服务或者特许经营等方式，推进城市市政基础设施、市政公用事业的市场化运营。
机构身份与可选事项记录
-/
def check_c80f74b9c063_9 : Rule :=
  ⟨"设区的市、县（市、区）人民政府", "采取购买服务或者特许经营等方式，推进城市市政基础设施、市政公用事业的市场化运营", .permission⟩
theorem rule_c80f74b9c063_9 (e : Evidence) :
    review check_c80f74b9c063_9 e = finding check_c80f74b9c063_9.role true ↔ e.sameCase = true ∧
    e.identity check_c80f74b9c063_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c80f74b9c063_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c80f74b9c063_9.office check_c80f74b9c063_9.remit = .yes :=
  seen_iff check_c80f74b9c063_9 e
example : tests check_c80f74b9c063_9 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838826085062b5
原文节选
第四条（节选）　县级以上总工会负责本行政区域内的工会劳动法律监督工作。
机构身份与职责记录
-/
def check_e849a244c811_4 : Rule :=
  ⟨"县级以上总工会", "本行政区域内的工会劳动法律监督工作", .responsible⟩
theorem rule_e849a244c811_4 (e : Evidence) :
    review check_e849a244c811_4 e = finding check_e849a244c811_4.role true ↔ e.sameCase = true ∧
    e.identity check_e849a244c811_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e849a244c811_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e849a244c811_4.office check_e849a244c811_4.remit = .yes :=
  seen_iff check_e849a244c811_4 e
example : tests check_e849a244c811_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《湖南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176936dfe001600
原文节选
第三十五条（节选）　省人民政府林业主管部门以及设区的市、自治州和县（市、区）人民政府风景名胜区主管部门负责组织拟订本行政区域内风景名胜事业发展规划，对风景名胜资源进行调查、评价，负责风景名胜区设立、规划、建设的审查、报批等工作，监督检查风景名胜区规划的实施情况和资源保护状况，指导监督风景名胜区管理机构的工作。
机构身份与职责记录
-/
def check_5c502569772d_35 : Rule :=
  ⟨"省人民政府林业主管部门以及设区的市、自治州和县（市、区）人民政府风景名胜区主管部门", "组织拟订本行政区域内风景名胜事业发展规划，对风景名胜资源进行调查、评价，负责风景名胜区设立、规划、建设的审查、报批等工作，监督检查风景名胜区规划的实施情况和资源保护状况，指导监督风景名胜区管理机构的工作", .responsible⟩
theorem rule_5c502569772d_35 (e : Evidence) :
    review check_5c502569772d_35 e = finding check_5c502569772d_35.role true ↔ e.sameCase = true ∧
    e.identity check_5c502569772d_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c502569772d_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c502569772d_35.office check_5c502569772d_35.remit = .yes :=
  seen_iff check_5c502569772d_35 e
example : tests check_5c502569772d_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
