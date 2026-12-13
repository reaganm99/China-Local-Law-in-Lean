import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第三十条（节选）　市及区（市）县人民政府在编制国土空间规划时，应当根据有关规定
明示依据与义务适用事项
-/
def check_a35407d43299_30 : Rule :=
  ⟨"市及区（市）县人民政府在编制国土空间规划时，", "有关规定", "应当根据", .direct⟩
theorem rule_a35407d43299_30 (e : Evidence) :
    documented check_a35407d43299_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_a35407d43299_30.matter = .yes ∧
      e.identified check_a35407d43299_30.basis = .yes ∧ e.fits check_a35407d43299_30.matter check_a35407d43299_30.basis = .yes ∧
      condition check_a35407d43299_30.mode e = true ∧ e.performed check_a35407d43299_30.basis check_a35407d43299_30.action = .yes :=
  documented_iff check_a35407d43299_30 e
example : tests check_a35407d43299_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第三十七条（节选）　轨道交通建设、运营单位是轨道交通建设、运营安全的责任主体，应当按照有关规定
明示依据与义务适用事项
-/
def check_146540e08c10_37 : Rule :=
  ⟨"轨道交通建设、运营单位是轨道交通建设、运营安全的责任主体，", "有关规定", "应当按照", .direct⟩
theorem rule_146540e08c10_37 (e : Evidence) :
    documented check_146540e08c10_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_146540e08c10_37.matter = .yes ∧
      e.identified check_146540e08c10_37.basis = .yes ∧ e.fits check_146540e08c10_37.matter check_146540e08c10_37.basis = .yes ∧
      condition check_146540e08c10_37.mode e = true ∧ e.performed check_146540e08c10_37.basis check_146540e08c10_37.action = .yes :=
  documented_iff check_146540e08c10_37 e
example : tests check_146540e08c10_37 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
