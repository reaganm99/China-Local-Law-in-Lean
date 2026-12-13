import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第二十六条（节选）　传统村落所在地乡（镇）人民政府、街道办事处会同村民委员会，按照传统村落保护发展规划的要求，加强传统村落基础设施和公共服务设施建设，改善传统村落人居环境和生产生活条件。
转引依据与办理记录
-/
def check_eb7ff3bd2059_26 : Rule :=
  ⟨"传统村落所在地乡（镇）人民政府、街道办事处会同村民委员会，", "传统村落保护发展规划的要求", "加强传统村落基础设施和公共服务设施建设，改善传统村落人居环境和生产生活条件", .direct⟩
theorem rule_eb7ff3bd2059_26 (e : Evidence) :
    documented check_eb7ff3bd2059_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_eb7ff3bd2059_26.matter = .yes ∧
      e.identified check_eb7ff3bd2059_26.basis = .yes ∧ e.fits check_eb7ff3bd2059_26.matter check_eb7ff3bd2059_26.basis = .yes ∧
      condition check_eb7ff3bd2059_26.mode e = true ∧ e.performed check_eb7ff3bd2059_26.basis check_eb7ff3bd2059_26.action = .yes :=
  documented_iff check_eb7ff3bd2059_26 e
example : tests check_eb7ff3bd2059_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
