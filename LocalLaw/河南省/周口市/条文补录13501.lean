import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《周口市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
原文节选
第十二条（节选）　其他在用电梯可以按照有关规定和标准，加装或者设置前款规定的设施、装置、系统。
转引依据与办理记录
-/
def check_088736a29cc9_12 : Rule :=
  ⟨"其他在用电梯可以", "有关规定和标准", "加装或者设置前款规定的设施、装置、系统", .direct⟩
theorem rule_088736a29cc9_12 (e : Evidence) :
    documented check_088736a29cc9_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_088736a29cc9_12.matter = .yes ∧
      e.identified check_088736a29cc9_12.basis = .yes ∧ e.fits check_088736a29cc9_12.matter check_088736a29cc9_12.basis = .yes ∧
      condition check_088736a29cc9_12.mode e = true ∧ e.performed check_088736a29cc9_12.basis check_088736a29cc9_12.action = .yes :=
  documented_iff check_088736a29cc9_12 e
example : tests check_088736a29cc9_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
