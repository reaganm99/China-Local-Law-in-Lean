import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第三十条（节选）　在贫困、边远的民族地区中小学校、各类民族学校、民族班任教的教师，其子女在学校就读期间享受本条例规定给予少数民族学生的优惠待遇。
特定人享有权益或待遇的条件
-/
def check_e5cc2164df2d_30 : Rule :=
  ⟨"在贫困、边远的民族地区中小学校、各类民族学校、民族班任教的教师，其子女在学校就读期间", "本分句依上下文确定的适用主体", "", "本条例规定给予少数民族学生的优惠待遇", .right⟩
theorem rule_e5cc2164df2d_30 (e : Evidence) :
    review check_e5cc2164df2d_30 e = outcome check_e5cc2164df2d_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_e5cc2164df2d_30.context = .yes ∧ e.party check_e5cc2164df2d_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e5cc2164df2d_30.action = .yes ∧ qualification check_e5cc2164df2d_30 e = .yes :=
  review_iff check_e5cc2164df2d_30 e
example : tests check_e5cc2164df2d_30 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
