import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第五十五条（节选）　实施前款第一项、第四项至第六项行为有收益的，所得收益用于物业管理区域内物业共有部分、共用设施设备的维修、养护，剩余部分按照业主大会的决定使用。
转引依据与办理记录
-/
def check_464a96bedbd1_55 : Rule :=
  ⟨"实施前款第一项、第四项至第六项行为有收益的，所得收益用于物业管理区域内物业共有部分、共用设施设备的维修、养护，剩余部分", "业主大会的决定", "使用", .direct⟩
theorem rule_464a96bedbd1_55 (e : Evidence) :
    documented check_464a96bedbd1_55 e = true ↔ e.sameVersion = true ∧ e.inScope check_464a96bedbd1_55.matter = .yes ∧
      e.identified check_464a96bedbd1_55.basis = .yes ∧ e.fits check_464a96bedbd1_55.matter check_464a96bedbd1_55.basis = .yes ∧
      condition check_464a96bedbd1_55.mode e = true ∧ e.performed check_464a96bedbd1_55.basis check_464a96bedbd1_55.action = .yes :=
  documented_iff check_464a96bedbd1_55 e
example : tests check_464a96bedbd1_55 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
