import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文节选
第十二条（节选）　农业投入品包装废弃物和农用薄膜的回收、处理，依照有关法律法规执行。
转引依据与办理记录
-/
def check_2fa121d39c19_12 : Rule :=
  ⟨"农业投入品包装废弃物和农用薄膜的回收、处理，", "有关法律法规", "执行", .direct⟩
theorem rule_2fa121d39c19_12 (e : Evidence) :
    documented check_2fa121d39c19_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_2fa121d39c19_12.matter = .yes ∧
      e.identified check_2fa121d39c19_12.basis = .yes ∧ e.fits check_2fa121d39c19_12.matter check_2fa121d39c19_12.basis = .yes ∧
      condition check_2fa121d39c19_12.mode e = true ∧ e.performed check_2fa121d39c19_12.basis check_2fa121d39c19_12.action = .yes :=
  documented_iff check_2fa121d39c19_12 e
example : tests check_2fa121d39c19_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
