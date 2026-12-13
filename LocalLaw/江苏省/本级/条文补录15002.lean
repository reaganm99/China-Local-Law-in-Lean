import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第十七条（节选）　本省按照国家规定实行禁渔区、禁渔期制度。
转引依据与办理记录
-/
def check_9467bd115ba2_17 : Rule :=
  ⟨"本省", "国家规定", "实行禁渔区、禁渔期制度", .direct⟩
theorem rule_9467bd115ba2_17 (e : Evidence) :
    documented check_9467bd115ba2_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_9467bd115ba2_17.matter = .yes ∧
      e.identified check_9467bd115ba2_17.basis = .yes ∧ e.fits check_9467bd115ba2_17.matter check_9467bd115ba2_17.basis = .yes ∧
      condition check_9467bd115ba2_17.mode e = true ∧ e.performed check_9467bd115ba2_17.basis check_9467bd115ba2_17.action = .yes :=
  documented_iff check_9467bd115ba2_17 e
example : tests check_9467bd115ba2_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
