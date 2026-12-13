import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第二十三条（节选）　市和县、区人民政府应当健全以“双随机、一公开”监管和“互联网+监管”为基本手段、以重点监管为补充、以信用监管为基础的新型产品质量监管机制。
机构身份与应办事项记录
-/
def check_59c390957df4_23 : Rule :=
  ⟨"市和县、区人民政府", "健全以“双随机、一公开”监管和“互联网+监管”为基本手段、以重点监管为补充、以信用监管为基础的新型产品质量监管机制", .duty⟩
theorem rule_59c390957df4_23 (e : Evidence) :
    review check_59c390957df4_23 e = finding check_59c390957df4_23.role true ↔ e.sameCase = true ∧
    e.identity check_59c390957df4_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_59c390957df4_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_59c390957df4_23.office check_59c390957df4_23.remit = .yes :=
  seen_iff check_59c390957df4_23 e
example : tests check_59c390957df4_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
