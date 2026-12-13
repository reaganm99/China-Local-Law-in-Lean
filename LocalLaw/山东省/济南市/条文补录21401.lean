import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第十五条（节选）　业主对其建（构）筑物专有部分享有占有、使用、收益和处分的权利；
特定人享有权益或待遇的条件
-/
def check_6a0924ef5b6d_15 : Rule :=
  ⟨"业主对其建（构）筑物专有部分", "本分句依上下文确定的适用主体", "", "占有、使用、收益和处分的权利", .right⟩
theorem rule_6a0924ef5b6d_15 (e : Evidence) :
    review check_6a0924ef5b6d_15 e = outcome check_6a0924ef5b6d_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a0924ef5b6d_15.context = .yes ∧ e.party check_6a0924ef5b6d_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a0924ef5b6d_15.action = .yes ∧ qualification check_6a0924ef5b6d_15 e = .yes :=
  review_iff check_6a0924ef5b6d_15 e
example : tests check_6a0924ef5b6d_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
