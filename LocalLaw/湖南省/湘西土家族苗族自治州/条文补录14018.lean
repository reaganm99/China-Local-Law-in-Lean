import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《湘西土家族苗族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586410fb51f08
原文节选
第二十五条（节选）　州、县（市）人民政府对参与志愿服务活动表现突出的，按照有关规定给予优待和表扬奖励。
转引依据与办理记录
-/
def check_41ac4967feaa_25 : Rule :=
  ⟨"州、县（市）人民政府对参与志愿服务活动表现突出的，", "有关规定", "给予优待和表扬奖励", .direct⟩
theorem rule_41ac4967feaa_25 (e : Evidence) :
    documented check_41ac4967feaa_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_41ac4967feaa_25.matter = .yes ∧
      e.identified check_41ac4967feaa_25.basis = .yes ∧ e.fits check_41ac4967feaa_25.matter check_41ac4967feaa_25.basis = .yes ∧
      condition check_41ac4967feaa_25.mode e = true ∧ e.performed check_41ac4967feaa_25.basis check_41ac4967feaa_25.action = .yes :=
  documented_iff check_41ac4967feaa_25 e
example : tests check_41ac4967feaa_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
