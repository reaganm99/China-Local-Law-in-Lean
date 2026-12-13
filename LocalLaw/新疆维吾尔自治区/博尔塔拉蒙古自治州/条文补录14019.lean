import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《博尔塔拉蒙古自治州达勒特古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9d3edf4308f
原文节选
第六条（节选）　古城遗址保护管理机构依法履行下列职责：（一）参与编制保护规划，并执行规划确定的工作内容；（二）负责古城遗址日常管理、监测、巡查；
列举前两项归类核对
-/
def check_3c7bcf4807aa_6 : Rule :=
  ⟨"古城遗址保护管理机构依法履行下列职责", .member, "参与编制保护规划，并执行规划确定的工作内容", "负责古城遗址日常管理、监测、巡查"⟩
theorem rule_3c7bcf4807aa_6 (e : Evidence) (i : Position) :
    review check_3c7bcf4807aa_6 e i = .listed ↔
    e.applies check_3c7bcf4807aa_6 i (words check_3c7bcf4807aa_6 i) = .yes ∧
    e.fact check_3c7bcf4807aa_6 i (words check_3c7bcf4807aa_6 i) = .yes :=
  positive_iff check_3c7bcf4807aa_6 e i
example : tests check_3c7bcf4807aa_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
