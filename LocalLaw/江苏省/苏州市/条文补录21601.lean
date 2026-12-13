import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第二十七条（节选）　学生伤害事故的赔偿范围和标准按照国家有关规定执行。
明确转引的办理依据及事项
-/
def check_a34320c337fa_27 : Rule :=
  ⟨"学生伤害事故的赔偿范围和标准", "国家有关规定", "执行", .direct⟩
theorem rule_a34320c337fa_27 (e : Evidence) :
    documented check_a34320c337fa_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_a34320c337fa_27.matter = .yes ∧
      e.identified check_a34320c337fa_27.basis = .yes ∧ e.fits check_a34320c337fa_27.matter check_a34320c337fa_27.basis = .yes ∧
      condition check_a34320c337fa_27.mode e = true ∧ e.performed check_a34320c337fa_27.basis check_a34320c337fa_27.action = .yes :=
  documented_iff check_a34320c337fa_27 e
example : tests check_a34320c337fa_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
