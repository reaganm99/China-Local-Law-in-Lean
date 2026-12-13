import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第三十八条（节选）　从事标准化工作的单位和个人，对在标准化工作中获悉的技术秘密和商业秘密负有保密义务。
特定人义务与承担记录
-/
def check_8b345bf64c37_38 : Rule :=
  ⟨"从事标准化工作的单位和个人，对在标准化工作中获悉的技术秘密和商业秘密", "本分句依上下文确定的适用主体", "", "保密义务", .duty⟩
theorem rule_8b345bf64c37_38 (e : Evidence) :
    review check_8b345bf64c37_38 e = outcome check_8b345bf64c37_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_8b345bf64c37_38.context = .yes ∧ e.party check_8b345bf64c37_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8b345bf64c37_38.action = .yes ∧ qualification check_8b345bf64c37_38 e = .yes :=
  review_iff check_8b345bf64c37_38 e
example : tests check_8b345bf64c37_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
