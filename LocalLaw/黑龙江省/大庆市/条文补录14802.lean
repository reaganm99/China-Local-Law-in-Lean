import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《大庆市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
原文节选
第十二条（节选）　建设机动车停车场应当充分考虑电动汽车等新能源汽车的推广运用，按照有关规定建设或者预留充电等相关配套设施。
转引依据与办理记录
-/
def check_ca3aba27e2bb_12 : Rule :=
  ⟨"建设机动车停车场应当充分考虑电动汽车等新能源汽车的推广运用，", "有关规定", "建设或者预留充电等相关配套设施", .direct⟩
theorem rule_ca3aba27e2bb_12 (e : Evidence) :
    documented check_ca3aba27e2bb_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_ca3aba27e2bb_12.matter = .yes ∧
      e.identified check_ca3aba27e2bb_12.basis = .yes ∧ e.fits check_ca3aba27e2bb_12.matter check_ca3aba27e2bb_12.basis = .yes ∧
      condition check_ca3aba27e2bb_12.mode e = true ∧ e.performed check_ca3aba27e2bb_12.basis check_ca3aba27e2bb_12.action = .yes :=
  documented_iff check_ca3aba27e2bb_12 e
example : tests check_ca3aba27e2bb_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
