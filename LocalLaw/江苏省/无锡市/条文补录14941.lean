import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第二十九条（节选）　公安部门负责养犬管理的日常指导工作，并具体负责养犬登记、捕杀狂犬，查处违法养犬等行为。
明示公共机构与工作事项核对
-/
def check_5109e43796b2_29 : Rule :=
  ⟨"公安部门", "负责养犬管理的日常指导工作，并具体负责养犬登记、捕杀狂犬，查处违法养犬等行为", .responsible⟩
theorem rule_5109e43796b2_29 (e : Evidence) :
    review check_5109e43796b2_29 e = finding check_5109e43796b2_29.role true ↔ e.sameCase = true ∧
    e.identity check_5109e43796b2_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5109e43796b2_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5109e43796b2_29.office check_5109e43796b2_29.remit = .yes :=
  seen_iff check_5109e43796b2_29 e
example : tests check_5109e43796b2_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《无锡市开发区人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4
原文节选
第四条（节选）　市人民代表大会常务委员会协调推进全市开发区人大工作，对县级市、区开发区人大工作进行指导。
明示公共机构与工作事项核对
-/
def check_c940665d0840_4 : Rule :=
  ⟨"市人民代表大会常务委员会", "协调推进全市开发区人大工作，对县级市、区开发区人大工作进行指导", .responsible⟩
theorem rule_c940665d0840_4 (e : Evidence) :
    review check_c940665d0840_4 e = finding check_c940665d0840_4.role true ↔ e.sameCase = true ∧
    e.identity check_c940665d0840_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c940665d0840_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c940665d0840_4.office check_c940665d0840_4.remit = .yes :=
  seen_iff check_c940665d0840_4 e
example : tests check_c940665d0840_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第九条（节选）　发展改革部门会同水行政主管部门，根据国家和省有关规定、用水定额、本地区用水状况、水源预测以及上一级水行政主管部门下达的取水控制总量等，制定本行政区域年度用水计划，对年度用水实行总量控制和强度控制。
明示公共机构与工作事项核对
-/
def check_27c77244cd8b_9 : Rule :=
  ⟨"发展改革部门", "会同水行政主管部门，根据国家和省有关规定、用水定额、本地区用水状况、水源预测以及上一级水行政主管部门下达的取水控制总量等，制定本行政区域年度用水计划，对年度用水实行总量控制和强度控制", .responsible⟩
theorem rule_27c77244cd8b_9 (e : Evidence) :
    review check_27c77244cd8b_9 e = finding check_27c77244cd8b_9.role true ↔ e.sameCase = true ∧
    e.identity check_27c77244cd8b_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_27c77244cd8b_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_27c77244cd8b_9.office check_27c77244cd8b_9.remit = .yes :=
  seen_iff check_27c77244cd8b_9 e
example : tests check_27c77244cd8b_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第三十四条（节选）　公安、市场监管、地方金融监管、税务等部门依法做好单用途预付卡管理相关工作。
明示公共机构与工作事项核对
-/
def check_db966d46a0bc_34 : Rule :=
  ⟨"公安、市场监管、地方金融监管、税务等部门", "依法做好单用途预付卡管理相关工作", .responsible⟩
theorem rule_db966d46a0bc_34 (e : Evidence) :
    review check_db966d46a0bc_34 e = finding check_db966d46a0bc_34.role true ↔ e.sameCase = true ∧
    e.identity check_db966d46a0bc_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_db966d46a0bc_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_db966d46a0bc_34.office check_db966d46a0bc_34.remit = .yes :=
  seen_iff check_db966d46a0bc_34 e
example : tests check_db966d46a0bc_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第十三条（节选）　市人民政府统筹推进建设全市统一的车联网数据管理服务平台，依法采集和管理全市车联网实时运行数据。
明示公共机构与工作事项核对
-/
def check_1449a441bb63_13 : Rule :=
  ⟨"市人民政府", "统筹推进建设全市统一的车联网数据管理服务平台，依法采集和管理全市车联网实时运行数据", .responsible⟩
theorem rule_1449a441bb63_13 (e : Evidence) :
    review check_1449a441bb63_13 e = finding check_1449a441bb63_13.role true ↔ e.sameCase = true ∧
    e.identity check_1449a441bb63_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1449a441bb63_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1449a441bb63_13.office check_1449a441bb63_13.remit = .yes :=
  seen_iff check_1449a441bb63_13 e
example : tests check_1449a441bb63_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
