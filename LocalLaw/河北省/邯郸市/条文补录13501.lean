import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第五十五条（节选）　城镇体系规划、总体规划、乡规划和村庄规划的修改按照第十条之规定程序报批。
转引依据与办理记录
-/
def check_9bed9089730c_55 : Rule :=
  ⟨"城镇体系规划、总体规划、乡规划和村庄规划的修改", "第十条之规定程序", "报批", .direct⟩
theorem rule_9bed9089730c_55 (e : Evidence) :
    documented check_9bed9089730c_55 e = true ↔ e.sameVersion = true ∧ e.inScope check_9bed9089730c_55.matter = .yes ∧
      e.identified check_9bed9089730c_55.basis = .yes ∧ e.fits check_9bed9089730c_55.matter check_9bed9089730c_55.basis = .yes ∧
      condition check_9bed9089730c_55.mode e = true ∧ e.performed check_9bed9089730c_55.basis check_9bed9089730c_55.action = .yes :=
  documented_iff check_9bed9089730c_55 e
example : tests check_9bed9089730c_55 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《邯郸市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e
原文节选
第四十一条（节选）　市人民政府可根据本条例制定实施细则。
转引依据与办理记录
-/
def check_f0d16e0372f3_41 : Rule :=
  ⟨"市人民政府可", "本条例", "制定实施细则", .direct⟩
theorem rule_f0d16e0372f3_41 (e : Evidence) :
    documented check_f0d16e0372f3_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_f0d16e0372f3_41.matter = .yes ∧
      e.identified check_f0d16e0372f3_41.basis = .yes ∧ e.fits check_f0d16e0372f3_41.matter check_f0d16e0372f3_41.basis = .yes ∧
      condition check_f0d16e0372f3_41.mode e = true ∧ e.performed check_f0d16e0372f3_41.basis check_f0d16e0372f3_41.action = .yes :=
  documented_iff check_f0d16e0372f3_41 e
example : tests check_f0d16e0372f3_41 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
