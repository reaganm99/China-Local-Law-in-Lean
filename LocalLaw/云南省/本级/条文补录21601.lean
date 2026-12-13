import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第十五条（节选）　公安派出所应当根据县级兵役机关的要求，提供本辖区当年12月31日前年满18岁男性公民的名单以及其他有关情况。
明确转引的办理依据及事项
-/
def check_4cf538d97d2c_15 : Rule :=
  ⟨"公安派出所应当", "县级兵役机关的要求", "提供本辖区当年12月31日前年满18岁男性公民的名单以及其他有关情况", .direct⟩
theorem rule_4cf538d97d2c_15 (e : Evidence) :
    documented check_4cf538d97d2c_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_4cf538d97d2c_15.matter = .yes ∧
      e.identified check_4cf538d97d2c_15.basis = .yes ∧ e.fits check_4cf538d97d2c_15.matter check_4cf538d97d2c_15.basis = .yes ∧
      condition check_4cf538d97d2c_15.mode e = true ∧ e.performed check_4cf538d97d2c_15.basis check_4cf538d97d2c_15.action = .yes :=
  documented_iff check_4cf538d97d2c_15 e
example : tests check_4cf538d97d2c_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第二十七条（节选）　母婴保健医学技术鉴定的具体办法依照国务院卫生健康行政主管部门有关规定执行。
明确转引的办理依据及事项
-/
def check_edad8907ec2f_27 : Rule :=
  ⟨"母婴保健医学技术鉴定的具体办法", "国务院卫生健康行政主管部门有关规定", "执行", .direct⟩
theorem rule_edad8907ec2f_27 (e : Evidence) :
    documented check_edad8907ec2f_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_edad8907ec2f_27.matter = .yes ∧
      e.identified check_edad8907ec2f_27.basis = .yes ∧ e.fits check_edad8907ec2f_27.matter check_edad8907ec2f_27.basis = .yes ∧
      condition check_edad8907ec2f_27.mode e = true ∧ e.performed check_edad8907ec2f_27.basis check_edad8907ec2f_27.action = .yes :=
  documented_iff check_edad8907ec2f_27 e
example : tests check_edad8907ec2f_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
