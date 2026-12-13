import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第二十九条（节选）　市、有关县（市、区）人民政府制定三都澳海域重大海上污染事故应急预案，并配备相应应急物资和应急设施。
明示公共机构与工作事项核对
-/
def check_a22f20a4fa58_29 : Rule :=
  ⟨"市、有关县（市、区）人民政府", "制定三都澳海域重大海上污染事故应急预案，并配备相应应急物资和应急设施", .responsible⟩
theorem rule_a22f20a4fa58_29 (e : Evidence) :
    review check_a22f20a4fa58_29 e = finding check_a22f20a4fa58_29.role true ↔ e.sameCase = true ∧
    e.identity check_a22f20a4fa58_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a22f20a4fa58_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a22f20a4fa58_29.office check_a22f20a4fa58_29.remit = .yes :=
  seen_iff check_a22f20a4fa58_29 e
example : tests check_a22f20a4fa58_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第三十条（节选）　市、有关县（市、区）人民政府建立三都澳海域日常海上巡查和执法检查制度，组织生态环境、自然资源、海洋与渔业、海事、港口、住房和城乡建设、水利、林业等主管部门和公安机关、海警部门在海上进行巡查和联合执法检查，建立巡查档案，依法采取有效措施处理违法行为。
明示公共机构与工作事项核对
-/
def check_a22f20a4fa58_30 : Rule :=
  ⟨"市、有关县（市、区）人民政府", "建立三都澳海域日常海上巡查和执法检查制度，组织生态环境、自然资源、海洋与渔业、海事、港口、住房和城乡建设、水利、林业等主管部门和公安机关、海警部门在海上进行巡查和联合执法检查，建立巡查档案，依法采取有效措施处理违法行为", .responsible⟩
theorem rule_a22f20a4fa58_30 (e : Evidence) :
    review check_a22f20a4fa58_30 e = finding check_a22f20a4fa58_30.role true ↔ e.sameCase = true ∧
    e.identity check_a22f20a4fa58_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a22f20a4fa58_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a22f20a4fa58_30.office check_a22f20a4fa58_30.remit = .yes :=
  seen_iff check_a22f20a4fa58_30 e
example : tests check_a22f20a4fa58_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
