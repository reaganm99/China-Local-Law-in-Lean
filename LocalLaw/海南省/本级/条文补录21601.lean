import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《海南省各级人民代表大会常务委员会信访工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e2fac4e99
原文节选
第十四条（节选）　对香港、澳门、台湾同胞和海外侨胞的来信来访按本规定办理。
明确转引的办理依据及事项
-/
def check_c556b32112ac_14 : Rule :=
  ⟨"对香港、澳门、台湾同胞和海外侨胞的来信来访", "本规定", "办理", .direct⟩
theorem rule_c556b32112ac_14 (e : Evidence) :
    documented check_c556b32112ac_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_c556b32112ac_14.matter = .yes ∧
      e.identified check_c556b32112ac_14.basis = .yes ∧ e.fits check_c556b32112ac_14.matter check_c556b32112ac_14.basis = .yes ∧
      condition check_c556b32112ac_14.mode e = true ∧ e.performed check_c556b32112ac_14.basis check_c556b32112ac_14.action = .yes :=
  documented_iff check_c556b32112ac_14 e
example : tests check_c556b32112ac_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
