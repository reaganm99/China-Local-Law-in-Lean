import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第七条（节选）　任何组织和个人都有义务维护农村牧区人居环境，并有权对损害村容镇貌和污染环境卫生等行为进行劝导或者举报。
特定人义务与承担记录
-/
def check_1a31f5ffe9b1_7 : Rule :=
  ⟨"任何组织和个人都", "本分句依上下文确定的适用主体", "", "维护农村牧区人居环境", .duty⟩
theorem rule_1a31f5ffe9b1_7 (e : Evidence) :
    review check_1a31f5ffe9b1_7 e = outcome check_1a31f5ffe9b1_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_1a31f5ffe9b1_7.context = .yes ∧ e.party check_1a31f5ffe9b1_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1a31f5ffe9b1_7.action = .yes ∧ qualification check_1a31f5ffe9b1_7 e = .yes :=
  review_iff check_1a31f5ffe9b1_7 e
example : tests check_1a31f5ffe9b1_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
