import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第十四条（节选）　饮用水水源保护区的划定方案，由市、县（区）人民政府按照规定程序报省人民政府批准，并由提出方案的人民政府向社会公告。
转引依据与办理记录
-/
def check_bf14dc861168_14 : Rule :=
  ⟨"饮用水水源保护区的划定方案，由市、县（区）人民政府", "规定程序", "报省人民政府批准，并由提出方案的人民政府向社会公告", .direct⟩
theorem rule_bf14dc861168_14 (e : Evidence) :
    documented check_bf14dc861168_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_bf14dc861168_14.matter = .yes ∧
      e.identified check_bf14dc861168_14.basis = .yes ∧ e.fits check_bf14dc861168_14.matter check_bf14dc861168_14.basis = .yes ∧
      condition check_bf14dc861168_14.mode e = true ∧ e.performed check_bf14dc861168_14.basis check_bf14dc861168_14.action = .yes :=
  documented_iff check_bf14dc861168_14 e
example : tests check_bf14dc861168_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
