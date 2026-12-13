import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第四十八条（节选）　在城市、县城、镇规划区内确需进行临时建设的，建设单位和个人应当取得城市、县人民政府城乡规划主管部门同意,城乡规划主管部门应当在不影响规划实施的基础上，依据有关规范标准，提出临时用地规划条件，核发临时建设用地规划许可证。
转引依据与办理记录
-/
def check_63e4f5ba690c_48 : Rule :=
  ⟨"在城市、县城、镇规划区内确需进行临时建设的，建设单位和个人应当取得城市、县人民政府城乡规划主管部门同意,城乡规划主管部门应当在不影响规划实施的基础上，", "有关规范标准", "提出临时用地规划条件，核发临时建设用地规划许可证", .direct⟩
theorem rule_63e4f5ba690c_48 (e : Evidence) :
    documented check_63e4f5ba690c_48 e = true ↔ e.sameVersion = true ∧ e.inScope check_63e4f5ba690c_48.matter = .yes ∧
      e.identified check_63e4f5ba690c_48.basis = .yes ∧ e.fits check_63e4f5ba690c_48.matter check_63e4f5ba690c_48.basis = .yes ∧
      condition check_63e4f5ba690c_48.mode e = true ∧ e.performed check_63e4f5ba690c_48.basis check_63e4f5ba690c_48.action = .yes :=
  documented_iff check_63e4f5ba690c_48 e
example : tests check_63e4f5ba690c_48 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
