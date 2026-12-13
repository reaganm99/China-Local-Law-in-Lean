import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e305292204
原文节选
第四十一条（节选）　本条例下列用语的含义是:集中式供水:自水源集中取水，通过输配水管网送到用户或者公共取水点的供水方式，包括自建设施供水。
集中式供水定义的管网分支
-/
-- 只判断首句取水、输送及终点要件。
def appliesTo_b95ea75c776f_41 (centralIntake pipeNetwork toUser toPublicPoint : Bool) : Bool :=
  centralIntake && pipeNetwork && (toUser || toPublicPoint)
theorem rule_b95ea75c776f_41 : appliesTo_b95ea75c776f_41 true true false true = true ∧ appliesTo_b95ea75c776f_41 false true false true = false := by decide
example : appliesTo_b95ea75c776f_41 true true false true = true := by decide
example : appliesTo_b95ea75c776f_41 true true true false = true := by decide
example : appliesTo_b95ea75c776f_41 false true false true = false := by decide
example : appliesTo_b95ea75c776f_41 true false false true = false := by decide
example : appliesTo_b95ea75c776f_41 true true false false = false := by decide

end LocalLaw.Supplement
