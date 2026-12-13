import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文节选
第三十四条（节选）　被认定为文物或者非物质文化遗产的工业遗产，分别按照《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》等法律法规执行。
转引依据与办理记录
-/
def check_0e2179c0ff4c_34 : Rule :=
  ⟨"被认定为文物或者非物质文化遗产的工业遗产，分别", "《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》等法律法规", "执行", .direct⟩
theorem rule_0e2179c0ff4c_34 (e : Evidence) :
    documented check_0e2179c0ff4c_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_0e2179c0ff4c_34.matter = .yes ∧
      e.identified check_0e2179c0ff4c_34.basis = .yes ∧ e.fits check_0e2179c0ff4c_34.matter check_0e2179c0ff4c_34.basis = .yes ∧
      condition check_0e2179c0ff4c_34.mode e = true ∧ e.performed check_0e2179c0ff4c_34.basis check_0e2179c0ff4c_34.action = .yes :=
  documented_iff check_0e2179c0ff4c_34 e
example : tests check_0e2179c0ff4c_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
