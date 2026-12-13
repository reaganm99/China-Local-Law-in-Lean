import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第三十九条（节选）　管理中心、人民银行、受委托银行、其他商业银行、单位和相关工作人员对职工住房公积金账户信息负有保密责任。
特定人义务与承担记录
-/
def check_f9e05c0efb2a_39 : Rule :=
  ⟨"本条适用范围与共同条件", "管理中心、人民银行、受委托银行、其他商业银行、单位和相关工作人员对职工住房公积金账户信息", "", "保密责任", .duty⟩
theorem rule_f9e05c0efb2a_39 (e : Evidence) :
    review check_f9e05c0efb2a_39 e = outcome check_f9e05c0efb2a_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9e05c0efb2a_39.context = .yes ∧ e.party check_f9e05c0efb2a_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9e05c0efb2a_39.action = .yes ∧ qualification check_f9e05c0efb2a_39 e = .yes :=
  review_iff check_f9e05c0efb2a_39 e
example : tests check_f9e05c0efb2a_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
