import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第二十八条（节选）　前款规定利用物业共用部位、共用设施设备进行经营的，应当经业主共同决定，按照管理规约的规定，依法签订合同并办理相关手续。
转引依据与办理记录
-/
def check_fc821af5943a_28 : Rule :=
  ⟨"前款规定利用物业共用部位、共用设施设备进行经营的，应当经业主共同决定，", "管理规约的规定", "依法签订合同并办理相关手续", .direct⟩
theorem rule_fc821af5943a_28 (e : Evidence) :
    documented check_fc821af5943a_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_fc821af5943a_28.matter = .yes ∧
      e.identified check_fc821af5943a_28.basis = .yes ∧ e.fits check_fc821af5943a_28.matter check_fc821af5943a_28.basis = .yes ∧
      condition check_fc821af5943a_28.mode e = true ∧ e.performed check_fc821af5943a_28.basis check_fc821af5943a_28.action = .yes :=
  documented_iff check_fc821af5943a_28 e
example : tests check_fc821af5943a_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
