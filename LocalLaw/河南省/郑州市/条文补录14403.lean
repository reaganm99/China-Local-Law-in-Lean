import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第三十八条（节选）　市人民政府可根据本条例制定实施细则。
转引依据与办理记录
-/
def check_ca8aee5d1914_38 : Rule :=
  ⟨"市人民政府可", "本条例", "制定实施细则", .direct⟩
theorem rule_ca8aee5d1914_38 (e : Evidence) :
    documented check_ca8aee5d1914_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_ca8aee5d1914_38.matter = .yes ∧
      e.identified check_ca8aee5d1914_38.basis = .yes ∧ e.fits check_ca8aee5d1914_38.matter check_ca8aee5d1914_38.basis = .yes ∧
      condition check_ca8aee5d1914_38.mode e = true ∧ e.performed check_ca8aee5d1914_38.basis check_ca8aee5d1914_38.action = .yes :=
  documented_iff check_ca8aee5d1914_38 e
example : tests check_ca8aee5d1914_38 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
