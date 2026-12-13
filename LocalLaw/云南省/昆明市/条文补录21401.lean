import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第十六条（节选）　单位和个人转让专利权、商标权、著作权等知识产权所得，以及从事技术转让、技术开发和与之相关的技术服务、技术咨询业务、技术交易取得的收入，享受国家有关税收优惠政策。
特定人享有权益或待遇的条件
-/
def check_6932ab7639aa_16 : Rule :=
  ⟨"单位和个人转让专利权、商标权、著作权等知识产权所得，以及从事技术转让、技术开发和与之相关的技术服务、技术咨询业务、技术交易取得的收入，", "本分句依上下文确定的适用主体", "", "国家有关税收优惠政策", .right⟩
theorem rule_6932ab7639aa_16 (e : Evidence) :
    review check_6932ab7639aa_16 e = outcome check_6932ab7639aa_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6932ab7639aa_16.context = .yes ∧ e.party check_6932ab7639aa_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6932ab7639aa_16.action = .yes ∧ qualification check_6932ab7639aa_16 e = .yes :=
  review_iff check_6932ab7639aa_16 e
example : tests check_6932ab7639aa_16 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
