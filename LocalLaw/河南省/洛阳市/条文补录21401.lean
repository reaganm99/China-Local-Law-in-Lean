import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第八条（节选）　乡（镇）文化站负有保护管理文物的责任。
特定人义务与承担记录
-/
def check_12c9344db151_8 : Rule :=
  ⟨"乡（镇）文化站", "本分句依上下文确定的适用主体", "", "保护管理文物的责任", .duty⟩
theorem rule_12c9344db151_8 (e : Evidence) :
    review check_12c9344db151_8 e = outcome check_12c9344db151_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_12c9344db151_8.context = .yes ∧ e.party check_12c9344db151_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_12c9344db151_8.action = .yes ∧ qualification check_12c9344db151_8 e = .yes :=
  review_iff check_12c9344db151_8 e
example : tests check_12c9344db151_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
