import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《芜湖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14
原文节选
第二十三条（节选）　对道德模范、“身边好人”、优秀志愿者等先进人物以及在文明行为促进工作中表现突出的单位和个人，按照国家有关规定给予表彰、奖励。
转引依据与办理记录
-/
def check_aa450d498e0e_23 : Rule :=
  ⟨"对道德模范、“身边好人”、优秀志愿者等先进人物以及在文明行为促进工作中表现突出的单位和个人，", "国家有关规定", "给予表彰、奖励", .direct⟩
theorem rule_aa450d498e0e_23 (e : Evidence) :
    documented check_aa450d498e0e_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_aa450d498e0e_23.matter = .yes ∧
      e.identified check_aa450d498e0e_23.basis = .yes ∧ e.fits check_aa450d498e0e_23.matter check_aa450d498e0e_23.basis = .yes ∧
      condition check_aa450d498e0e_23.mode e = true ∧ e.performed check_aa450d498e0e_23.basis check_aa450d498e0e_23.action = .yes :=
  documented_iff check_aa450d498e0e_23 e
example : tests check_aa450d498e0e_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
