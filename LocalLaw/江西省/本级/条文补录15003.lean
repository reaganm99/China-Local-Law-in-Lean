import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第十七条（节选）　湿地自然保护区及其管理机构的设立和职责，按照《中华人民共和国自然保护区条例》的规定执行。
转引依据与办理记录
-/
def check_ec50cc93b5b7_17 : Rule :=
  ⟨"湿地自然保护区及其管理机构的设立和职责，", "《中华人民共和国自然保护区条例》的规定", "执行", .direct⟩
theorem rule_ec50cc93b5b7_17 (e : Evidence) :
    documented check_ec50cc93b5b7_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_ec50cc93b5b7_17.matter = .yes ∧
      e.identified check_ec50cc93b5b7_17.basis = .yes ∧ e.fits check_ec50cc93b5b7_17.matter check_ec50cc93b5b7_17.basis = .yes ∧
      condition check_ec50cc93b5b7_17.mode e = true ∧ e.performed check_ec50cc93b5b7_17.basis check_ec50cc93b5b7_17.action = .yes :=
  documented_iff check_ec50cc93b5b7_17 e
example : tests check_ec50cc93b5b7_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
