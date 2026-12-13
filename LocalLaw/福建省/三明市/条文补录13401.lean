import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第七十条（节选）　常务委员会可以选取调整对象具体、法律关系清晰、便于操作执行等的立法事项，以不分章节、短小精悍、务实管用的“小切口”形式进行专门立法。
机构身份与可选事项记录
-/
def check_098a6b3f1848_70 : Rule :=
  ⟨"常务委员会", "选取调整对象具体、法律关系清晰、便于操作执行等的立法事项，以不分章节、短小精悍、务实管用的“小切口”形式进行专门立法", .permission⟩
theorem rule_098a6b3f1848_70 (e : Evidence) :
    review check_098a6b3f1848_70 e = finding check_098a6b3f1848_70.role true ↔ e.sameCase = true ∧
    e.identity check_098a6b3f1848_70.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_098a6b3f1848_70.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_098a6b3f1848_70.office check_098a6b3f1848_70.remit = .yes :=
  seen_iff check_098a6b3f1848_70 e
example : tests check_098a6b3f1848_70 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
