import Std

/- 《齐齐哈尔市城市道路管理条例》
齐齐哈尔市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128123bef52ca
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市城市道路管理条例»

/- 原文
第二十五条　城市公交和公安交通管理部门在城市道路设置限制行驶车辆的标志、信号，涉及到占用、挖掘道路或者设置停车站点的，应当征得规划、建设行政主管部门的同意。
-/

/- 城市道路限行设施设置的部门同意程序。涉及道路占用、挖掘或者设置停车站点时，须同时取得规划和建设主管部门同意。 -/
def restrictionConsentSatisfied
    (occupies excavates setsStop planningConsent constructionConsent : Bool) : Bool :=
  !(occupies || excavates || setsStop) || (planningConsent && constructionConsent)

theorem stopSiteNeedsPlanningConsent (occupies excavates constructionConsent : Bool) :
    restrictionConsentSatisfied occupies excavates true false constructionConsent = false := by
  cases occupies <;> cases excavates <;> cases constructionConsent <;> rfl

example : restrictionConsentSatisfied false false true true true = true := by decide
example : restrictionConsentSatisfied false true false true false = false := by decide

/- 原文
第二十七条　占用城市道路设置停车场，应当经建设行政主管部门和公安交通管理部门批准，按照规定向市政部门缴纳城市道路占用费。
-/

/- 占用城市道路设置停车场。须经建设行政主管部门和公安交通管理部门批准，并按规定缴纳占用费。 -/
def roadParkingRequirementsMet (constructionApproval trafficApproval feePaidAsRequired : Bool) : Bool :=
  constructionApproval && trafficApproval && feePaidAsRequired

theorem bothApprovalsWithoutFeeInsufficient :
    roadParkingRequirementsMet true true false = false := rfl

example : roadParkingRequirementsMet true true true = true := by decide
example : roadParkingRequirementsMet true false true = false := by decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市城市道路管理条例»
