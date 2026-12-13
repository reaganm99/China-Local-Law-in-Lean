import Std

/- 《滨州市海洋牧场管理条例》
滨州市人民代表大会常务委员会 · 索引公布日 2024-01-29，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280
-/

namespace LocalLaw.«山东省».«滨州市».«滨州市海洋牧场管理条例»

/- 原文
第三条　本条例所称海洋牧场，是指在特定海域，通过人工鱼礁、增殖放流、立体养殖等措施，构建或者修复海洋生物繁殖、生长、索饵、栖息或者避敌所需场所，增殖养护渔业资源，改善海域生态环境，实现渔业资源可持续利用的渔业模式。
-/

/- 海洋牧场定义中的海域与场所要件。海洋牧场模式在特定海域构建或修复海洋生物所需场所。 -/
def meetsMarinePremisesCriterion (specificArea constructsHabitat restoresHabitat : Bool) : Bool :=
  specificArea && (constructsHabitat || restoresHabitat)
theorem restorationMeetsPremisesCriterion (constructsHabitat : Bool) :
    meetsMarinePremisesCriterion true constructsHabitat true = true := by
  cases constructsHabitat <;> decide
example : meetsMarinePremisesCriterion true true false = true := by decide
example : meetsMarinePremisesCriterion false true true = false := by decide

/- 原文
第十四条　在海洋牧场海域内实施增殖放流活动，应当对放流苗种进行检验检疫，严格执行水生生物增殖放流相关规定，防止外来物种入侵。
-/

/- 海洋牧场活动遵守相关规定。海洋牧场海域内的增殖放流活动应当执行相关规定。 -/
def requiresMarineRanchCompliance (inMarineRanch regulatedActivity : Bool) : Bool :=
  inMarineRanch && regulatedActivity
theorem activityInMarineRanchTriggersDuty :
    requiresMarineRanchCompliance true true = true := by decide
example : requiresMarineRanchCompliance true false = false := by decide
example : requiresMarineRanchCompliance false true = false := by decide

end LocalLaw.«山东省».«滨州市».«滨州市海洋牧场管理条例»
