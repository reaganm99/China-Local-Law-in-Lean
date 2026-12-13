import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第十九条（节选）　南北山绿化造林及管护的劳务费、苗木税率、绿化灌溉水电费，按有关优惠政策执行。
明确转引的办理依据及事项
-/
def check_313ea1f1c963_19 : Rule :=
  ⟨"南北山绿化造林及管护的劳务费、苗木税率、绿化灌溉水电费，", "有关优惠政策", "执行", .direct⟩
theorem rule_313ea1f1c963_19 (e : Evidence) :
    documented check_313ea1f1c963_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_313ea1f1c963_19.matter = .yes ∧
      e.identified check_313ea1f1c963_19.basis = .yes ∧ e.fits check_313ea1f1c963_19.matter check_313ea1f1c963_19.basis = .yes ∧
      condition check_313ea1f1c963_19.mode e = true ∧ e.performed check_313ea1f1c963_19.basis check_313ea1f1c963_19.action = .yes :=
  documented_iff check_313ea1f1c963_19 e
example : tests check_313ea1f1c963_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
