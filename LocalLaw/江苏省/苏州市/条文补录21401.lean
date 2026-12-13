import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第八条（节选）　船长全面负责船舶航行、停泊和作业的安全，在保障水上人身与财产安全、防治船舶污染水域方面，具有独立决定权，并负有最终责任。
特定人义务与承担记录
-/
def check_633b3e8c3d07_8 : Rule :=
  ⟨"船长全面负责船舶航行、停泊和作业的安全，在保障水上人身与财产安全、防治船舶污染水域方面，具有独立决定权，并", "本分句依上下文确定的适用主体", "", "最终责任", .duty⟩
theorem rule_633b3e8c3d07_8 (e : Evidence) :
    review check_633b3e8c3d07_8 e = outcome check_633b3e8c3d07_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_633b3e8c3d07_8.context = .yes ∧ e.party check_633b3e8c3d07_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_633b3e8c3d07_8.action = .yes ∧ qualification check_633b3e8c3d07_8 e = .yes :=
  review_iff check_633b3e8c3d07_8 e
example : tests check_633b3e8c3d07_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
