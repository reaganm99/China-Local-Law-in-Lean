import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第五十四条（节选）　建设工程安全生产监督人员的尽职免责，按照国家有关规定执行。
明确转引的办理依据及事项
-/
def check_0fc350cb0dbe_54 : Rule :=
  ⟨"建设工程安全生产监督人员的尽职免责，", "国家有关规定", "执行", .direct⟩
theorem rule_0fc350cb0dbe_54 (e : Evidence) :
    documented check_0fc350cb0dbe_54 e = true ↔ e.sameVersion = true ∧ e.inScope check_0fc350cb0dbe_54.matter = .yes ∧
      e.identified check_0fc350cb0dbe_54.basis = .yes ∧ e.fits check_0fc350cb0dbe_54.matter check_0fc350cb0dbe_54.basis = .yes ∧
      condition check_0fc350cb0dbe_54.mode e = true ∧ e.performed check_0fc350cb0dbe_54.basis check_0fc350cb0dbe_54.action = .yes :=
  documented_iff check_0fc350cb0dbe_54 e
example : tests check_0fc350cb0dbe_54 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
