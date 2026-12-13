import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第二十三条（节选）　石油勘探、开发、储运单位应当采取措施，减少大气污染：（一）对石油开发作业产生的套管气（伴生气）及其他可燃性气体进行回收、处理或者综合利用；（二）在联合站、接转站、计量站、注水站、钻井废液处理站、作业废液处理站采取地面管线防渗漏、防溢流等措施；
按共同前提逐项核对前两项归属
-/
def check_68710c08cc61_23 : Rule :=
  ⟨"石油勘探、开发、储运单位应当采取措施，减少大气污染", .member, "对石油开发作业产生的套管气（伴生气）及其他可燃性气体进行回收、处理或者综合利用", "在联合站、接转站、计量站、注水站、钻井废液处理站、作业废液处理站采取地面管线防渗漏、防溢流等措施"⟩
theorem rule_68710c08cc61_23 (e : Evidence) (i : Position) :
    review check_68710c08cc61_23 e i = .listed ↔
    e.applies check_68710c08cc61_23 i (words check_68710c08cc61_23 i) = .yes ∧
    e.fact check_68710c08cc61_23 i (words check_68710c08cc61_23 i) = .yes :=
  positive_iff check_68710c08cc61_23 e i
example : tests check_68710c08cc61_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
