import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文节选
第七条（节选）　本市行政区域按照不低于地震基本烈度6度的抗震设防要求进行设防。
转引依据与办理记录
-/
def check_d8e6ea65a6e3_7 : Rule :=
  ⟨"本市行政区域", "不低于地震基本烈度6度的抗震设防要求", "进行设防", .direct⟩
theorem rule_d8e6ea65a6e3_7 (e : Evidence) :
    documented check_d8e6ea65a6e3_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_d8e6ea65a6e3_7.matter = .yes ∧
      e.identified check_d8e6ea65a6e3_7.basis = .yes ∧ e.fits check_d8e6ea65a6e3_7.matter check_d8e6ea65a6e3_7.basis = .yes ∧
      condition check_d8e6ea65a6e3_7.mode e = true ∧ e.performed check_d8e6ea65a6e3_7.basis check_d8e6ea65a6e3_7.action = .yes :=
  documented_iff check_d8e6ea65a6e3_7 e
example : tests check_d8e6ea65a6e3_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
