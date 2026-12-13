import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea31c61144d
原文节选
第二十九条（节选）　消防救援机构应当将单位或者个人违反消防法律、法规的情况按照规定向社会公开，并通报信用信息征集服务机构纳入信用档案。
同一办理主体的机构身份与应办事项记录
-/
def check_4ce3e9d15f02_29 : Rule :=
  ⟨"消防救援机构", "将单位或者个人违反消防法律、法规的情况按照规定向社会公开，并通报信用信息征集服务机构纳入信用档案", .duty⟩
theorem rule_4ce3e9d15f02_29 (e : Evidence) :
    review check_4ce3e9d15f02_29 e = finding check_4ce3e9d15f02_29.role true ↔ e.sameCase = true ∧
    e.identity check_4ce3e9d15f02_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4ce3e9d15f02_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4ce3e9d15f02_29.office check_4ce3e9d15f02_29.remit = .yes :=
  seen_iff check_4ce3e9d15f02_29 e
example : tests check_4ce3e9d15f02_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
