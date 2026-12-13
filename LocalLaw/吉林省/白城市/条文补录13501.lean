import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《白城市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a8145511b78
原文节选
第十八条（节选）　农贸市场没有开办者的，由物业服务人按照法律法规相关规定和合同约定提供管理服务。
转引依据与办理记录
-/
def check_52ca4ea54e95_18 : Rule :=
  ⟨"农贸市场没有开办者的，由物业服务人", "法律法规相关规定和合同约定", "提供管理服务", .direct⟩
theorem rule_52ca4ea54e95_18 (e : Evidence) :
    documented check_52ca4ea54e95_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_52ca4ea54e95_18.matter = .yes ∧
      e.identified check_52ca4ea54e95_18.basis = .yes ∧ e.fits check_52ca4ea54e95_18.matter check_52ca4ea54e95_18.basis = .yes ∧
      condition check_52ca4ea54e95_18.mode e = true ∧ e.performed check_52ca4ea54e95_18.basis check_52ca4ea54e95_18.action = .yes :=
  documented_iff check_52ca4ea54e95_18 e
example : tests check_52ca4ea54e95_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
