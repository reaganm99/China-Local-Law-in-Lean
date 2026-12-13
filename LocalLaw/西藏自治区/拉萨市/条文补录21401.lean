import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《拉萨市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a967b3d1717
原文节选
第九条（节选）　承包南北山绿化的企业、社会团体和个人等，在土地承包经营、资金补助、金融扶持、森林保险、森林管护等方面，享受有关优惠政策。
特定人享有权益或待遇的条件
-/
def check_3a6084630615_9 : Rule :=
  ⟨"承包南北山绿化的企业、社会团体和个人等，在土地承包经营、资金补助、金融扶持、森林保险、森林管护等方面，", "本分句依上下文确定的适用主体", "", "有关优惠政策", .right⟩
theorem rule_3a6084630615_9 (e : Evidence) :
    review check_3a6084630615_9 e = outcome check_3a6084630615_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_3a6084630615_9.context = .yes ∧ e.party check_3a6084630615_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3a6084630615_9.action = .yes ∧ qualification check_3a6084630615_9 e = .yes :=
  review_iff check_3a6084630615_9 e
example : tests check_3a6084630615_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
