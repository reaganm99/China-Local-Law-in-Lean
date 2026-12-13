import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第四条（节选）　市、旗（市、区）人民政府统筹推动乡村人居环境建设管理工作，将乡村人居环境建设管理纳入国民经济和社会发展规划，建立资金保障、政策支持、属地责任、群众参与、督查激励等长效制度机制。
明示公共机构与工作事项核对
-/
def check_23f7c63f326b_4 : Rule :=
  ⟨"市、旗（市、区）人民政府", "统筹推动乡村人居环境建设管理工作，将乡村人居环境建设管理纳入国民经济和社会发展规划，建立资金保障、政策支持、属地责任、群众参与、督查激励等长效制度机制", .responsible⟩
theorem rule_23f7c63f326b_4 (e : Evidence) :
    review check_23f7c63f326b_4 e = finding check_23f7c63f326b_4.role true ↔ e.sameCase = true ∧
    e.identity check_23f7c63f326b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_23f7c63f326b_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_23f7c63f326b_4.office check_23f7c63f326b_4.remit = .yes :=
  seen_iff check_23f7c63f326b_4 e
example : tests check_23f7c63f326b_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
