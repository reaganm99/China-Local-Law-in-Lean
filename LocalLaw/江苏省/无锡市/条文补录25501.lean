import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第二十五条（节选）　公路养护应当执行国家和省规定
明示依据与义务适用事项
-/
def check_583625fa1c80_25 : Rule :=
  ⟨"公路养护", "国家和省规定", "应当执行", .direct⟩
theorem rule_583625fa1c80_25 (e : Evidence) :
    documented check_583625fa1c80_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_583625fa1c80_25.matter = .yes ∧
      e.identified check_583625fa1c80_25.basis = .yes ∧ e.fits check_583625fa1c80_25.matter check_583625fa1c80_25.basis = .yes ∧
      condition check_583625fa1c80_25.mode e = true ∧ e.performed check_583625fa1c80_25.basis check_583625fa1c80_25.action = .yes :=
  documented_iff check_583625fa1c80_25 e
example : tests check_583625fa1c80_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第二十二条（节选）　养殖、销售、寄养犬只的场所应当符合国家规定
明确适用的标准或规范
-/
def check_5109e43796b2_22 : Rule :=
  ⟨"养殖、销售、寄养犬只的场所", "国家规定", "应当符合", .direct⟩
theorem rule_5109e43796b2_22 (e : Evidence) :
    documented check_5109e43796b2_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_5109e43796b2_22.matter = .yes ∧
      e.identified check_5109e43796b2_22.basis = .yes ∧ e.fits check_5109e43796b2_22.matter check_5109e43796b2_22.basis = .yes ∧
      condition check_5109e43796b2_22.mode e = true ∧ e.performed check_5109e43796b2_22.basis check_5109e43796b2_22.action = .yes :=
  documented_iff check_5109e43796b2_22 e
example : tests check_5109e43796b2_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第三十五条（节选）　民政部门、红十字会和慈善总会应当根据相关规定
明示依据与义务适用事项
-/
def check_9dd445fd9ce9_35 : Rule :=
  ⟨"民政部门、红十字会和慈善总会", "相关规定", "应当根据", .direct⟩
theorem rule_9dd445fd9ce9_35 (e : Evidence) :
    documented check_9dd445fd9ce9_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_9dd445fd9ce9_35.matter = .yes ∧
      e.identified check_9dd445fd9ce9_35.basis = .yes ∧ e.fits check_9dd445fd9ce9_35.matter check_9dd445fd9ce9_35.basis = .yes ∧
      condition check_9dd445fd9ce9_35.mode e = true ∧ e.performed check_9dd445fd9ce9_35.basis check_9dd445fd9ce9_35.action = .yes :=
  documented_iff check_9dd445fd9ce9_35 e
example : tests check_9dd445fd9ce9_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《无锡市禁止燃放烟花爆竹条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805edb900ec5
原文节选
第六条（节选）　生产、储存、经营、运输烟花爆竹的单位和个人，应当遵守国家和省、市有关烟花爆竹安全管理的规定
明示的遵守事项与依据
-/
def check_9ef4363a3ad0_6 : Rule :=
  ⟨"生产、储存、经营、运输烟花爆竹的单位和个人，", "国家和省、市有关烟花爆竹安全管理的规定", "应当遵守", .direct⟩
theorem rule_9ef4363a3ad0_6 (e : Evidence) :
    documented check_9ef4363a3ad0_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_9ef4363a3ad0_6.matter = .yes ∧
      e.identified check_9ef4363a3ad0_6.basis = .yes ∧ e.fits check_9ef4363a3ad0_6.matter check_9ef4363a3ad0_6.basis = .yes ∧
      condition check_9ef4363a3ad0_6.mode e = true ∧ e.performed check_9ef4363a3ad0_6.basis check_9ef4363a3ad0_6.action = .yes :=
  documented_iff check_9ef4363a3ad0_6 e
example : tests check_9ef4363a3ad0_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
