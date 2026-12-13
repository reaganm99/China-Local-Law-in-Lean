import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第五十二条（节选）　市人民政府可根据本条例制定实施细则。
转引依据与办理记录
-/
def check_412aa4014a8c_52 : Rule :=
  ⟨"市人民政府可", "本条例", "制定实施细则", .direct⟩
theorem rule_412aa4014a8c_52 (e : Evidence) :
    documented check_412aa4014a8c_52 e = true ↔ e.sameVersion = true ∧ e.inScope check_412aa4014a8c_52.matter = .yes ∧
      e.identified check_412aa4014a8c_52.basis = .yes ∧ e.fits check_412aa4014a8c_52.matter check_412aa4014a8c_52.basis = .yes ∧
      condition check_412aa4014a8c_52.mode e = true ∧ e.performed check_412aa4014a8c_52.basis check_412aa4014a8c_52.action = .yes :=
  documented_iff check_412aa4014a8c_52 e
example : tests check_412aa4014a8c_52 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
