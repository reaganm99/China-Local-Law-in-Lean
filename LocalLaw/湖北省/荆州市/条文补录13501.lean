import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《荆州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d
原文节选
第二十条（节选）　历史文化街区应当逐步恢复原历史环境风貌、街巷格局、建筑特色，其保护范围内建筑物或者构筑物的建设活动，应当按照古城保护规划的要求进行。
转引依据与办理记录
-/
def check_be6abbd573cf_20 : Rule :=
  ⟨"历史文化街区应当逐步恢复原历史环境风貌、街巷格局、建筑特色，其保护范围内建筑物或者构筑物的建设活动，应当", "古城保护规划的要求", "进行", .direct⟩
theorem rule_be6abbd573cf_20 (e : Evidence) :
    documented check_be6abbd573cf_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_be6abbd573cf_20.matter = .yes ∧
      e.identified check_be6abbd573cf_20.basis = .yes ∧ e.fits check_be6abbd573cf_20.matter check_be6abbd573cf_20.basis = .yes ∧
      condition check_be6abbd573cf_20.mode e = true ∧ e.performed check_be6abbd573cf_20.basis check_be6abbd573cf_20.action = .yes :=
  documented_iff check_be6abbd573cf_20 e
example : tests check_be6abbd573cf_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
