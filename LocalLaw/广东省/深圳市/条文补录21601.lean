import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第二十四条（节选）　员工因工负伤医疗期间的工资或者工伤津贴按照工伤保险的有关规定执行。
明确转引的办理依据及事项
-/
def check_6ddc9235b69d_24 : Rule :=
  ⟨"员工因工负伤医疗期间的工资或者工伤津贴", "工伤保险的有关规定", "执行", .direct⟩
theorem rule_6ddc9235b69d_24 (e : Evidence) :
    documented check_6ddc9235b69d_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_6ddc9235b69d_24.matter = .yes ∧
      e.identified check_6ddc9235b69d_24.basis = .yes ∧ e.fits check_6ddc9235b69d_24.matter check_6ddc9235b69d_24.basis = .yes ∧
      condition check_6ddc9235b69d_24.mode e = true ∧ e.performed check_6ddc9235b69d_24.basis check_6ddc9235b69d_24.action = .yes :=
  documented_iff check_6ddc9235b69d_24 e
example : tests check_6ddc9235b69d_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第五十六条（节选）　学生人身意外伤害险由监护人自愿购买，财政、教育发展基金按照规定给予适当补贴。
明确转引的办理依据及事项
-/
def check_63f3a9233628_56 : Rule :=
  ⟨"学生人身意外伤害险由监护人自愿购买，财政、教育发展基金", "照规定", "给予适当补贴", .direct⟩
theorem rule_63f3a9233628_56 (e : Evidence) :
    documented check_63f3a9233628_56 e = true ↔ e.sameVersion = true ∧ e.inScope check_63f3a9233628_56.matter = .yes ∧
      e.identified check_63f3a9233628_56.basis = .yes ∧ e.fits check_63f3a9233628_56.matter check_63f3a9233628_56.basis = .yes ∧
      condition check_63f3a9233628_56.mode e = true ∧ e.performed check_63f3a9233628_56.basis check_63f3a9233628_56.action = .yes :=
  documented_iff check_63f3a9233628_56 e
example : tests check_63f3a9233628_56 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
