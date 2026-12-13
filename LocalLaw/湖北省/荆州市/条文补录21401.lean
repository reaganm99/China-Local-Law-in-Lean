import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文节选
第九条（节选）　任何公民、法人和非法人组织都有义务保护革命遗存，并有权劝阻和检举破坏、损毁革命遗存的行为。
特定人义务与承担记录
-/
def check_cf7f1cc76ff7_9 : Rule :=
  ⟨"任何公民、法人和非法人组织都", "本分句依上下文确定的适用主体", "", "保护革命遗存", .duty⟩
theorem rule_cf7f1cc76ff7_9 (e : Evidence) :
    review check_cf7f1cc76ff7_9 e = outcome check_cf7f1cc76ff7_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_cf7f1cc76ff7_9.context = .yes ∧ e.party check_cf7f1cc76ff7_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cf7f1cc76ff7_9.action = .yes ∧ qualification check_cf7f1cc76ff7_9 e = .yes :=
  review_iff check_cf7f1cc76ff7_9 e
example : tests check_cf7f1cc76ff7_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
