import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文节选
第二十四条（节选）　县级以上人民政府生态环境主管部门对本行政区域内的集中式饮用水水源保护工作实施统一监督管理，负责集中式饮用水水源保护区域环境质量评估、环境监测、水污染的防治。
分句明示机构与承办事项
-/
def check_057b76f6d51c_24 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门", "对本行政区域内的集中式饮用水水源保护工作实施统一监督管理，负责集中式饮用水水源保护区域环境质量评估、环境监测、水污染的防治", .responsible⟩
theorem rule_057b76f6d51c_24 (e : Evidence) :
    review check_057b76f6d51c_24 e = finding check_057b76f6d51c_24.role true ↔ e.sameCase = true ∧
    e.identity check_057b76f6d51c_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_057b76f6d51c_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_057b76f6d51c_24.office check_057b76f6d51c_24.remit = .yes :=
  seen_iff check_057b76f6d51c_24 e
example : tests check_057b76f6d51c_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
