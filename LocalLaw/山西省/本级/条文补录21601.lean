import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
原文节选
第八条（节选）　县级医疗集团及所属医疗卫生机构的行政、人员、资金、绩效、业务、药械等实行统一管理，按照规定行使管理自主权。
明确转引的办理依据及事项
-/
def check_1f56b77b9fd0_8 : Rule :=
  ⟨"县级医疗集团及所属医疗卫生机构的行政、人员、资金、绩效、业务、药械等实行统一管理，", "照规定", "行使管理自主权", .direct⟩
theorem rule_1f56b77b9fd0_8 (e : Evidence) :
    documented check_1f56b77b9fd0_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_1f56b77b9fd0_8.matter = .yes ∧
      e.identified check_1f56b77b9fd0_8.basis = .yes ∧ e.fits check_1f56b77b9fd0_8.matter check_1f56b77b9fd0_8.basis = .yes ∧
      condition check_1f56b77b9fd0_8.mode e = true ∧ e.performed check_1f56b77b9fd0_8.basis check_1f56b77b9fd0_8.action = .yes :=
  documented_iff check_1f56b77b9fd0_8 e
example : tests check_1f56b77b9fd0_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第五十条（节选）　对预防未成年人犯罪工作有显著成绩的组织和个人，按照国家和省有关规定给予表彰和奖励。
明确转引的办理依据及事项
-/
def check_e2e5ce352c7f_50 : Rule :=
  ⟨"对预防未成年人犯罪工作有显著成绩的组织和个人，", "国家和省有关规定", "给予表彰和奖励", .direct⟩
theorem rule_e2e5ce352c7f_50 (e : Evidence) :
    documented check_e2e5ce352c7f_50 e = true ↔ e.sameVersion = true ∧ e.inScope check_e2e5ce352c7f_50.matter = .yes ∧
      e.identified check_e2e5ce352c7f_50.basis = .yes ∧ e.fits check_e2e5ce352c7f_50.matter check_e2e5ce352c7f_50.basis = .yes ∧
      condition check_e2e5ce352c7f_50.mode e = true ∧ e.performed check_e2e5ce352c7f_50.basis check_e2e5ce352c7f_50.action = .yes :=
  documented_iff check_e2e5ce352c7f_50 e
example : tests check_e2e5ce352c7f_50 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
