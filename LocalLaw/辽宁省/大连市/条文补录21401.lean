import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《大连保税区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5875bc1351e
原文节选
第十三条（节选）　保税区内企业享受国家给予的各项税收优惠和省、市给予的有关税费优惠。
特定人享有权益或待遇的条件
-/
def check_4b01f9299330_13 : Rule :=
  ⟨"本条适用范围与共同条件", "保税区内企业", "", "国家给予的各项税收优惠和省、市给予的有关税费优惠", .right⟩
theorem rule_4b01f9299330_13 (e : Evidence) :
    review check_4b01f9299330_13 e = outcome check_4b01f9299330_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b01f9299330_13.context = .yes ∧ e.party check_4b01f9299330_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b01f9299330_13.action = .yes ∧ qualification check_4b01f9299330_13 e = .yes :=
  review_iff check_4b01f9299330_13 e
example : tests check_4b01f9299330_13 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文节选
第三十七条（节选）　市邮政管理部门工作人员对监督管理过程中获悉的商业秘密，负有保密责任。
特定人义务与承担记录
-/
def check_282d85aeb833_37 : Rule :=
  ⟨"市邮政管理部门工作人员对监督管理过程中获悉的商业秘密，", "本分句依上下文确定的适用主体", "", "保密责任", .duty⟩
theorem rule_282d85aeb833_37 (e : Evidence) :
    review check_282d85aeb833_37 e = outcome check_282d85aeb833_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_282d85aeb833_37.context = .yes ∧ e.party check_282d85aeb833_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_282d85aeb833_37.action = .yes ∧ qualification check_282d85aeb833_37 e = .yes :=
  review_iff check_282d85aeb833_37 e
example : tests check_282d85aeb833_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
