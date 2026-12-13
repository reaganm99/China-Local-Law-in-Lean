import Std

/- 核对各条明示的主体、行为和待遇条件，事实均针对同一当事人和同一笔事项。
   结果为假只表示本项条件或配对未成立，不排除其他规定。分类和事实由原文及具体材料确定。 -/
namespace LocalLaw.Supplement

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第二十九条（节选）　带有邮政专用标志的运邮车辆通过收费公路、桥梁时，减缴车辆通行费。
邮政运邮车辆减缴条件
-/
-- 仅处理第一句的减缴情形，通行设施按本条收费路桥范围核实。其他证件不在本定义内。
def postalToll_9f258ebe6e1e_29 (postalMark carriesMail tollRoad bridge : Bool) : Bool :=
  postalMark && carriesMail && (tollRoad || bridge)
theorem rule_9f258ebe6e1e_29 : postalToll_9f258ebe6e1e_29 true true true false = true ∧ postalToll_9f258ebe6e1e_29 false true true false = false := by decide
example : postalToll_9f258ebe6e1e_29 true true true false = true := by decide
example : postalToll_9f258ebe6e1e_29 false true true false = false := by decide
example : postalToll_9f258ebe6e1e_29 true true false false = false := by decide
example : postalToll_9f258ebe6e1e_29 true false false true = false := by decide

end LocalLaw.Supplement
