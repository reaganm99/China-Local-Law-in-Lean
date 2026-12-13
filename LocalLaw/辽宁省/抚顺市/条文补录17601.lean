import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第五条（节选）　城区街道和居民委员会、乡（镇）和村民委员会、机关、团体、学校、企业事业单位，负责对本辖区、本单位人员进行殡葬改革的宣传，教育本辖区和本单位人员遵守殡葬管理的规定。
同一办理主体的机构身份与职责记录
-/
def check_7540a8dd8169_5 : Rule :=
  ⟨"城区街道和居民委员会、乡（镇）和村民委员会、机关、团体、学校、企业事业单位", "对本辖区、本单位人员进行殡葬改革的宣传，教育本辖区和本单位人员遵守殡葬管理的规定", .responsible⟩
theorem rule_7540a8dd8169_5 (e : Evidence) :
    review check_7540a8dd8169_5 e = finding check_7540a8dd8169_5.role true ↔ e.sameCase = true ∧
    e.identity check_7540a8dd8169_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7540a8dd8169_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7540a8dd8169_5.office check_7540a8dd8169_5.remit = .yes :=
  seen_iff check_7540a8dd8169_5 e
example : tests check_7540a8dd8169_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
