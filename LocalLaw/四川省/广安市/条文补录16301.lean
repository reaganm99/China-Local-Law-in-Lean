import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文节选
第二十二条（节选）　供水企业工作人员不得有以下行为：（一）供水、管水岗位无证上岗，或者擅离岗位、私自换岗；（二）隐匿、伪造、篡改工作日志或者水质检测报告；
按引导语核对前两项禁止事项
-/
def check_6d672fd32cbf_22 : Rule :=
  ⟨"供水企业工作人员不得有以下行为", .ban, "供水、管水岗位无证上岗，或者擅离岗位、私自换岗", "隐匿、伪造、篡改工作日志或者水质检测报告"⟩
theorem rule_6d672fd32cbf_22 (e : Evidence) (i : Position) :
    review check_6d672fd32cbf_22 e i = .prohibited ↔
    e.applies check_6d672fd32cbf_22 i (words check_6d672fd32cbf_22 i) = .yes ∧
    e.fact check_6d672fd32cbf_22 i (words check_6d672fd32cbf_22 i) = .yes :=
  positive_iff check_6d672fd32cbf_22 e i
example : tests check_6d672fd32cbf_22 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
