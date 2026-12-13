import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《湛江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533d36c671caf
原文节选
第十八条（节选）　违反本条例规定的行为，依照相关法律法规予以处理。
转引依据与办理记录
-/
def check_ac42e859a8df_18 : Rule :=
  ⟨"违反本条例规定的行为，", "相关法律法规", "予以处理", .direct⟩
theorem rule_ac42e859a8df_18 (e : Evidence) :
    documented check_ac42e859a8df_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_ac42e859a8df_18.matter = .yes ∧
      e.identified check_ac42e859a8df_18.basis = .yes ∧ e.fits check_ac42e859a8df_18.matter check_ac42e859a8df_18.basis = .yes ∧
      condition check_ac42e859a8df_18.mode e = true ∧ e.performed check_ac42e859a8df_18.basis check_ac42e859a8df_18.action = .yes :=
  documented_iff check_ac42e859a8df_18 e
example : tests check_ac42e859a8df_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
