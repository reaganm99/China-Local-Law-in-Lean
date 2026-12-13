import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《河源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105ef73535bd
原文节选
第六条（节选）　（二）遵守公共场所设置的文明引导标识，等候服务依次排队，乘坐升降电梯先出后进，乘坐扶手电梯按照安全规则依次有序，上下楼梯靠右通行。
转引依据与办理记录
-/
def check_d4e6b0b673cf_6 : Rule :=
  ⟨"（二）遵守公共场所设置的文明引导标识，等候服务依次排队，乘坐升降电梯先出后进，乘坐扶手电梯", "安全规则", "依次有序，上下楼梯靠右通行", .direct⟩
theorem rule_d4e6b0b673cf_6 (e : Evidence) :
    documented check_d4e6b0b673cf_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_d4e6b0b673cf_6.matter = .yes ∧
      e.identified check_d4e6b0b673cf_6.basis = .yes ∧ e.fits check_d4e6b0b673cf_6.matter check_d4e6b0b673cf_6.basis = .yes ∧
      condition check_d4e6b0b673cf_6.mode e = true ∧ e.performed check_d4e6b0b673cf_6.basis check_d4e6b0b673cf_6.action = .yes :=
  documented_iff check_d4e6b0b673cf_6 e
example : tests check_d4e6b0b673cf_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
