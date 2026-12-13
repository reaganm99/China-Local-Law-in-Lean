import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第四十条（节选）　具体的奖励、救助和抚恤，依照国家和自治区的有关规定执行。
转引依据与办理记录
-/
def check_64d571494e35_40 : Rule :=
  ⟨"具体的奖励、救助和抚恤，", "国家和自治区的有关规定", "执行", .direct⟩
theorem rule_64d571494e35_40 (e : Evidence) :
    documented check_64d571494e35_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_64d571494e35_40.matter = .yes ∧
      e.identified check_64d571494e35_40.basis = .yes ∧ e.fits check_64d571494e35_40.matter check_64d571494e35_40.basis = .yes ∧
      condition check_64d571494e35_40.mode e = true ∧ e.performed check_64d571494e35_40.basis check_64d571494e35_40.action = .yes :=
  documented_iff check_64d571494e35_40 e
example : tests check_64d571494e35_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
