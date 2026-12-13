import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
原文节选
第二十一条（节选）　宗教事务部门依法对互联网宗教信息服务进行监督管理，网信、公安等部门在各自职责范围内依法负责有关行政管理工作。
明示公共机构与工作事项核对
-/
def check_4ffb1ac4cf33_21 : Rule :=
  ⟨"宗教事务部门", "依法对互联网宗教信息服务进行监督管理，网信、公安等部门在各自职责范围内依法负责有关行政管理工作", .responsible⟩
theorem rule_4ffb1ac4cf33_21 (e : Evidence) :
    review check_4ffb1ac4cf33_21 e = finding check_4ffb1ac4cf33_21.role true ↔ e.sameCase = true ∧
    e.identity check_4ffb1ac4cf33_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4ffb1ac4cf33_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4ffb1ac4cf33_21.office check_4ffb1ac4cf33_21.remit = .yes :=
  seen_iff check_4ffb1ac4cf33_21 e
example : tests check_4ffb1ac4cf33_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
