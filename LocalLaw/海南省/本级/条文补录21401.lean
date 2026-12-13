import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第四十九条（节选）　任何单位和个人有责任保护其采集的公民、法人和其他组织数据的安全。
特定人义务与承担记录
-/
def check_9693e8ff41f2_49 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "保护其采集的公民、法人和其他组织数据的安全", .duty⟩
theorem rule_9693e8ff41f2_49 (e : Evidence) :
    review check_9693e8ff41f2_49 e = outcome check_9693e8ff41f2_49.mode true ↔ e.sameEvent = true ∧
    e.applies check_9693e8ff41f2_49.context = .yes ∧ e.party check_9693e8ff41f2_49.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9693e8ff41f2_49.action = .yes ∧ qualification check_9693e8ff41f2_49 e = .yes :=
  review_iff check_9693e8ff41f2_49 e
example : tests check_9693e8ff41f2_49 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
