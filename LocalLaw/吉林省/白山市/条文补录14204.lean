import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文节选
第三十一条（节选）　（五）水源保护区内城市供水设施保护与管理，按照相关法律法规执行。
转引依据与办理记录
-/
def check_7c72b167ed04_31 : Rule :=
  ⟨"（五）水源保护区内城市供水设施保护与管理，", "相关法律法规", "执行", .direct⟩
theorem rule_7c72b167ed04_31 (e : Evidence) :
    documented check_7c72b167ed04_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_7c72b167ed04_31.matter = .yes ∧
      e.identified check_7c72b167ed04_31.basis = .yes ∧ e.fits check_7c72b167ed04_31.matter check_7c72b167ed04_31.basis = .yes ∧
      condition check_7c72b167ed04_31.mode e = true ∧ e.performed check_7c72b167ed04_31.basis check_7c72b167ed04_31.action = .yes :=
  documented_iff check_7c72b167ed04_31 e
example : tests check_7c72b167ed04_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
