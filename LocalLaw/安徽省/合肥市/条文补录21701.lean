import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文节选
第十三条（节选）　在环城公园内施工的单位，施工过程中应采取有效措施保护自然景观和人文景观的原有风貌，以及周围植被、地貌和水体。
局部规范明示行为与前置范围
-/
def check_f0ff3d26269a_13 : Rule :=
  ⟨"在环城公园内施工的单位，施工过程中", "本分句依上下文确定的适用主体", "", "采取有效措施保护自然景观和人文景观的原有风貌，以及周围植被、地貌和水体", .duty⟩
theorem rule_f0ff3d26269a_13 (e : Evidence) :
    review check_f0ff3d26269a_13 e = outcome check_f0ff3d26269a_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0ff3d26269a_13.context = .yes ∧ e.party check_f0ff3d26269a_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0ff3d26269a_13.action = .yes ∧ qualification check_f0ff3d26269a_13 e = .yes :=
  review_iff check_f0ff3d26269a_13 e
example : tests check_f0ff3d26269a_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
