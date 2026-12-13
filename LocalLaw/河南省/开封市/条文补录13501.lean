import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第二十五条（节选）　历史建筑的所有权人应当按照保护规划和历史建筑保护导则的要求，负责历史建筑的维护和修缮。
转引依据与办理记录
-/
def check_fdace2a45291_25 : Rule :=
  ⟨"历史建筑的所有权人应当", "保护规划和历史建筑保护导则的要求", "负责历史建筑的维护和修缮", .direct⟩
theorem rule_fdace2a45291_25 (e : Evidence) :
    documented check_fdace2a45291_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_fdace2a45291_25.matter = .yes ∧
      e.identified check_fdace2a45291_25.basis = .yes ∧ e.fits check_fdace2a45291_25.matter check_fdace2a45291_25.basis = .yes ∧
      condition check_fdace2a45291_25.mode e = true ∧ e.performed check_fdace2a45291_25.basis check_fdace2a45291_25.action = .yes :=
  documented_iff check_fdace2a45291_25 e
example : tests check_fdace2a45291_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
