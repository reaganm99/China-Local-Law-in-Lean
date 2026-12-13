import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第三十一条（节选）　实施县级以上人民政府或者省级以上行政管理部门组织的集中统一的行政检查，按照统一部署进行。
明确转引的办理依据及事项
-/
def check_55bb1cc815a9_31 : Rule :=
  ⟨"实施县级以上人民政府或者省级以上行政管理部门组织的集中统一的行政检查，", "统一部署", "进行", .direct⟩
theorem rule_55bb1cc815a9_31 (e : Evidence) :
    documented check_55bb1cc815a9_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_55bb1cc815a9_31.matter = .yes ∧
      e.identified check_55bb1cc815a9_31.basis = .yes ∧ e.fits check_55bb1cc815a9_31.matter check_55bb1cc815a9_31.basis = .yes ∧
      condition check_55bb1cc815a9_31.mode e = true ∧ e.performed check_55bb1cc815a9_31.basis check_55bb1cc815a9_31.action = .yes :=
  documented_iff check_55bb1cc815a9_31 e
example : tests check_55bb1cc815a9_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
