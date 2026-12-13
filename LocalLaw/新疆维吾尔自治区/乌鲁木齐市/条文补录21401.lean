import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《乌鲁木齐市高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
原文节选
第二十七条（节选）　高新区的高新技术企业和外商投资企业，享受国家、自治区、本市及高新区的有关优惠待遇。
特定人享有权益或待遇的条件
-/
def check_e0ec2a3c178f_27 : Rule :=
  ⟨"高新区的高新技术企业和外商投资企业，", "本分句依上下文确定的适用主体", "", "国家、自治区、本市及高新区的有关优惠待遇", .right⟩
theorem rule_e0ec2a3c178f_27 (e : Evidence) :
    review check_e0ec2a3c178f_27 e = outcome check_e0ec2a3c178f_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0ec2a3c178f_27.context = .yes ∧ e.party check_e0ec2a3c178f_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0ec2a3c178f_27.action = .yes ∧ qualification check_e0ec2a3c178f_27 e = .yes :=
  review_iff check_e0ec2a3c178f_27 e
example : tests check_e0ec2a3c178f_27 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《乌鲁木齐市高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a
原文节选
第二十九条（节选）　在高新区投资兴办基础设施、公用设施的企业，享受高新区的有关优惠待遇。
特定人享有权益或待遇的条件
-/
def check_e0ec2a3c178f_29 : Rule :=
  ⟨"在高新区投资兴办基础设施、公用设施的企业，", "本分句依上下文确定的适用主体", "", "高新区的有关优惠待遇", .right⟩
theorem rule_e0ec2a3c178f_29 (e : Evidence) :
    review check_e0ec2a3c178f_29 e = outcome check_e0ec2a3c178f_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0ec2a3c178f_29.context = .yes ∧ e.party check_e0ec2a3c178f_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0ec2a3c178f_29.action = .yes ∧ qualification check_e0ec2a3c178f_29 e = .yes :=
  review_iff check_e0ec2a3c178f_29 e
example : tests check_e0ec2a3c178f_29 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
