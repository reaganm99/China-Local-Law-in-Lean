import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第五十一条（节选）　市人民政府、县（区、市）可以根据本条例，制定城市建设管理的具体实施办法。
转引依据与办理记录
-/
def check_45e070625b82_51 : Rule :=
  ⟨"市人民政府、县（区、市）可以", "本条例", "制定城市建设管理的具体实施办法", .direct⟩
theorem rule_45e070625b82_51 (e : Evidence) :
    documented check_45e070625b82_51 e = true ↔ e.sameVersion = true ∧ e.inScope check_45e070625b82_51.matter = .yes ∧
      e.identified check_45e070625b82_51.basis = .yes ∧ e.fits check_45e070625b82_51.matter check_45e070625b82_51.basis = .yes ∧
      condition check_45e070625b82_51.mode e = true ∧ e.performed check_45e070625b82_51.basis check_45e070625b82_51.action = .yes :=
  documented_iff check_45e070625b82_51 e
example : tests check_45e070625b82_51 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
原文节选
第四十九条（节选）　本市行政区域内非雅鲁藏布江流域河流参照本条例加以保护。
参照依据与可比性记录
-/
def check_c45053ce1cc2_49 : Rule :=
  ⟨"本市行政区域内非雅鲁藏布江流域河流", "本条例", "加以保护", .reference⟩
theorem rule_c45053ce1cc2_49 (e : Evidence) :
    documented check_c45053ce1cc2_49 e = true ↔ e.sameVersion = true ∧ e.inScope check_c45053ce1cc2_49.matter = .yes ∧
      e.identified check_c45053ce1cc2_49.basis = .yes ∧ e.fits check_c45053ce1cc2_49.matter check_c45053ce1cc2_49.basis = .yes ∧
      condition check_c45053ce1cc2_49.mode e = true ∧ e.performed check_c45053ce1cc2_49.basis check_c45053ce1cc2_49.action = .yes :=
  documented_iff check_c45053ce1cc2_49 e
example : tests check_c45053ce1cc2_49 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
