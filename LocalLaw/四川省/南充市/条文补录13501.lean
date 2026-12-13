import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第三十七条（节选）　古树名木的保护和管理依照有关法律法规执行。
转引依据与办理记录
-/
def check_76e0923632b9_37 : Rule :=
  ⟨"古树名木的保护和管理", "有关法律法规", "执行", .direct⟩
theorem rule_76e0923632b9_37 (e : Evidence) :
    documented check_76e0923632b9_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_76e0923632b9_37.matter = .yes ∧
      e.identified check_76e0923632b9_37.basis = .yes ∧ e.fits check_76e0923632b9_37.matter check_76e0923632b9_37.basis = .yes ∧
      condition check_76e0923632b9_37.mode e = true ∧ e.performed check_76e0923632b9_37.basis check_76e0923632b9_37.action = .yes :=
  documented_iff check_76e0923632b9_37 e
example : tests check_76e0923632b9_37 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
