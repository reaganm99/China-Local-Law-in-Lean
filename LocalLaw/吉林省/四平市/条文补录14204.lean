import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
原文节选
第三十二条（节选）　违反本条例第二十三条、第二十四条第二项至第四项规定，按照《吉林省城市供热条例》有关规定执行。
转引依据与办理记录
-/
def check_efd72403a056_32 : Rule :=
  ⟨"违反本条例第二十三条、第二十四条第二项至第四项规定，", "《吉林省城市供热条例》有关规定", "执行", .direct⟩
theorem rule_efd72403a056_32 (e : Evidence) :
    documented check_efd72403a056_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_efd72403a056_32.matter = .yes ∧
      e.identified check_efd72403a056_32.basis = .yes ∧ e.fits check_efd72403a056_32.matter check_efd72403a056_32.basis = .yes ∧
      condition check_efd72403a056_32.mode e = true ∧ e.performed check_efd72403a056_32.basis check_efd72403a056_32.action = .yes :=
  documented_iff check_efd72403a056_32 e
example : tests check_efd72403a056_32 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
