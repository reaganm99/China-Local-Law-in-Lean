import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第四条（节选）　农村生活垃圾分类类别可以按照有关规定另行制定。
转引依据与办理记录
-/
def check_8e05d4791ce3_4 : Rule :=
  ⟨"农村生活垃圾分类类别可以", "有关规定", "另行制定", .direct⟩
theorem rule_8e05d4791ce3_4 (e : Evidence) :
    documented check_8e05d4791ce3_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_8e05d4791ce3_4.matter = .yes ∧
      e.identified check_8e05d4791ce3_4.basis = .yes ∧ e.fits check_8e05d4791ce3_4.matter check_8e05d4791ce3_4.basis = .yes ∧
      condition check_8e05d4791ce3_4.mode e = true ∧ e.performed check_8e05d4791ce3_4.basis check_8e05d4791ce3_4.action = .yes :=
  documented_iff check_8e05d4791ce3_4 e
example : tests check_8e05d4791ce3_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
