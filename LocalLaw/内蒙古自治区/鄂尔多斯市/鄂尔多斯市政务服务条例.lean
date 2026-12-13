import Std

/- 《鄂尔多斯市政务服务条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2021-11-27，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市政务服务条例»

/- 原文
第二十九条　政务服务大厅应当结合实际，为申请人提供以下便利服务：
（一）为军人、老年人、残疾人、孕妇等群体优先提供绿色通道服务；
（二）对确实行动不便的群众或者需现场检验的审批事项，提供上门服务；
（三）通过预约、轮休等办法，合理提供错时、延时、节假日等服务。
-/

/- 第二项的上门服务。行动不便或审批需现场检验均触发上门服务 -/
def requiresDoorstepService (limitedMobility onsiteInspection : Bool) : Bool :=
  limitedMobility || onsiteInspection

theorem onsiteInspectionTriggersVisit (limitedMobility : Bool) :
    requiresDoorstepService limitedMobility true = true := by
  cases limitedMobility <;> rfl

example : requiresDoorstepService true false = true := by decide
example : requiresDoorstepService false false = false := by decide

/- 原文
第三十一条　政务服务部门按照国家标准和技术规范制作的电子证照与纸质证照具有同等法律效力，使用符合国家规定的电子印章与实物印章具有同等法律效力，按照有关规范形成的电子档案与纸质档案具有同等法律效力。
申请人符合法定条件的电子签名与手写签名或者盖章具有同等法律效力。
-/

/- 第一款的电子证照。政务服务部门制作的电子证照须同时符合国家标准和技术规范才满足本款规定的同等效力条件 -/
def electronicCertificateEquivalence (nationalStandards technicalSpecifications : Bool) : Bool :=
  nationalStandards && technicalSpecifications

theorem technicalSpecificationsStillRequired (technicalSpecifications : Bool) :
    electronicCertificateEquivalence true technicalSpecifications = technicalSpecifications := rfl

example : electronicCertificateEquivalence true true = true := by decide
example : electronicCertificateEquivalence true false = false := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市政务服务条例»
