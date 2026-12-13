import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《十堰市住宅小区物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6cf4e33a10d3
原文节选
第十五条（节选）　业主依照有关法律法规、管理规约和物业服务合同约定享有业主权利，履行业主义务。
转引依据与办理记录
-/
def check_2c1429b4073b_15 : Rule :=
  ⟨"业主", "有关法律法规、管理规约和物业服务合同约定", "享有业主权利，履行业主义务", .direct⟩
theorem rule_2c1429b4073b_15 (e : Evidence) :
    documented check_2c1429b4073b_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_2c1429b4073b_15.matter = .yes ∧
      e.identified check_2c1429b4073b_15.basis = .yes ∧ e.fits check_2c1429b4073b_15.matter check_2c1429b4073b_15.basis = .yes ∧
      condition check_2c1429b4073b_15.mode e = true ∧ e.performed check_2c1429b4073b_15.basis check_2c1429b4073b_15.action = .yes :=
  documented_iff check_2c1429b4073b_15 e
example : tests check_2c1429b4073b_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
