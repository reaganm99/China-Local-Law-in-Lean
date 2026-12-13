import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第五条（节选）　市住房和城乡建设主管部门负责城市轨道交通建设的监督管理工作，市交通运输主管部门负责城市轨道交通运营的监督管理工作，共同组织实施本条例。
机构身份与职责记录
-/
def check_8bb90a4ad258_5 : Rule :=
  ⟨"市住房和城乡建设主管部门", "城市轨道交通建设的监督管理工作，市交通运输主管部门负责城市轨道交通运营的监督管理工作，共同组织实施本条例", .responsible⟩
theorem rule_8bb90a4ad258_5 (e : Evidence) :
    review check_8bb90a4ad258_5 e = finding check_8bb90a4ad258_5.role true ↔ e.sameCase = true ∧
    e.identity check_8bb90a4ad258_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8bb90a4ad258_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8bb90a4ad258_5.office check_8bb90a4ad258_5.remit = .yes :=
  seen_iff check_8bb90a4ad258_5 e
example : tests check_8bb90a4ad258_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
