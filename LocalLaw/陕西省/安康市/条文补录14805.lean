import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第七十九条（节选）　房屋灭失的，结余维修资金应返还给缴存主体，缴存主体灭失的依照有关法律规定处理。
转引依据与办理记录
-/
def check_653562bb8a03_79 : Rule :=
  ⟨"房屋灭失的，结余维修资金应返还给缴存主体，缴存主体灭失的", "有关法律规定", "处理", .direct⟩
theorem rule_653562bb8a03_79 (e : Evidence) :
    documented check_653562bb8a03_79 e = true ↔ e.sameVersion = true ∧ e.inScope check_653562bb8a03_79.matter = .yes ∧
      e.identified check_653562bb8a03_79.basis = .yes ∧ e.fits check_653562bb8a03_79.matter check_653562bb8a03_79.basis = .yes ∧
      condition check_653562bb8a03_79.mode e = true ∧ e.performed check_653562bb8a03_79.basis check_653562bb8a03_79.action = .yes :=
  documented_iff check_653562bb8a03_79 e
example : tests check_653562bb8a03_79 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
