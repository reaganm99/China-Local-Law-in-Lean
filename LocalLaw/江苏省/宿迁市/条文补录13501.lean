import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第十六条（节选）　改变城市绿线范围内在建的或者预留的绿地用途，其绿线的变更，依照有关城乡规划的法律、法规执行。
转引依据与办理记录
-/
def check_bd5ad874cf01_16 : Rule :=
  ⟨"改变城市绿线范围内在建的或者预留的绿地用途，其绿线的变更，", "有关城乡规划的法律、法规", "执行", .direct⟩
theorem rule_bd5ad874cf01_16 (e : Evidence) :
    documented check_bd5ad874cf01_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_bd5ad874cf01_16.matter = .yes ∧
      e.identified check_bd5ad874cf01_16.basis = .yes ∧ e.fits check_bd5ad874cf01_16.matter check_bd5ad874cf01_16.basis = .yes ∧
      condition check_bd5ad874cf01_16.mode e = true ∧ e.performed check_bd5ad874cf01_16.basis check_bd5ad874cf01_16.action = .yes :=
  documented_iff check_bd5ad874cf01_16 e
example : tests check_bd5ad874cf01_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
