import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第十三条（节选）　市、区县人民政府应当对其核定公布的文物保护单位，自公布之日起一年内，划定并公布保护范围，作出标志说明，建立记录档案，设置专门机构或者指定专人负责管理。
机构身份与应办事项记录
-/
def check_01dfc3440344_13 : Rule :=
  ⟨"市、区县人民政府", "对其核定公布的文物保护单位，自公布之日起一年内，划定并公布保护范围，作出标志说明，建立记录档案，设置专门机构或者指定专人负责管理", .duty⟩
theorem rule_01dfc3440344_13 (e : Evidence) :
    review check_01dfc3440344_13 e = finding check_01dfc3440344_13.role true ↔ e.sameCase = true ∧
    e.identity check_01dfc3440344_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_01dfc3440344_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_01dfc3440344_13.office check_01dfc3440344_13.remit = .yes :=
  seen_iff check_01dfc3440344_13 e
example : tests check_01dfc3440344_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第五条（节选）　市、区县总工会、产业工会负责指导和协调本地区、本系统企业民主管理工作，监督企业建立和完善民主管理制度。
机构身份与职责记录
-/
def check_fbb1087d55a0_5 : Rule :=
  ⟨"市、区县总工会、产业工会", "指导和协调本地区、本系统企业民主管理工作，监督企业建立和完善民主管理制度", .responsible⟩
theorem rule_fbb1087d55a0_5 (e : Evidence) :
    review check_fbb1087d55a0_5 e = finding check_fbb1087d55a0_5.role true ↔ e.sameCase = true ∧
    e.identity check_fbb1087d55a0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fbb1087d55a0_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fbb1087d55a0_5.office check_fbb1087d55a0_5.remit = .yes :=
  seen_iff check_fbb1087d55a0_5 e
example : tests check_fbb1087d55a0_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第二十九条（节选）　建设工程勘察、设计单位应当在建设工程施工前，向施工单位和监理单位说明建设工程勘察、设计意图，解释建设工程勘察、设计文件，并及时解决施工中出现的勘察、设计问题。
机构身份与应办事项记录
-/
def check_09679902a487_29 : Rule :=
  ⟨"建设工程勘察、设计单位", "在建设工程施工前，向施工单位和监理单位说明建设工程勘察、设计意图，解释建设工程勘察、设计文件，并及时解决施工中出现的勘察、设计问题", .duty⟩
theorem rule_09679902a487_29 (e : Evidence) :
    review check_09679902a487_29 e = finding check_09679902a487_29.role true ↔ e.sameCase = true ∧
    e.identity check_09679902a487_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_09679902a487_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_09679902a487_29.office check_09679902a487_29.remit = .yes :=
  seen_iff check_09679902a487_29 e
example : tests check_09679902a487_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
