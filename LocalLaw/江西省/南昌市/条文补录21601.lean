import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第三十三条（节选）　实施县级以上人民政府或者省级以上行政管理部门组织的集中统一的行政检查，按照统一部署进行。
明确转引的办理依据及事项
-/
def check_f9422a839238_33 : Rule :=
  ⟨"实施县级以上人民政府或者省级以上行政管理部门组织的集中统一的行政检查，", "统一部署", "进行", .direct⟩
theorem rule_f9422a839238_33 (e : Evidence) :
    documented check_f9422a839238_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_f9422a839238_33.matter = .yes ∧
      e.identified check_f9422a839238_33.basis = .yes ∧ e.fits check_f9422a839238_33.matter check_f9422a839238_33.basis = .yes ∧
      condition check_f9422a839238_33.mode e = true ∧ e.performed check_f9422a839238_33.basis check_f9422a839238_33.action = .yes :=
  documented_iff check_f9422a839238_33 e
example : tests check_f9422a839238_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第三十三条（节选）　鉴定程序和标准按照国家有关规定执行。
明确转引的办理依据及事项
-/
def check_a6ecceefda9d_33 : Rule :=
  ⟨"鉴定程序和标准", "国家有关规定", "执行", .direct⟩
theorem rule_a6ecceefda9d_33 (e : Evidence) :
    documented check_a6ecceefda9d_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_a6ecceefda9d_33.matter = .yes ∧
      e.identified check_a6ecceefda9d_33.basis = .yes ∧ e.fits check_a6ecceefda9d_33.matter check_a6ecceefda9d_33.basis = .yes ∧
      condition check_a6ecceefda9d_33.mode e = true ∧ e.performed check_a6ecceefda9d_33.basis check_a6ecceefda9d_33.action = .yes :=
  documented_iff check_a6ecceefda9d_33 e
example : tests check_a6ecceefda9d_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
