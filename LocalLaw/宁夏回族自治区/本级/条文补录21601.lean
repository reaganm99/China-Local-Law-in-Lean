import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《宁夏回族自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffaed08828ad
原文节选
第七条（节选）　县级以上人民政府及其有关部门对在中医药事业发展中做出突出贡献的组织和个人，按照规定给予表彰和奖励。
明确转引的办理依据及事项
-/
def check_76a53ed93c63_7 : Rule :=
  ⟨"县级以上人民政府及其有关部门对在中医药事业发展中做出突出贡献的组织和个人，", "照规定", "给予表彰和奖励", .direct⟩
theorem rule_76a53ed93c63_7 (e : Evidence) :
    documented check_76a53ed93c63_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_76a53ed93c63_7.matter = .yes ∧
      e.identified check_76a53ed93c63_7.basis = .yes ∧ e.fits check_76a53ed93c63_7.matter check_76a53ed93c63_7.basis = .yes ∧
      condition check_76a53ed93c63_7.mode e = true ∧ e.performed check_76a53ed93c63_7.basis check_76a53ed93c63_7.action = .yes :=
  documented_iff check_76a53ed93c63_7 e
example : tests check_76a53ed93c63_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c904ff0f7cdf
原文节选
第二十条（节选）　社会力量所办学校教师的工资、养老保险、医疗保险、生育保险等待遇，由办学者按照国家有关规定予以保障。
明确转引的办理依据及事项
-/
def check_0b1039559448_20 : Rule :=
  ⟨"社会力量所办学校教师的工资、养老保险、医疗保险、生育保险等待遇，由办学者", "国家有关规定", "予以保障", .direct⟩
theorem rule_0b1039559448_20 (e : Evidence) :
    documented check_0b1039559448_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_0b1039559448_20.matter = .yes ∧
      e.identified check_0b1039559448_20.basis = .yes ∧ e.fits check_0b1039559448_20.matter check_0b1039559448_20.basis = .yes ∧
      condition check_0b1039559448_20.mode e = true ∧ e.performed check_0b1039559448_20.basis check_0b1039559448_20.action = .yes :=
  documented_iff check_0b1039559448_20 e
example : tests check_0b1039559448_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《宁夏回族自治区突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a157c4c7f82
原文节选
第三条（节选）　突发事件具体分级标准按照国家有关规定执行。
明确转引的办理依据及事项
-/
def check_92ca26063da8_3 : Rule :=
  ⟨"突发事件具体分级标准", "国家有关规定", "执行", .direct⟩
theorem rule_92ca26063da8_3 (e : Evidence) :
    documented check_92ca26063da8_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_92ca26063da8_3.matter = .yes ∧
      e.identified check_92ca26063da8_3.basis = .yes ∧ e.fits check_92ca26063da8_3.matter check_92ca26063da8_3.basis = .yes ∧
      condition check_92ca26063da8_3.mode e = true ∧ e.performed check_92ca26063da8_3.basis check_92ca26063da8_3.action = .yes :=
  documented_iff check_92ca26063da8_3 e
example : tests check_92ca26063da8_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
