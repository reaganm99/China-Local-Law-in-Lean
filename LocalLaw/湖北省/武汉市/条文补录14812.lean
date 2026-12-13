import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第二十条（节选）　市、区人民政府及其有关部门应当全面推行以“双随机、一公开”监管为基本手段、以重点监管为补充、以信用监管为基础的监管机制，依法对企业进行监管，实行监管全覆盖。
机构身份与应办事项记录
-/
def check_eea03cf3f952_20 : Rule :=
  ⟨"市、区人民政府及其有关部门", "全面推行以“双随机、一公开”监管为基本手段、以重点监管为补充、以信用监管为基础的监管机制，依法对企业进行监管，实行监管全覆盖", .duty⟩
theorem rule_eea03cf3f952_20 (e : Evidence) :
    review check_eea03cf3f952_20 e = finding check_eea03cf3f952_20.role true ↔ e.sameCase = true ∧
    e.identity check_eea03cf3f952_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_eea03cf3f952_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_eea03cf3f952_20.office check_eea03cf3f952_20.remit = .yes :=
  seen_iff check_eea03cf3f952_20 e
example : tests check_eea03cf3f952_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
