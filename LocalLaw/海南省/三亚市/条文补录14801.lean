import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《三亚市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf8f80c55187
原文节选
第二十一条（节选）　本市按照国家、省有关规定实行河道采砂规划和许可制度。
转引依据与办理记录
-/
def check_6dc159cc91c3_21 : Rule :=
  ⟨"本市", "国家、省有关规定", "实行河道采砂规划和许可制度", .direct⟩
theorem rule_6dc159cc91c3_21 (e : Evidence) :
    documented check_6dc159cc91c3_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_6dc159cc91c3_21.matter = .yes ∧
      e.identified check_6dc159cc91c3_21.basis = .yes ∧ e.fits check_6dc159cc91c3_21.matter check_6dc159cc91c3_21.basis = .yes ∧
      condition check_6dc159cc91c3_21.mode e = true ∧ e.performed check_6dc159cc91c3_21.basis check_6dc159cc91c3_21.action = .yes :=
  documented_iff check_6dc159cc91c3_21 e
example : tests check_6dc159cc91c3_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
