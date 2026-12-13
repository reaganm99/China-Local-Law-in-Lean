import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《忻州市亚高山草甸保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4
原文节选
第六条（节选）　任何单位和个人都有遵守草原法律、法规，保护亚高山草甸的义务，同时享有对违反草原法律、法规，破坏亚高山草甸的行为进行监督、检举和控告的权利。
特定人享有权益或待遇的条件
-/
def check_a749ce24d6e2_6 : Rule :=
  ⟨"任何单位和个人都有遵守草原法律、法规，保护亚高山草甸的义务，同时", "本分句依上下文确定的适用主体", "", "对违反草原法律、法规，破坏亚高山草甸的行为进行监督、检举和控告的权利", .right⟩
theorem rule_a749ce24d6e2_6 (e : Evidence) :
    review check_a749ce24d6e2_6 e = outcome check_a749ce24d6e2_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_a749ce24d6e2_6.context = .yes ∧ e.party check_a749ce24d6e2_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a749ce24d6e2_6.action = .yes ∧ qualification check_a749ce24d6e2_6 e = .yes :=
  review_iff check_a749ce24d6e2_6 e
example : tests check_a749ce24d6e2_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
