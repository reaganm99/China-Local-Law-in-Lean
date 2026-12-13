import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《信阳市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e78233e6d6e
原文节选
第三十二条（节选）　在传统村落保护范围内举办大型活动的审批事项，按照相关规定报批。
转引依据与办理记录
-/
def check_ef7065c37e97_32 : Rule :=
  ⟨"在传统村落保护范围内举办大型活动的审批事项，", "相关规定", "报批", .direct⟩
theorem rule_ef7065c37e97_32 (e : Evidence) :
    documented check_ef7065c37e97_32 e = true ↔ e.sameVersion = true ∧ e.inScope check_ef7065c37e97_32.matter = .yes ∧
      e.identified check_ef7065c37e97_32.basis = .yes ∧ e.fits check_ef7065c37e97_32.matter check_ef7065c37e97_32.basis = .yes ∧
      condition check_ef7065c37e97_32.mode e = true ∧ e.performed check_ef7065c37e97_32.basis check_ef7065c37e97_32.action = .yes :=
  documented_iff check_ef7065c37e97_32 e
example : tests check_ef7065c37e97_32 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
