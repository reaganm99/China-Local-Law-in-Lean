import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第十六条（节选）　土地改革前的林木林地权属凭证和自然资源调查界线，以及各类地图中的省、县、乡、村界线，不作为处理林木林地权属争议的依据。但行政界线勘定时，依法调整并达成协议的林木林地权属界线除外。
林木林地争议依据的排除
-/
-- 按首句指定时期与资料类别取值，末项指行政勘界时依法调整并达成协议的权属界线。
def appliesTo_4d05489d519a_16 (oldTitleEvidence surveyBoundary mapBoundary lawfulAgreedAdjustment : Bool) : Bool :=
  (oldTitleEvidence || surveyBoundary || mapBoundary) && !lawfulAgreedAdjustment
theorem rule_4d05489d519a_16 : appliesTo_4d05489d519a_16 false false true false = true ∧ appliesTo_4d05489d519a_16 false false false false = false := by decide
example : appliesTo_4d05489d519a_16 false false true false = true := by decide
example : appliesTo_4d05489d519a_16 false true false false = true := by decide
example : appliesTo_4d05489d519a_16 true false false false = true := by decide
example : appliesTo_4d05489d519a_16 false false false false = false := by decide
example : appliesTo_4d05489d519a_16 false false true true = false := by decide

end LocalLaw.Supplement
