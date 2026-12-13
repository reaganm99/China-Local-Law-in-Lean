import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文节选
第二十二条（节选）　实施人工影响天气作业，应当严格遵守国务院气象主管机构规定
明示的遵守事项与依据
-/
def check_0b71e1d3bd4a_22 : Rule :=
  ⟨"实施人工影响天气作业，", "国务院气象主管机构规定", "应当严格遵守", .direct⟩
theorem rule_0b71e1d3bd4a_22 (e : Evidence) :
    documented check_0b71e1d3bd4a_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_0b71e1d3bd4a_22.matter = .yes ∧
      e.identified check_0b71e1d3bd4a_22.basis = .yes ∧ e.fits check_0b71e1d3bd4a_22.matter check_0b71e1d3bd4a_22.basis = .yes ∧
      condition check_0b71e1d3bd4a_22.mode e = true ∧ e.performed check_0b71e1d3bd4a_22.basis check_0b71e1d3bd4a_22.action = .yes :=
  documented_iff check_0b71e1d3bd4a_22 e
example : tests check_0b71e1d3bd4a_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《呼和浩特市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d364e334a6
原文节选
第十六条（节选）　运输烟花爆竹的车辆应当符合国家标准
明确适用的标准或规范
-/
def check_f589ed6a6f43_16 : Rule :=
  ⟨"运输烟花爆竹的车辆", "国家标准", "应当符合", .direct⟩
theorem rule_f589ed6a6f43_16 (e : Evidence) :
    documented check_f589ed6a6f43_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_f589ed6a6f43_16.matter = .yes ∧
      e.identified check_f589ed6a6f43_16.basis = .yes ∧ e.fits check_f589ed6a6f43_16.matter check_f589ed6a6f43_16.basis = .yes ∧
      condition check_f589ed6a6f43_16.mode e = true ∧ e.performed check_f589ed6a6f43_16.basis check_f589ed6a6f43_16.action = .yes :=
  documented_iff check_f589ed6a6f43_16 e
example : tests check_f589ed6a6f43_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
