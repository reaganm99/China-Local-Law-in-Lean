import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《永州市城乡农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796
原文节选
第三十条（节选）　乡镇集贸市场管理参照本条例执行。
参照依据与可比性记录
-/
def check_24c5a6cae68f_30 : Rule :=
  ⟨"乡镇集贸市场管理", "本条例", "执行", .reference⟩
theorem rule_24c5a6cae68f_30 (e : Evidence) :
    documented check_24c5a6cae68f_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_24c5a6cae68f_30.matter = .yes ∧
      e.identified check_24c5a6cae68f_30.basis = .yes ∧ e.fits check_24c5a6cae68f_30.matter check_24c5a6cae68f_30.basis = .yes ∧
      condition check_24c5a6cae68f_30.mode e = true ∧ e.performed check_24c5a6cae68f_30.basis check_24c5a6cae68f_30.action = .yes :=
  documented_iff check_24c5a6cae68f_30 e
example : tests check_24c5a6cae68f_30 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
