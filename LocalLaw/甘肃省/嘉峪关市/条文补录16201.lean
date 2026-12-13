import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第九条（节选）　常务委员会法制工作机构根据各方面提出的立法项目，在常务委员会每届任期的最后一年拟订下一届五年立法规划建议草案；
分句明示机构与承办事项
-/
def check_212ad163d4c3_9 : Rule :=
  ⟨"常务委员会法制工作机构", "根据各方面提出的立法项目，在常务委员会每届任期的最后一年拟订下一届五年立法规划建议草案", .responsible⟩
theorem rule_212ad163d4c3_9 (e : Evidence) :
    review check_212ad163d4c3_9 e = finding check_212ad163d4c3_9.role true ↔ e.sameCase = true ∧
    e.identity check_212ad163d4c3_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_212ad163d4c3_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_212ad163d4c3_9.office check_212ad163d4c3_9.remit = .yes :=
  seen_iff check_212ad163d4c3_9 e
example : tests check_212ad163d4c3_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
