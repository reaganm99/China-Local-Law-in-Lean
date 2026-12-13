import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《洛阳市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851ee9211a7
原文节选
第四十条（节选）　市人民政府可根据本条例制定具体实施办法。
转引依据与办理记录
-/
def check_9ed1898c7425_40 : Rule :=
  ⟨"市人民政府可", "本条例", "制定具体实施办法", .direct⟩
theorem rule_9ed1898c7425_40 (e : Evidence) :
    documented check_9ed1898c7425_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_9ed1898c7425_40.matter = .yes ∧
      e.identified check_9ed1898c7425_40.basis = .yes ∧ e.fits check_9ed1898c7425_40.matter check_9ed1898c7425_40.basis = .yes ∧
      condition check_9ed1898c7425_40.mode e = true ∧ e.performed check_9ed1898c7425_40.basis check_9ed1898c7425_40.action = .yes :=
  documented_iff check_9ed1898c7425_40 e
example : tests check_9ed1898c7425_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
