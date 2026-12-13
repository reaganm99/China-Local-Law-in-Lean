import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第十七条（节选）　民办学校专职教师的资格认定、业务培训、人事档案、专业技术职务评审、晋级、评优、教龄计算等与公办学校教师享有同等待遇。
特定人享有权益或待遇的条件
-/
def check_a3f4c0a03ef0_17 : Rule :=
  ⟨"民办学校专职教师的资格认定、业务培训、人事档案、专业技术职务评审、晋级、评优、教龄计算等与公办学校教师", "本分句依上下文确定的适用主体", "", "同等待遇", .right⟩
theorem rule_a3f4c0a03ef0_17 (e : Evidence) :
    review check_a3f4c0a03ef0_17 e = outcome check_a3f4c0a03ef0_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_a3f4c0a03ef0_17.context = .yes ∧ e.party check_a3f4c0a03ef0_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a3f4c0a03ef0_17.action = .yes ∧ qualification check_a3f4c0a03ef0_17 e = .yes :=
  review_iff check_a3f4c0a03ef0_17 e
example : tests check_a3f4c0a03ef0_17 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第四十条（节选）　新创办的科学技术型企业享受省、市等高新技术企业相关优惠政策。
特定人享有权益或待遇的条件
-/
def check_86bf61c1e355_40 : Rule :=
  ⟨"本条适用范围与共同条件", "新创办的科学技术型企业", "", "省、市等高新技术企业相关优惠政策", .right⟩
theorem rule_86bf61c1e355_40 (e : Evidence) :
    review check_86bf61c1e355_40 e = outcome check_86bf61c1e355_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_86bf61c1e355_40.context = .yes ∧ e.party check_86bf61c1e355_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_86bf61c1e355_40.action = .yes ∧ qualification check_86bf61c1e355_40 e = .yes :=
  review_iff check_86bf61c1e355_40 e
example : tests check_86bf61c1e355_40 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
