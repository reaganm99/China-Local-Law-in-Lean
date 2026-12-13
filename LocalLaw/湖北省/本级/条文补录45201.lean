import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《湖北省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816122854802d6
原文节选
第十八条（节选）　申报科研课题、鉴定科研成果、进行检定检验和以实验动物为原料或者载体生产产品，应当把应用合格实验动物和使用相应等级的动物实验环境设施作为基本条件。应用不合格的实验动物或者在不合格的实验环境设施内取得的动物实验结果无效，科研项目不得鉴定、评奖，生产的产品不得出售。
科研项目成果失效后的鉴定和评奖限制
-/
-- 仅译科研项目使用不合格对象或环境取得结果后不得鉴定评奖的分支，资质与项目事实均由外部认定。
def appliesTo_2128ffcf33db_18 (researchProject animalNotQualified environmentNotQualified appraisal awardReview : Bool) : Bool :=
  researchProject && (animalNotQualified || environmentNotQualified) && (appraisal || awardReview)
theorem rule_2128ffcf33db_18 : appliesTo_2128ffcf33db_18 true false true false true = true ∧ appliesTo_2128ffcf33db_18 false false true false true = false := by decide
example : appliesTo_2128ffcf33db_18 true false true false true = true := by decide
example : appliesTo_2128ffcf33db_18 true false true true false = true := by decide
example : appliesTo_2128ffcf33db_18 true true false false true = true := by decide
example : appliesTo_2128ffcf33db_18 true true false true false = true := by decide
example : appliesTo_2128ffcf33db_18 false false true false true = false := by decide
example : appliesTo_2128ffcf33db_18 true false false false true = false := by decide
example : appliesTo_2128ffcf33db_18 true false true false false = false := by decide

end LocalLaw.Supplement
