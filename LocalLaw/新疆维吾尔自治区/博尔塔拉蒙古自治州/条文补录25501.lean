import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《博尔塔拉蒙古自治州博尔塔拉河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699a5cd431f5a
原文节选
第三十一条（节选）　博河流域二十五度以上的坡耕地禁止开垦，已经开垦的应当按照国家和自治区有关退耕、还林还草的规定
明示依据与义务适用事项
-/
def check_eb6ce32262eb_31 : Rule :=
  ⟨"博河流域二十五度以上的坡耕地禁止开垦，已经开垦的", "国家和自治区有关退耕、还林还草的规定", "应当按照", .direct⟩
theorem rule_eb6ce32262eb_31 (e : Evidence) :
    documented check_eb6ce32262eb_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_eb6ce32262eb_31.matter = .yes ∧
      e.identified check_eb6ce32262eb_31.basis = .yes ∧ e.fits check_eb6ce32262eb_31.matter check_eb6ce32262eb_31.basis = .yes ∧
      condition check_eb6ce32262eb_31.mode e = true ∧ e.performed check_eb6ce32262eb_31.basis check_eb6ce32262eb_31.action = .yes :=
  documented_iff check_eb6ce32262eb_31 e
example : tests check_eb6ce32262eb_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
