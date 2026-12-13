import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第十八条（节选）　制定城镇体系规划、城市和镇总体规划、乡规划、控制性详细规划，应当严格执行《山西省城乡规划条例》
明示依据与义务适用事项
-/
def check_f61218c63b89_18 : Rule :=
  ⟨"制定城镇体系规划、城市和镇总体规划、乡规划、控制性详细规划，", "《山西省城乡规划条例》", "应当严格执行", .direct⟩
theorem rule_f61218c63b89_18 (e : Evidence) :
    documented check_f61218c63b89_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_f61218c63b89_18.matter = .yes ∧
      e.identified check_f61218c63b89_18.basis = .yes ∧ e.fits check_f61218c63b89_18.matter check_f61218c63b89_18.basis = .yes ∧
      condition check_f61218c63b89_18.mode e = true ∧ e.performed check_f61218c63b89_18.basis check_f61218c63b89_18.action = .yes :=
  documented_iff check_f61218c63b89_18 e
example : tests check_f61218c63b89_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《大同市建筑安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174340b76847cea
原文节选
第二十三条（节选）　建筑施工必须按照建筑施工安全检查标准的要求
明示依据与义务适用事项
-/
def check_163982b22200_23 : Rule :=
  ⟨"建筑施工", "建筑施工安全检查标准的要求", "必须按照", .direct⟩
theorem rule_163982b22200_23 (e : Evidence) :
    documented check_163982b22200_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_163982b22200_23.matter = .yes ∧
      e.identified check_163982b22200_23.basis = .yes ∧ e.fits check_163982b22200_23.matter check_163982b22200_23.basis = .yes ∧
      condition check_163982b22200_23.mode e = true ∧ e.performed check_163982b22200_23.basis check_163982b22200_23.action = .yes :=
  documented_iff check_163982b22200_23 e
example : tests check_163982b22200_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
