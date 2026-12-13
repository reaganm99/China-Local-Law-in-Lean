import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第五条（节选）　市、县级人民政府交通运输主管部门负责本行政区域内城市公共汽车客运管理工作，其所属的城市公共汽车客运管理机构具体负责日常管理工作。
机构身份与职责记录
-/
def check_5d78b5f33c4b_5 : Rule :=
  ⟨"市、县级人民政府交通运输主管部门", "本行政区域内城市公共汽车客运管理工作，其所属的城市公共汽车客运管理机构具体负责日常管理工作", .responsible⟩
theorem rule_5d78b5f33c4b_5 (e : Evidence) :
    review check_5d78b5f33c4b_5 e = finding check_5d78b5f33c4b_5.role true ↔ e.sameCase = true ∧
    e.identity check_5d78b5f33c4b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5d78b5f33c4b_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5d78b5f33c4b_5.office check_5d78b5f33c4b_5.remit = .yes :=
  seen_iff check_5d78b5f33c4b_5 e
example : tests check_5d78b5f33c4b_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第二十条（节选）　市、县级人民政府应当依法制定重污染天气应对预案，报上一级人民政府生态环境主管部门备案并公布。
机构身份与应办事项记录
-/
def check_a1c784951de7_20 : Rule :=
  ⟨"市、县级人民政府", "依法制定重污染天气应对预案，报上一级人民政府生态环境主管部门备案并公布", .duty⟩
theorem rule_a1c784951de7_20 (e : Evidence) :
    review check_a1c784951de7_20 e = finding check_a1c784951de7_20.role true ↔ e.sameCase = true ∧
    e.identity check_a1c784951de7_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1c784951de7_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1c784951de7_20.office check_a1c784951de7_20.remit = .yes :=
  seen_iff check_a1c784951de7_20 e
example : tests check_a1c784951de7_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
