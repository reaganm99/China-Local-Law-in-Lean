import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第六条（节选）　居民委员会、村民委员会协助人民政府开展建筑外立面管理工作，组织和动员居民、村民参加建筑外立面维护工作。
分句明示机构与承办事项
-/
def check_46c3ea00d35f_6 : Rule :=
  ⟨"居民委员会、村民委员会", "协助人民政府开展建筑外立面管理工作，组织和动员居民、村民参加建筑外立面维护工作", .responsible⟩
theorem rule_46c3ea00d35f_6 (e : Evidence) :
    review check_46c3ea00d35f_6 e = finding check_46c3ea00d35f_6.role true ↔ e.sameCase = true ∧
    e.identity check_46c3ea00d35f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_46c3ea00d35f_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_46c3ea00d35f_6.office check_46c3ea00d35f_6.remit = .yes :=
  seen_iff check_46c3ea00d35f_6 e
example : tests check_46c3ea00d35f_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《江门市市区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd2e9129b47e8
原文节选
第六条（节选）　村民委员会、居民委员会协助人民政府及有关部门做好山体保护工作，组织、动员村民、居民参与山体保护。
分句明示机构与承办事项
-/
def check_9579775e6cac_6 : Rule :=
  ⟨"村民委员会、居民委员会", "协助人民政府及有关部门做好山体保护工作，组织、动员村民、居民参与山体保护", .responsible⟩
theorem rule_9579775e6cac_6 (e : Evidence) :
    review check_9579775e6cac_6 e = finding check_9579775e6cac_6.role true ↔ e.sameCase = true ∧
    e.identity check_9579775e6cac_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9579775e6cac_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9579775e6cac_6.office check_9579775e6cac_6.remit = .yes :=
  seen_iff check_9579775e6cac_6 e
example : tests check_9579775e6cac_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
