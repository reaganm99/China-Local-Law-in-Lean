import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《青岛市畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e
原文节选
第十八条（节选）　畜禽屠宰的卫生检验以及监督，依照食品卫生法的规定执行。
明确转引的办理依据及事项
-/
def check_9e90c60df0fb_18 : Rule :=
  ⟨"畜禽屠宰的卫生检验以及监督，", "食品卫生法的规定", "执行", .direct⟩
theorem rule_9e90c60df0fb_18 (e : Evidence) :
    documented check_9e90c60df0fb_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_9e90c60df0fb_18.matter = .yes ∧
      e.identified check_9e90c60df0fb_18.basis = .yes ∧ e.fits check_9e90c60df0fb_18.matter check_9e90c60df0fb_18.basis = .yes ∧
      condition check_9e90c60df0fb_18.mode e = true ∧ e.performed check_9e90c60df0fb_18.basis check_9e90c60df0fb_18.action = .yes :=
  documented_iff check_9e90c60df0fb_18 e
example : tests check_9e90c60df0fb_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青岛市集会游行示威若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128516c541127
原文节选
第十九条（节选）　前款所规定的场所的具体周边距离，依照山东省人民政府规定确定。
明确转引的办理依据及事项
-/
def check_17611a428358_19 : Rule :=
  ⟨"前款所规定的场所的具体周边距离，", "山东省人民政府规定", "确定", .direct⟩
theorem rule_17611a428358_19 (e : Evidence) :
    documented check_17611a428358_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_17611a428358_19.matter = .yes ∧
      e.identified check_17611a428358_19.basis = .yes ∧ e.fits check_17611a428358_19.matter check_17611a428358_19.basis = .yes ∧
      condition check_17611a428358_19.mode e = true ∧ e.performed check_17611a428358_19.basis check_17611a428358_19.action = .yes :=
  documented_iff check_17611a428358_19 e
example : tests check_17611a428358_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
