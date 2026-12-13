import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第二十条（节选）　职业院校在办学模式、育人方式、资源配置、人事管理、合作办学、社区服务等方面依法享有办学自主权。
特定人享有权益或待遇的条件
-/
def check_76cf1a8fa0d1_20 : Rule :=
  ⟨"职业院校在办学模式、育人方式、资源配置、人事管理、合作办学、社区服务等方面依法", "本分句依上下文确定的适用主体", "", "办学自主权", .right⟩
theorem rule_76cf1a8fa0d1_20 (e : Evidence) :
    review check_76cf1a8fa0d1_20 e = outcome check_76cf1a8fa0d1_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_76cf1a8fa0d1_20.context = .yes ∧ e.party check_76cf1a8fa0d1_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76cf1a8fa0d1_20.action = .yes ∧ qualification check_76cf1a8fa0d1_20 e = .yes :=
  review_iff check_76cf1a8fa0d1_20 e
example : tests check_76cf1a8fa0d1_20 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第二十六条（节选）　民办职业院校教师在资格认定、职称评审、进修培训、课题申请、评先选优、国际交流等方面与公办职业院校教师享受同等待遇。
特定人享有权益或待遇的条件
-/
def check_76cf1a8fa0d1_26 : Rule :=
  ⟨"民办职业院校教师在资格认定、职称评审、进修培训、课题申请、评先选优、国际交流等方面与公办职业院校教师", "本分句依上下文确定的适用主体", "", "同等待遇", .right⟩
theorem rule_76cf1a8fa0d1_26 (e : Evidence) :
    review check_76cf1a8fa0d1_26 e = outcome check_76cf1a8fa0d1_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_76cf1a8fa0d1_26.context = .yes ∧ e.party check_76cf1a8fa0d1_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76cf1a8fa0d1_26.action = .yes ∧ qualification check_76cf1a8fa0d1_26 e = .yes :=
  review_iff check_76cf1a8fa0d1_26 e
example : tests check_76cf1a8fa0d1_26 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
