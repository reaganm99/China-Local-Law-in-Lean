import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第三十八条（节选）　被审计单位应当按照纸质会计凭证、会计账簿、会计报表和其他会计资料以及有关经济活动资料保存期限规定
明示依据与义务适用事项
-/
def check_f4da8b1917eb_38 : Rule :=
  ⟨"被审计单位", "纸质会计凭证、会计账簿、会计报表和其他会计资料以及有关经济活动资料保存期限规定", "应当按照", .direct⟩
theorem rule_f4da8b1917eb_38 (e : Evidence) :
    documented check_f4da8b1917eb_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_f4da8b1917eb_38.matter = .yes ∧
      e.identified check_f4da8b1917eb_38.basis = .yes ∧ e.fits check_f4da8b1917eb_38.matter check_f4da8b1917eb_38.basis = .yes ∧
      condition check_f4da8b1917eb_38.mode e = true ∧ e.performed check_f4da8b1917eb_38.basis check_f4da8b1917eb_38.action = .yes :=
  documented_iff check_f4da8b1917eb_38 e
example : tests check_f4da8b1917eb_38 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青岛市应缴公物处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284200b90181
原文节选
第十条（节选）　应缴公物的处置收入，应当按照政府非税收入管理规定
明示依据与义务适用事项
-/
def check_d24206c59446_10 : Rule :=
  ⟨"应缴公物的处置收入，", "政府非税收入管理规定", "应当按照", .direct⟩
theorem rule_d24206c59446_10 (e : Evidence) :
    documented check_d24206c59446_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_d24206c59446_10.matter = .yes ∧
      e.identified check_d24206c59446_10.basis = .yes ∧ e.fits check_d24206c59446_10.matter check_d24206c59446_10.basis = .yes ∧
      condition check_d24206c59446_10.mode e = true ∧ e.performed check_d24206c59446_10.basis check_d24206c59446_10.action = .yes :=
  documented_iff check_d24206c59446_10 e
example : tests check_d24206c59446_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青岛市畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb28fdf87b5e
原文节选
第十一条（节选）　畜禽屠宰应当符合国家规定
明确适用的标准或规范
-/
def check_9e90c60df0fb_11 : Rule :=
  ⟨"畜禽屠宰", "国家规定", "应当符合", .direct⟩
theorem rule_9e90c60df0fb_11 (e : Evidence) :
    documented check_9e90c60df0fb_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_9e90c60df0fb_11.matter = .yes ∧
      e.identified check_9e90c60df0fb_11.basis = .yes ∧ e.fits check_9e90c60df0fb_11.matter check_9e90c60df0fb_11.basis = .yes ∧
      condition check_9e90c60df0fb_11.mode e = true ∧ e.performed check_9e90c60df0fb_11.basis check_9e90c60df0fb_11.action = .yes :=
  documented_iff check_9e90c60df0fb_11 e
example : tests check_9e90c60df0fb_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
