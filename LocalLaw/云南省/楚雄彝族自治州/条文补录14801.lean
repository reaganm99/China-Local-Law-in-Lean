import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第九条（节选）　元谋县有关乡（镇）人民政府、村（居）委会依照有关法律、法规和本条例做好元谋土林保护管理相关工作。
转引依据与办理记录
-/
def check_bbf0491bf909_9 : Rule :=
  ⟨"元谋县有关乡（镇）人民政府、村（居）委会", "有关法律、法规和本条例", "做好元谋土林保护管理相关工作", .direct⟩
theorem rule_bbf0491bf909_9 (e : Evidence) :
    documented check_bbf0491bf909_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_bbf0491bf909_9.matter = .yes ∧
      e.identified check_bbf0491bf909_9.basis = .yes ∧ e.fits check_bbf0491bf909_9.matter check_bbf0491bf909_9.basis = .yes ∧
      condition check_bbf0491bf909_9.mode e = true ∧ e.performed check_bbf0491bf909_9.basis check_bbf0491bf909_9.action = .yes :=
  documented_iff check_bbf0491bf909_9 e
example : tests check_bbf0491bf909_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
