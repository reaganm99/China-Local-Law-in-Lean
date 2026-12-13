import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文节选
第六条（节选）　农村生活垃圾分类标准遵循因地制宜、简单方便、经济适用的原则，参照相关规定、标准实施。
参照依据与可比性记录
-/
def check_5258097beab7_6 : Rule :=
  ⟨"农村生活垃圾分类标准遵循因地制宜、简单方便、经济适用的原则，", "相关规定、标准", "实施", .reference⟩
theorem rule_5258097beab7_6 (e : Evidence) :
    documented check_5258097beab7_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_5258097beab7_6.matter = .yes ∧
      e.identified check_5258097beab7_6.basis = .yes ∧ e.fits check_5258097beab7_6.matter check_5258097beab7_6.basis = .yes ∧
      condition check_5258097beab7_6.mode e = true ∧ e.performed check_5258097beab7_6.basis check_5258097beab7_6.action = .yes :=
  documented_iff check_5258097beab7_6 e
example : tests check_5258097beab7_6 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
