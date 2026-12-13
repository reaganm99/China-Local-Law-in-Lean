import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第三十条（节选）　学生人身伤害事故损害赔偿费用的范围和标准，依照国家和省有关规定执行。
明确转引的办理依据及事项
-/
def check_44043b58d5e1_30 : Rule :=
  ⟨"学生人身伤害事故损害赔偿费用的范围和标准，", "国家和省有关规定", "执行", .direct⟩
theorem rule_44043b58d5e1_30 (e : Evidence) :
    documented check_44043b58d5e1_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_44043b58d5e1_30.matter = .yes ∧
      e.identified check_44043b58d5e1_30.basis = .yes ∧ e.fits check_44043b58d5e1_30.matter check_44043b58d5e1_30.basis = .yes ∧
      condition check_44043b58d5e1_30.mode e = true ∧ e.performed check_44043b58d5e1_30.basis check_44043b58d5e1_30.action = .yes :=
  documented_iff check_44043b58d5e1_30 e
example : tests check_44043b58d5e1_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第四十六条（节选）　本市行政区域内发生的轻微交通事故，按照市公安机关交通管理部门的规定实行快速处置。
明确转引的办理依据及事项
-/
def check_c8b59d605363_46 : Rule :=
  ⟨"本市行政区域内发生的轻微交通事故，", "市公安机关交通管理部门的规定", "实行快速处置", .direct⟩
theorem rule_c8b59d605363_46 (e : Evidence) :
    documented check_c8b59d605363_46 e = true ↔ e.sameVersion = true ∧ e.inScope check_c8b59d605363_46.matter = .yes ∧
      e.identified check_c8b59d605363_46.basis = .yes ∧ e.fits check_c8b59d605363_46.matter check_c8b59d605363_46.basis = .yes ∧
      condition check_c8b59d605363_46.mode e = true ∧ e.performed check_c8b59d605363_46.basis check_c8b59d605363_46.action = .yes :=
  documented_iff check_c8b59d605363_46 e
example : tests check_c8b59d605363_46 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
