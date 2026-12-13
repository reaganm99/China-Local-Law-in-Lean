import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第十六条（节选）　备用的、规划的饮用水水源保护按照现用的饮用水水源保护区（范围）的管理要求加以保护。
转引依据与办理记录
-/
def check_b01c60b5529a_16 : Rule :=
  ⟨"备用的、规划的饮用水水源保护", "现用的饮用水水源保护区（范围）的管理要求", "加以保护", .direct⟩
theorem rule_b01c60b5529a_16 (e : Evidence) :
    documented check_b01c60b5529a_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_b01c60b5529a_16.matter = .yes ∧
      e.identified check_b01c60b5529a_16.basis = .yes ∧ e.fits check_b01c60b5529a_16.matter check_b01c60b5529a_16.basis = .yes ∧
      condition check_b01c60b5529a_16.mode e = true ∧ e.performed check_b01c60b5529a_16.basis check_b01c60b5529a_16.action = .yes :=
  documented_iff check_b01c60b5529a_16 e
example : tests check_b01c60b5529a_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
