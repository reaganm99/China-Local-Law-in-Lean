import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第十一条（节选）　市投资主管部门审批政府投资项目以及开展项目后评价工作时，应当按照国家规定进行评估，评估费用纳入年度政府投资计划。
转引依据与办理记录
-/
def check_e6eb2030c465_11 : Rule :=
  ⟨"市投资主管部门审批政府投资项目以及开展项目后评价工作时，应当", "国家规定", "进行评估，评估费用纳入年度政府投资计划", .direct⟩
theorem rule_e6eb2030c465_11 (e : Evidence) :
    documented check_e6eb2030c465_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_e6eb2030c465_11.matter = .yes ∧
      e.identified check_e6eb2030c465_11.basis = .yes ∧ e.fits check_e6eb2030c465_11.matter check_e6eb2030c465_11.basis = .yes ∧
      condition check_e6eb2030c465_11.mode e = true ∧ e.performed check_e6eb2030c465_11.basis check_e6eb2030c465_11.action = .yes :=
  documented_iff check_e6eb2030c465_11 e
example : tests check_e6eb2030c465_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第四十条（节选）　县（市）、区政府投资项目的管理，可以参照本条例执行。
参照依据与可比性记录
-/
def check_e6eb2030c465_40 : Rule :=
  ⟨"县（市）、区政府投资项目的管理，可以", "本条例", "执行", .reference⟩
theorem rule_e6eb2030c465_40 (e : Evidence) :
    documented check_e6eb2030c465_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_e6eb2030c465_40.matter = .yes ∧
      e.identified check_e6eb2030c465_40.basis = .yes ∧ e.fits check_e6eb2030c465_40.matter check_e6eb2030c465_40.basis = .yes ∧
      condition check_e6eb2030c465_40.mode e = true ∧ e.performed check_e6eb2030c465_40.basis check_e6eb2030c465_40.action = .yes :=
  documented_iff check_e6eb2030c465_40 e
example : tests check_e6eb2030c465_40 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
