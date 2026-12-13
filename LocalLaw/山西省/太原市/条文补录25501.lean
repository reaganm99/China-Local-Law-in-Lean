import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文节选
第二十三条（节选）　动物屠宰过程中，官方兽医应当按照国家规定
明示依据与义务适用事项
-/
def check_6db6170ec30e_23 : Rule :=
  ⟨"动物屠宰过程中，官方兽医", "国家规定", "应当按照", .direct⟩
theorem rule_6db6170ec30e_23 (e : Evidence) :
    documented check_6db6170ec30e_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_6db6170ec30e_23.matter = .yes ∧
      e.identified check_6db6170ec30e_23.basis = .yes ∧ e.fits check_6db6170ec30e_23.matter check_6db6170ec30e_23.basis = .yes ∧
      condition check_6db6170ec30e_23.mode e = true ∧ e.performed check_6db6170ec30e_23.basis check_6db6170ec30e_23.action = .yes :=
  documented_iff check_6db6170ec30e_23 e
example : tests check_6db6170ec30e_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第十六条（节选）　公安、生态环境、住房和城乡建设、城乡管理、文化和旅游、应急管理、市场监督管理等部门应当按照各自职责
明示依据与义务适用事项
-/
def check_be0e44880a10_16 : Rule :=
  ⟨"公安、生态环境、住房和城乡建设、城乡管理、文化和旅游、应急管理、市场监督管理等部门", "各自职责", "应当按照", .direct⟩
theorem rule_be0e44880a10_16 (e : Evidence) :
    documented check_be0e44880a10_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_be0e44880a10_16.matter = .yes ∧
      e.identified check_be0e44880a10_16.basis = .yes ∧ e.fits check_be0e44880a10_16.matter check_be0e44880a10_16.basis = .yes ∧
      condition check_be0e44880a10_16.mode e = true ∧ e.performed check_be0e44880a10_16.basis check_be0e44880a10_16.action = .yes :=
  documented_iff check_be0e44880a10_16 e
example : tests check_be0e44880a10_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
