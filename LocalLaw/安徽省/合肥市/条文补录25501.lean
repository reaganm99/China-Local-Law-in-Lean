import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第四十条（节选）　医疗垃圾、有毒有害废弃物应当按照国家有关规定
明示依据与义务适用事项
-/
def check_de04d8fbddfd_40 : Rule :=
  ⟨"医疗垃圾、有毒有害废弃物", "国家有关规定", "应当按照", .direct⟩
theorem rule_de04d8fbddfd_40 (e : Evidence) :
    documented check_de04d8fbddfd_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_de04d8fbddfd_40.matter = .yes ∧
      e.identified check_de04d8fbddfd_40.basis = .yes ∧ e.fits check_de04d8fbddfd_40.matter check_de04d8fbddfd_40.basis = .yes ∧
      condition check_de04d8fbddfd_40.mode e = true ∧ e.performed check_de04d8fbddfd_40.basis check_de04d8fbddfd_40.action = .yes :=
  documented_iff check_de04d8fbddfd_40 e
example : tests check_de04d8fbddfd_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
