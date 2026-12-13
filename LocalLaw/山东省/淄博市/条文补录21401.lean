import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第七条（节选）　单位和个人应当依法履行植树义务,爱护树木,珍惜绿化成果,有权对违反本条例的行为进行劝阻、检举和控告。
特定人享有权益或待遇的条件
-/
def check_4eb250060ce2_7 : Rule :=
  ⟨"单位和个人应当依法履行植树义务,爱护树木,珍惜绿化成果,", "本分句依上下文确定的适用主体", "", "对违反本条例的行为进行劝阻、检举和控告", .right⟩
theorem rule_4eb250060ce2_7 (e : Evidence) :
    review check_4eb250060ce2_7 e = outcome check_4eb250060ce2_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_4eb250060ce2_7.context = .yes ∧ e.party check_4eb250060ce2_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4eb250060ce2_7.action = .yes ∧ qualification check_4eb250060ce2_7 e = .yes :=
  review_iff check_4eb250060ce2_7 e
example : tests check_4eb250060ce2_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
