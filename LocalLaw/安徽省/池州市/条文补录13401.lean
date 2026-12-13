import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第二十三条（节选）　市和县、区人民政府应当按照国家规定健全以“双随机、一公开”和“互联网+监管”为基本手段，以重点监管为补充，以信用监管为基础的监管机制，推行跨部门联合监管，对新技术、新产业、新业态、新模式实行包容审慎监管，引导其健康规范发展。
机构身份与应办事项记录
-/
def check_61756dabb70e_23 : Rule :=
  ⟨"市和县、区人民政府", "按照国家规定健全以“双随机、一公开”和“互联网+监管”为基本手段，以重点监管为补充，以信用监管为基础的监管机制，推行跨部门联合监管，对新技术、新产业、新业态、新模式实行包容审慎监管，引导其健康规范发展", .duty⟩
theorem rule_61756dabb70e_23 (e : Evidence) :
    review check_61756dabb70e_23 e = finding check_61756dabb70e_23.role true ↔ e.sameCase = true ∧
    e.identity check_61756dabb70e_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_61756dabb70e_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_61756dabb70e_23.office check_61756dabb70e_23.remit = .yes :=
  seen_iff check_61756dabb70e_23 e
example : tests check_61756dabb70e_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
