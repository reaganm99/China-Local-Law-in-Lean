import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第五条（节选）　中小企业享有法律、法规和有关政策规定的各项权利，履行法律、法规规定的义务，并在产业规划和政策指导下，自主创新发展。
特定人享有权益或待遇的条件
-/
def check_f3e718aa6b43_5 : Rule :=
  ⟨"本条适用范围与共同条件", "中小企业", "", "法律、法规和有关政策规定的各项权利", .right⟩
theorem rule_f3e718aa6b43_5 (e : Evidence) :
    review check_f3e718aa6b43_5 e = outcome check_f3e718aa6b43_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3e718aa6b43_5.context = .yes ∧ e.party check_f3e718aa6b43_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3e718aa6b43_5.action = .yes ∧ qualification check_f3e718aa6b43_5 e = .yes :=
  review_iff check_f3e718aa6b43_5 e
example : tests check_f3e718aa6b43_5 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
