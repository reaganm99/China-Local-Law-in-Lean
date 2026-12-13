import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《东营市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf515b290380
原文节选
第三十二条（节选）　休闲渔业船舶、从事非经营性休闲活动船舶的登记、监督管理等按照有关法律、法规执行。
转引依据与办理记录
-/
def check_2e3bed6c48d0_32 : Rule :=
  ⟨"休闲渔业船舶、从事非经营性休闲活动船舶的登记、监督管理等", "有关法律、法规", "执行", .direct⟩
theorem rule_2e3bed6c48d0_32 (e : Evidence) :
    documented check_2e3bed6c48d0_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_2e3bed6c48d0_32.matter = .yes ∧
      e.identified check_2e3bed6c48d0_32.basis = .yes ∧ e.fits check_2e3bed6c48d0_32.matter check_2e3bed6c48d0_32.basis = .yes ∧
      condition check_2e3bed6c48d0_32.mode e = true ∧ e.performed check_2e3bed6c48d0_32.basis check_2e3bed6c48d0_32.action = .yes :=
  documented_iff check_2e3bed6c48d0_32 e
example : tests check_2e3bed6c48d0_32 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
