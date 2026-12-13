import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第六十一条（节选）　代表依法享有发言权和表决权。
特定人享有权益或待遇的条件
-/
def check_7790d977aa8b_61 : Rule :=
  ⟨"代表依法", "本分句依上下文确定的适用主体", "", "发言权和表决权", .right⟩
theorem rule_7790d977aa8b_61 (e : Evidence) :
    review check_7790d977aa8b_61 e = outcome check_7790d977aa8b_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_7790d977aa8b_61.context = .yes ∧ e.party check_7790d977aa8b_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7790d977aa8b_61.action = .yes ∧ qualification check_7790d977aa8b_61 e = .yes :=
  review_iff check_7790d977aa8b_61 e
example : tests check_7790d977aa8b_61 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
