import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第三条（节选）　水资源属于国家所有。农村集体经济组织的水塘和由农村集体经济组织修建管理的水库中的水，归各该农村集体经济组织使用。
农村集体经济组织的水使用范围
-/
-- 限同一农村集体经济组织的用水权，不改变国家所有权。
def appliesTo_3241d34b8d9a_3 (pondOfCollective reservoir builtByCollective managedByCollective : Bool) : Bool :=
  pondOfCollective || (reservoir && builtByCollective && managedByCollective)
theorem rule_3241d34b8d9a_3 : appliesTo_3241d34b8d9a_3 false true true true = true ∧ appliesTo_3241d34b8d9a_3 false false false false = false := by decide
example : appliesTo_3241d34b8d9a_3 false true true true = true := by decide
example : appliesTo_3241d34b8d9a_3 true false false false = true := by decide
example : appliesTo_3241d34b8d9a_3 false false false false = false := by decide
example : appliesTo_3241d34b8d9a_3 false false true true = false := by decide
example : appliesTo_3241d34b8d9a_3 false true false true = false := by decide
example : appliesTo_3241d34b8d9a_3 false true true false = false := by decide

end LocalLaw.Supplement
