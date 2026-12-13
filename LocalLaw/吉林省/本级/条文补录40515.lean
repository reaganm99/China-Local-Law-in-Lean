import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省西部地区生态环境保护与建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfebc11ed2
原文节选
第十一条（节选）　禁止猎捕除害鼠以外的各种陆生野生动物，禁止珍稀濒危野生植物的开发利用，保护生物多样性。
陆生野生动物猎捕禁令
-/
-- 排除害鼠仅指未命中本条禁令。
def appliesTo_2aea0b61f66b_11 (terrestrialWildlife harmfulRodent hunting : Bool) : Bool :=
  terrestrialWildlife && !harmfulRodent && hunting
theorem rule_2aea0b61f66b_11 : appliesTo_2aea0b61f66b_11 true false true = true ∧ appliesTo_2aea0b61f66b_11 false false true = false := by decide
example : appliesTo_2aea0b61f66b_11 true false true = true := by decide
example : appliesTo_2aea0b61f66b_11 false false true = false := by decide
example : appliesTo_2aea0b61f66b_11 true true true = false := by decide
example : appliesTo_2aea0b61f66b_11 true false false = false := by decide

end LocalLaw.Supplement
