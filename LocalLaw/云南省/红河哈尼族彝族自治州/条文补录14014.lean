import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《红河哈尼族彝族自治州留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019898266eba0cca
原文节选
第三十三条（节选）　自治州人民政府可以根据本条例制定具体实施办法。
转引依据与办理记录
-/
def check_641f3b59ba48_33 : Rule :=
  ⟨"自治州人民政府可以", "本条例", "制定具体实施办法", .direct⟩
theorem rule_641f3b59ba48_33 (e : Evidence) :
    documented check_641f3b59ba48_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_641f3b59ba48_33.matter = .yes ∧
      e.identified check_641f3b59ba48_33.basis = .yes ∧ e.fits check_641f3b59ba48_33.matter check_641f3b59ba48_33.basis = .yes ∧
      condition check_641f3b59ba48_33.mode e = true ∧ e.performed check_641f3b59ba48_33.basis check_641f3b59ba48_33.action = .yes :=
  documented_iff check_641f3b59ba48_33 e
example : tests check_641f3b59ba48_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
