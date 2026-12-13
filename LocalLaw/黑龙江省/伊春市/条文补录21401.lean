import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《伊春市红松保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac98399741f3
原文节选
第五条（节选）　国有森工企业、森林公园管理机构、自然保护区管理机构、地方国有林场、村集体组织及其他经营管理红松的单位（以下统称森林经营单位）负有保护红松的责任。
特定人义务与承担记录
-/
def check_5c992a948841_5 : Rule :=
  ⟨"国有森工企业、森林公园管理机构、自然保护区管理机构、地方国有林场、村集体组织及其他经营管理红松的单位（以下统称森林经营单位）", "本分句依上下文确定的适用主体", "", "保护红松的责任", .duty⟩
theorem rule_5c992a948841_5 (e : Evidence) :
    review check_5c992a948841_5 e = outcome check_5c992a948841_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c992a948841_5.context = .yes ∧ e.party check_5c992a948841_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c992a948841_5.action = .yes ∧ qualification check_5c992a948841_5 e = .yes :=
  review_iff check_5c992a948841_5 e
example : tests check_5c992a948841_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
