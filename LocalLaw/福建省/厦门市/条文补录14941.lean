import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第五十七条（节选）　市人民政府依据本条例制定本市农村地区环境卫生管理具体规定。
明示公共机构与工作事项核对
-/
def check_d60bbb56fa37_57 : Rule :=
  ⟨"市人民政府", "依据本条例制定本市农村地区环境卫生管理具体规定", .responsible⟩
theorem rule_d60bbb56fa37_57 (e : Evidence) :
    review check_d60bbb56fa37_57 e = finding check_d60bbb56fa37_57.role true ↔ e.sameCase = true ∧
    e.identity check_d60bbb56fa37_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d60bbb56fa37_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d60bbb56fa37_57.office check_d60bbb56fa37_57.remit = .yes :=
  seen_iff check_d60bbb56fa37_57 e
example : tests check_d60bbb56fa37_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第九条（节选）　市园林风景行政主管部门根据调查评价结果，会同有关部门划定风景名胜资源保护范围，明确管理责任，报市人民政府审定公布，并设立标志。
明示公共机构与工作事项核对
-/
def check_7f80dd1bf002_9 : Rule :=
  ⟨"市园林风景行政主管部门", "根据调查评价结果，会同有关部门划定风景名胜资源保护范围，明确管理责任，报市人民政府审定公布，并设立标志", .responsible⟩
theorem rule_7f80dd1bf002_9 (e : Evidence) :
    review check_7f80dd1bf002_9 e = finding check_7f80dd1bf002_9.role true ↔ e.sameCase = true ∧
    e.identity check_7f80dd1bf002_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7f80dd1bf002_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7f80dd1bf002_9.office check_7f80dd1bf002_9.remit = .yes :=
  seen_iff check_7f80dd1bf002_9 e
example : tests check_7f80dd1bf002_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第十五条（节选）　市、区文化主管部门会同商务等有关行政部门，对厦门老字号历史进行挖掘整理，对商贸文化历史进行调查，鼓励编撰厦门老字号历史丛书和专著，鼓励设立厦门老字号展示场所。
明示公共机构与工作事项核对
-/
def check_43d34c56fa59_15 : Rule :=
  ⟨"市、区文化主管部门", "会同商务等有关行政部门，对厦门老字号历史进行挖掘整理，对商贸文化历史进行调查，鼓励编撰厦门老字号历史丛书和专著，鼓励设立厦门老字号展示场所", .responsible⟩
theorem rule_43d34c56fa59_15 (e : Evidence) :
    review check_43d34c56fa59_15 e = finding check_43d34c56fa59_15.role true ↔ e.sameCase = true ∧
    e.identity check_43d34c56fa59_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_43d34c56fa59_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_43d34c56fa59_15.office check_43d34c56fa59_15.remit = .yes :=
  seen_iff check_43d34c56fa59_15 e
example : tests check_43d34c56fa59_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
