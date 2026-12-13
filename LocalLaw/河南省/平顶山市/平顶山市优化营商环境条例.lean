import Std

/- 《平顶山市优化营商环境条例》
平顶山市人民代表大会常务委员会 · 索引公布日 2022-06-25，施行日 2022-08-01
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
-/

namespace LocalLaw.«河南省».«平顶山市».«平顶山市优化营商环境条例»

/- 原文
第二十七条　有关政府部门及其工作人员应当遵守下列规定：
（一）按照政务服务事项标准化办理政务服务事项，不得对市场主体提出规定以外的要求；
（二）能够通过政府部门之间信息共享获取的材料，不得要求市场主体提供；
（三）需要进行现场踏勘、现场核查、技术审查、听证论证的，应当在规定时限内及时安排，不得推诿、拖延；
（四）遵守工作纪律，不得与市场主体有任何影响依法履职的交往。
-/

/- 第二项。政府部门可共享取得的材料不得向市场主体索取。 -/
def violatesMaterialRule (shareable requestedFromBusiness : Bool) : Bool :=
  shareable && requestedFromBusiness

theorem noRequestForSharedMaterial (requested : Bool) :
    violatesMaterialRule true requested = requested := by cases requested <;> rfl

example : violatesMaterialRule true true = true := rfl
example : violatesMaterialRule false true = false := rfl

/- 原文
第二十九条　市、县（市）、区人民政府及其有关部门制定的规范性文件涉及限制性措施需要市场主体调整经营活动的，应当设置合理过渡期，维护公平有序的市场秩序。
-/

/- 合理过渡期。规定范围内的机关制定规范性文件，涉及限制性措施且需要市场主体调整经营活动的，应设置合理过渡期。 -/
def transitionRequired (coveredNormativeDocument restrictive adjustmentNeeded : Bool) : Bool :=
  coveredNormativeDocument && restrictive && adjustmentNeeded

theorem noTransitionDutyWithoutAdjustment (covered restrictive : Bool) :
    transitionRequired covered restrictive false = false := by
  cases covered <;> cases restrictive <;> rfl

example : transitionRequired true true true = true := rfl
example : transitionRequired true false true = false := rfl

end LocalLaw.«河南省».«平顶山市».«平顶山市优化营商环境条例»
