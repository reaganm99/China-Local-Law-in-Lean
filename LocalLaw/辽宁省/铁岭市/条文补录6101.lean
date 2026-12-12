import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第五条（节选）　市物业管理行政主管部门履行下列职责：（一）贯彻执行物业管理法律、法规和有关规定；（二）研究拟定或者制定物业管理工作有关标准、办法和措施，并组织实施；
列举前两项归类核对
-/
def check_834934156f6d_5 : Rule :=
  ⟨"市物业管理行政主管部门履行下列职责", .member, "贯彻执行物业管理法律、法规和有关规定", "研究拟定或者制定物业管理工作有关标准、办法和措施，并组织实施"⟩
theorem rule_834934156f6d_5 (e : Evidence) (i : Position) :
    review check_834934156f6d_5 e i = .listed ↔
    e.applies check_834934156f6d_5 i (words check_834934156f6d_5 i) = .yes ∧
    e.fact check_834934156f6d_5 i (words check_834934156f6d_5 i) = .yes :=
  positive_iff check_834934156f6d_5 e i
example : tests check_834934156f6d_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
