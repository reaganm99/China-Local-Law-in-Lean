import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第十四条（节选）　省级以上重要滨海湿地的认定标准，按照国家和省有关规定执行。
转引依据与办理记录
-/
def check_d34e704fd617_14 : Rule :=
  ⟨"省级以上重要滨海湿地的认定标准，", "国家和省有关规定", "执行", .direct⟩
theorem rule_d34e704fd617_14 (e : Evidence) :
    documented check_d34e704fd617_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_d34e704fd617_14.matter = .yes ∧
      e.identified check_d34e704fd617_14.basis = .yes ∧ e.fits check_d34e704fd617_14.matter check_d34e704fd617_14.basis = .yes ∧
      condition check_d34e704fd617_14.mode e = true ∧ e.performed check_d34e704fd617_14.basis check_d34e704fd617_14.action = .yes :=
  documented_iff check_d34e704fd617_14 e
example : tests check_d34e704fd617_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
