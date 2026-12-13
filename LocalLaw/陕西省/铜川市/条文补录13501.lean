import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《铜川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49809b73d66
原文节选
第二十条（节选）　本条例施行后，养犬类型和数量不符合本条例规定的，养犬人应当自本条例施行之日起三个月内自行处置，逾期不处置的，按照本条例的规定处理。
转引依据与办理记录
-/
def check_2ce4053916b3_20 : Rule :=
  ⟨"本条例施行后，养犬类型和数量不符合本条例规定的，养犬人应当自本条例施行之日起三个月内自行处置，逾期不处置的，", "本条例的规定", "处理", .direct⟩
theorem rule_2ce4053916b3_20 (e : Evidence) :
    documented check_2ce4053916b3_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_2ce4053916b3_20.matter = .yes ∧
      e.identified check_2ce4053916b3_20.basis = .yes ∧ e.fits check_2ce4053916b3_20.matter check_2ce4053916b3_20.basis = .yes ∧
      condition check_2ce4053916b3_20.mode e = true ∧ e.performed check_2ce4053916b3_20.basis check_2ce4053916b3_20.action = .yes :=
  documented_iff check_2ce4053916b3_20 e
example : tests check_2ce4053916b3_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
