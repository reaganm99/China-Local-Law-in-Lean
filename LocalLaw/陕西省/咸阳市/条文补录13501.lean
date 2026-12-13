import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《咸阳市秸秆露天焚烧管理和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c
原文节选
第二十二条（节选）　城市中产生的树枝、落叶、枯草等，依照城市市容和环境卫生管理有关法律、法规执行。
转引依据与办理记录
-/
def check_c3614a2155ae_22 : Rule :=
  ⟨"城市中产生的树枝、落叶、枯草等，", "城市市容和环境卫生管理有关法律、法规", "执行", .direct⟩
theorem rule_c3614a2155ae_22 (e : Evidence) :
    documented check_c3614a2155ae_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_c3614a2155ae_22.matter = .yes ∧
      e.identified check_c3614a2155ae_22.basis = .yes ∧ e.fits check_c3614a2155ae_22.matter check_c3614a2155ae_22.basis = .yes ∧
      condition check_c3614a2155ae_22.mode e = true ∧ e.performed check_c3614a2155ae_22.basis check_c3614a2155ae_22.action = .yes :=
  documented_iff check_c3614a2155ae_22 e
example : tests check_c3614a2155ae_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
