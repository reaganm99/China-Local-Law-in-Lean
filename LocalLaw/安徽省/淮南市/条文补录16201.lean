import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第九条（节选）　城市管理行政执法部门和城乡规划、城乡建设、公安、工商行政管理、环境保护、交通运输、食品药品监督管理、商务、卫生、水利等城市管理相关部门在各自职责范围内做好城市管理工作。
分句明示机构与承办事项
-/
def check_46977e581c83_9 : Rule :=
  ⟨"城市管理行政执法部门和城乡规划、城乡建设、公安、工商行政管理、环境保护、交通运输、食品药品监督管理、商务、卫生、水利等城市管理相关部门", "在各自职责范围内做好城市管理工作", .responsible⟩
theorem rule_46977e581c83_9 (e : Evidence) :
    review check_46977e581c83_9 e = finding check_46977e581c83_9.role true ↔ e.sameCase = true ∧
    e.identity check_46977e581c83_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_46977e581c83_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_46977e581c83_9.office check_46977e581c83_9.remit = .yes :=
  seen_iff check_46977e581c83_9 e
example : tests check_46977e581c83_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
