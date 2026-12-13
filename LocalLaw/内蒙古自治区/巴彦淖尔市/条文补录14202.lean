import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文节选
第五十条（节选）　城际、城乡公交参照本条例公共汽电车管理的有关规定执行。
参照依据与可比性记录
-/
def check_b15b544c0e05_50 : Rule :=
  ⟨"城际、城乡公交", "本条例公共汽电车管理的有关规定", "执行", .reference⟩
theorem rule_b15b544c0e05_50 (e : Evidence) :
    documented check_b15b544c0e05_50 e = true ↔ e.sameVersion = true ∧ e.inScope check_b15b544c0e05_50.matter = .yes ∧
      e.identified check_b15b544c0e05_50.basis = .yes ∧ e.fits check_b15b544c0e05_50.matter check_b15b544c0e05_50.basis = .yes ∧
      condition check_b15b544c0e05_50.mode e = true ∧ e.performed check_b15b544c0e05_50.basis check_b15b544c0e05_50.action = .yes :=
  documented_iff check_b15b544c0e05_50 e
example : tests check_b15b544c0e05_50 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
