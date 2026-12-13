import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《济南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c5b56713
原文节选
第二十七条（节选）　城乡规划的修改必须按照《中华人民共和国城乡规划法》、《山东省城乡规划条例》等法律、法规规定的条件、程序办理。
转引依据与办理记录
-/
def check_e171b07aa5df_27 : Rule :=
  ⟨"城乡规划的修改必须", "《中华人民共和国城乡规划法》、《山东省城乡规划条例》等法律、法规规定的条件、程序", "办理", .direct⟩
theorem rule_e171b07aa5df_27 (e : Evidence) :
    documented check_e171b07aa5df_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_e171b07aa5df_27.matter = .yes ∧
      e.identified check_e171b07aa5df_27.basis = .yes ∧ e.fits check_e171b07aa5df_27.matter check_e171b07aa5df_27.basis = .yes ∧
      condition check_e171b07aa5df_27.mode e = true ∧ e.performed check_e171b07aa5df_27.basis check_e171b07aa5df_27.action = .yes :=
  documented_iff check_e171b07aa5df_27 e
example : tests check_e171b07aa5df_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
