import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第四十一条（节选）　物业服务合同终止的，物业服务人应当在合同终止之日起十日内退出物业管理区域，合同约定有退出期限的，按照约定期限执行。
转引依据与办理记录
-/
def check_c1de956f4ed7_41 : Rule :=
  ⟨"物业服务合同终止的，物业服务人应当在合同终止之日起十日内退出物业管理区域，合同约定有退出期限的，", "约定期限", "执行", .direct⟩
theorem rule_c1de956f4ed7_41 (e : Evidence) :
    documented check_c1de956f4ed7_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_c1de956f4ed7_41.matter = .yes ∧
      e.identified check_c1de956f4ed7_41.basis = .yes ∧ e.fits check_c1de956f4ed7_41.matter check_c1de956f4ed7_41.basis = .yes ∧
      condition check_c1de956f4ed7_41.mode e = true ∧ e.performed check_c1de956f4ed7_41.basis check_c1de956f4ed7_41.action = .yes :=
  documented_iff check_c1de956f4ed7_41 e
example : tests check_c1de956f4ed7_41 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
