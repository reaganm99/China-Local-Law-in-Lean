import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《滨州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245d2fa56b34
原文节选
第八条（节选）　农村生活垃圾分类应当遵循因地制宜、简单方便、经济适用的原则，参照相关规定、标准实施。
参照依据与可比性记录
-/
def check_d22a4a909097_8 : Rule :=
  ⟨"农村生活垃圾分类应当遵循因地制宜、简单方便、经济适用的原则，", "相关规定、标准", "实施", .reference⟩
theorem rule_d22a4a909097_8 (e : Evidence) :
    documented check_d22a4a909097_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_d22a4a909097_8.matter = .yes ∧
      e.identified check_d22a4a909097_8.basis = .yes ∧ e.fits check_d22a4a909097_8.matter check_d22a4a909097_8.basis = .yes ∧
      condition check_d22a4a909097_8.mode e = true ∧ e.performed check_d22a4a909097_8.basis check_d22a4a909097_8.action = .yes :=
  documented_iff check_d22a4a909097_8 e
example : tests check_d22a4a909097_8 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
