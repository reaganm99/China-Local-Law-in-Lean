import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《东营市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023977f185da9
原文节选
第十四条（节选）　农村生活垃圾分类标准遵循因地制宜、简单方便、经济适用的原则，参照相关规定、标准实施。
参照依据与可比性记录
-/
def check_6c99f1471f73_14 : Rule :=
  ⟨"农村生活垃圾分类标准遵循因地制宜、简单方便、经济适用的原则，", "相关规定、标准", "实施", .reference⟩
theorem rule_6c99f1471f73_14 (e : Evidence) :
    documented check_6c99f1471f73_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_6c99f1471f73_14.matter = .yes ∧
      e.identified check_6c99f1471f73_14.basis = .yes ∧ e.fits check_6c99f1471f73_14.matter check_6c99f1471f73_14.basis = .yes ∧
      condition check_6c99f1471f73_14.mode e = true ∧ e.performed check_6c99f1471f73_14.basis check_6c99f1471f73_14.action = .yes :=
  documented_iff check_6c99f1471f73_14 e
example : tests check_6c99f1471f73_14 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
