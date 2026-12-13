import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第十条（节选）　自治州县级人民政府应当对在农牧区人居环境治理中做出显著成绩的组织和个人依照有关规定给予表彰和奖励。
转引依据与办理记录
-/
def check_03f029b654ac_10 : Rule :=
  ⟨"自治州县级人民政府应当对在农牧区人居环境治理中做出显著成绩的组织和个人", "有关规定", "给予表彰和奖励", .direct⟩
theorem rule_03f029b654ac_10 (e : Evidence) :
    documented check_03f029b654ac_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_03f029b654ac_10.matter = .yes ∧
      e.identified check_03f029b654ac_10.basis = .yes ∧ e.fits check_03f029b654ac_10.matter check_03f029b654ac_10.basis = .yes ∧
      condition check_03f029b654ac_10.mode e = true ∧ e.performed check_03f029b654ac_10.basis check_03f029b654ac_10.action = .yes :=
  documented_iff check_03f029b654ac_10 e
example : tests check_03f029b654ac_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《海西蒙古族藏族自治州农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f0d0f04222f
原文节选
第四十二条（节选）　国有农场人居环境治理活动参照本条例执行。
参照依据与可比性记录
-/
def check_03f029b654ac_42 : Rule :=
  ⟨"国有农场人居环境治理活动", "本条例", "执行", .reference⟩
theorem rule_03f029b654ac_42 (e : Evidence) :
    documented check_03f029b654ac_42 e = true ↔ e.sameVersion = true ∧ e.inScope check_03f029b654ac_42.matter = .yes ∧
      e.identified check_03f029b654ac_42.basis = .yes ∧ e.fits check_03f029b654ac_42.matter check_03f029b654ac_42.basis = .yes ∧
      condition check_03f029b654ac_42.mode e = true ∧ e.performed check_03f029b654ac_42.basis check_03f029b654ac_42.action = .yes :=
  documented_iff check_03f029b654ac_42 e
example : tests check_03f029b654ac_42 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
