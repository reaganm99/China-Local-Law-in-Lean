import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第四条（节选）　村（居）民委员会可以根据本条例制定村（居）规民约，建立群众性保护组织，开展社区营造活动，协助做好历史文化名城保护工作。
机构身份与可选事项记录
-/
def check_5233eeaf1b03_4 : Rule :=
  ⟨"村（居）民委员会", "根据本条例制定村（居）规民约，建立群众性保护组织，开展社区营造活动，协助做好历史文化名城保护工作", .permission⟩
theorem rule_5233eeaf1b03_4 (e : Evidence) :
    review check_5233eeaf1b03_4 e = finding check_5233eeaf1b03_4.role true ↔ e.sameCase = true ∧
    e.identity check_5233eeaf1b03_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5233eeaf1b03_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5233eeaf1b03_4.office check_5233eeaf1b03_4.remit = .yes :=
  seen_iff check_5233eeaf1b03_4 e
example : tests check_5233eeaf1b03_4 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《泉州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fea7e42bad
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当自本条例公布之日起一年内制定实施本条例的相关政策措施。
机构身份与应办事项记录
-/
def check_046eb2027b2f_37 : Rule :=
  ⟨"市、县（市、区）人民政府", "自本条例公布之日起一年内制定实施本条例的相关政策措施", .duty⟩
theorem rule_046eb2027b2f_37 (e : Evidence) :
    review check_046eb2027b2f_37 e = finding check_046eb2027b2f_37.role true ↔ e.sameCase = true ∧
    e.identity check_046eb2027b2f_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_046eb2027b2f_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_046eb2027b2f_37.office check_046eb2027b2f_37.remit = .yes :=
  seen_iff check_046eb2027b2f_37 e
example : tests check_046eb2027b2f_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
