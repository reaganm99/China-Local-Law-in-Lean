import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文节选
第三十七条（节选）　境外投资者在本市行政区域内开设医疗机构，按照国家有关规定执行。
明确转引的办理依据及事项
-/
def check_ae5cdf40cfd9_37 : Rule :=
  ⟨"境外投资者在本市行政区域内开设医疗机构，", "国家有关规定", "执行", .direct⟩
theorem rule_ae5cdf40cfd9_37 (e : Evidence) :
    documented check_ae5cdf40cfd9_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_ae5cdf40cfd9_37.matter = .yes ∧
      e.identified check_ae5cdf40cfd9_37.basis = .yes ∧ e.fits check_ae5cdf40cfd9_37.matter check_ae5cdf40cfd9_37.basis = .yes ∧
      condition check_ae5cdf40cfd9_37.mode e = true ∧ e.performed check_ae5cdf40cfd9_37.basis check_ae5cdf40cfd9_37.action = .yes :=
  documented_iff check_ae5cdf40cfd9_37 e
example : tests check_ae5cdf40cfd9_37 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
